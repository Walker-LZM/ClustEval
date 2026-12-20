function [comparison,timings] = compare_versions(originalFolder,repeats)
%COMPARE_VERSIONS Compare ClustEval with the original ClusteringMeasure.
%   The score columns are ACC, NMI, ARI, PUR (purity) and F1S (pairwise F1 score).
%   compare_versions prints the example scores and the timing table.
%   scores = compare_versions() skips timing and returns just the examples.
%   [scores,timings] = compare_versions([],7) uses seven timed batches.
%   Pass a trusted folder as the first argument to replace the bundled Legacy.
% Copyright (c) 2026 Zhoumin Lu
% SPDX-License-Identifier: MIT

root = fileparts(mfilename('fullpath'));
if nargin < 1 || isempty(originalFolder)
    originalFolder = fullfile(root,'Legacy');
end
if ~isfile(fullfile(originalFolder,'ClusteringMeasure.m'))
    error('Comparison:MissingOriginal','Original ClusteringMeasure.m not found.');
end
if nargin < 2
    repeats = 7;
end
validateattributes(repeats,{'numeric'},{'scalar','finite','positive','integer'});

cases = {
    [1 1 2 2 3 3]',         [1 1 2 2 2 2]'
    [1 1 1 1 2 2 2 3 3 3]', [1 1 1 2 1 1 2 3 3 3]'
};
current = score_cases(root,'ClustEval',cases,0);
original = score_cases(originalFolder,'ClusteringMeasure',cases,0);
values = [original(1,:); current(1,:); original(2,:); current(2,:)];
names = {'NMI_original','NMI_current','PUR_original','PUR_current'};
scores = array2table(values,'RowNames',names, ...
    'VariableNames',{'ACC','NMI','ARI','PUR','F1S'});
if nargout == 0
    disp(scores);
else
    comparison = scores;
end
if nargout == 1
    return
end

results = time_evaluators(root,originalFolder,repeats);
if nargout == 0
    fprintf('Median milliseconds per call over %d timed batches, MATLAB %s.\n', ...
        repeats,version('-release'));
    disp(results);
else
    timings = results;
end
end

function results = time_evaluators(root,originalFolder,repeats)
state = rng;
restore = onCleanup(@() rng(state));
rng(42,'twister');
sizes = [500 10; 2000 10; 5000 10; 5000 30; 5000 60];
N = sizes(:,1);
K = sizes(:,2);
cases = cell(numel(N),2);
for i = 1:numel(N)
    n = N(i);
    k = K(i);
    y = mod((0:n-1)',k)+1;
    z = y;
    % Keep the first instance of every label, then redraw 20% of the labels.
    ix = k + randperm(n-k,round(n/5));
    z(ix) = randi(k,numel(ix),1);
    cases(i,:) = {y,z};
end
[current,Current_ms] = score_cases(root,'ClustEval',cases,repeats);
[historical,Original_ms] = score_cases(originalFolder,'ClusteringMeasure',cases,repeats);
% Equal group counts bypass legacy NMI smoothing. PUR can still differ.
shared = [1 2 3 5];
delta = abs(current(:,shared)-historical(:,shared));
assert(max(delta(:)) < 1e-10,'Unexpected mismatch in ACC, NMI, ARI or F1S.');
Speedup = Original_ms./Current_ms;
results = table(N,K,Original_ms,Current_ms,Speedup);
end

function [scores,ms] = score_cases(folder,name,cases,repeats)
%SCORE_CASES Resolve each evaluator and its dependencies outside the timer.
previous = pwd;
restore = onCleanup(@() cd(previous));
cd(folder);
fn = str2func(name);
info = functions(fn);
assert(strcmpi(info.file,fullfile(pwd,[name '.m'])), ...
    'Unexpected function on the MATLAB path for %s.',name);
scores = zeros(size(cases,1),5);
ms = nan(size(cases,1),1);
for i = 1:size(cases,1)
    y = cases{i,1};
    z = cases{i,2};
    [a,b,c,d,e] = fn(y,z);
    scores(i,:) = [a,b,c,d,e];
    if repeats == 0
        continue
    end
    % Batch fast calls to reduce sensitivity to timer resolution.
    t0 = tic;
    [a,b,c,d,e] = fn(y,z); %#ok<ASGLU>
    batch = min(100,max(1,ceil(0.01/max(toc(t0),eps))));
    samples = zeros(repeats,1);
    for j = 1:repeats
        t0 = tic;
        for h = 1:batch
            [a,b,c,d,e] = fn(y,z); %#ok<ASGLU>
        end
        samples(j) = toc(t0)/batch;
    end
    ms(i) = median(samples)*1000;
end
end
