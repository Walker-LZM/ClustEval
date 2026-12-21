# ClustEval

**Five clustering metrics from one contingency table in MATLAB.**

[Download ZIP](https://github.com/Walker-LZM/ClustEval/archive/refs/heads/main.zip) · [Legacy files](Legacy/README.md) · [中文说明](README.zh-CN.md)

[ClustEval.m](ClustEval.m) computes clustering accuracy (ACC), normalized mutual information (NMI), adjusted Rand index (ARI), purity (PUR) and the pairwise F1 score (F1S). Copy this single file into your project. It uses [`matchpairs`](https://www.mathworks.com/help/matlab/ref/matchpairs.html) from MATLAB R2019a or later.

## Quick Start

```matlab
Y     = [1 1 1 1 2 2 2 3 3 3]';   % true classes
predY = [1 1 1 2 1 1 2 3 3 3]';   % predicted clusters
[ACC,NMI,ARI,PUR,F1S] = ClustEval(Y,predY);
disp([ACC NMI ARI PUR F1S])
%     0.7000    0.5637    0.3525    0.7000    0.5385
```

Pass the true labels **first**. Use nonempty, finite, real numeric or logical vectors of equal length. Row and column vectors are supported. Labels need not be consecutive. The number of classes and the number of clusters can differ. Scores are unscaled. ARI can be negative.

## One Contingency Table, Five Metrics

Encode the true labels $Y$ and predicted labels $Z$ (`predY`) independently. Each sample contributes to one cell of $G$. Rows represent true classes and columns represent predicted clusters.

```matlab
[~,~,i] = unique(Y(:));
[~,~,j] = unique(predY(:));
G = accumarray([i,j],1);
```

| True class | Cluster 1 | Cluster 2 | Cluster 3 | Row total |
| :--- | ---: | ---: | ---: | ---: |
| 1 | 3 | 1 | 0 | 4 |
| 2 | 2 | 1 | 0 | 3 |
| 3 | 0 | 0 | 3 | 3 |
| **Column total** | **5** | **2** | **3** | **10** |

Let $a_i$ and $b_j$ be the row and column totals, and let $n$ be the sample count.

**ACC and PUR.** Only ACC needs a one-to-one matching $M$. The call `matchpairs(G,0,'max')` selects at most one cell per row and column. PUR uses `sum(max(G,[],1))/n`, so multiple clusters may select the same class.

$$
\mathrm{ACC}=\frac{1}{n}\max_M\sum_{(i,j)\in M}G_{ij},\qquad
\mathrm{PUR}=\frac{1}{n}\sum_j\max_i G_{ij}.
$$

Both scores are $(3+1+3)/10=0.70$ here. Splitting one class into several pure clusters can reduce ACC while keeping PUR at 1.

**NMI.** Compute the marginal entropies from $a_i/n$ and $b_j/n$. Only occupied cells contribute to mutual information. The normalization uses the larger entropy, as in the original implementation.

$$
I(Y;Z)=\sum_{G_{ij}>0}\frac{G_{ij}}{n}
\log_2\frac{nG_{ij}}{a_i b_j},\qquad
\mathrm{NMI}=\frac{I(Y;Z)}{\max\lbrace H(Y),H(Z)\rbrace}.
$$

**ARI and F1S.** A group of size $s$ contains $\binom{s}{2}=s(s-1)/2$ unordered pairs. Apply this identity to the cells and margins to avoid enumerating sample pairs.

| Count | Pairs counted | Example |
| --- | --- | ---: |
| $T=\sum_{ij}\binom{G_{ij}}{2}$ | Same class and same cluster | $3+1+3=7$ |
| $A=\sum_i\binom{a_i}{2}$ | Same class | $6+3+3=12$ |
| $B=\sum_j\binom{b_j}{2}$ | Same cluster | $10+1+3=14$ |
| $P=\binom{n}{2}$ | All pairs | $45$ |

With fixed margins, the expected number of pairs sharing both labels is $AB/P$. F1S uses $TP=T$, $FP=B-T$ and $FN=A-T$.

$$
\mathrm{ARI}=\frac{T-AB/P}{(A+B)/2-AB/P}\approx0.3525,
\qquad
\mathrm{F1S}=\frac{2T}{A+B}\approx0.5385.
$$

## Comparison with the Legacy Implementation

The [original evaluator](Legacy/ClusteringMeasure.m) and its six dependencies are preserved in [Legacy/](Legacy/README.md).

- **NMI smoothing.** For `Y = [1 1 2 2 3 3]'` and `predY = [1 1 2 2 2 2]'`, the original helper adds one artificial agreement per class. NMI is **0.659666** on the nine resulting observations and **0.579380** on the six actual samples. Equal group counts bypass this smoothing step.
- **PUR argument order.** The original caller passed true labels first to [purity.m](Legacy/purity.m), which expected predicted clusters first. The row maxima above give $(3+2+3)/10=0.80$. The new evaluator keeps the public argument order and uses column maxima, giving **0.70**.
- **More clusters than classes.** For `[1 1 2 2]'` and `[1 2 3 3]'`, the original label mapping raises an indexing error. Rectangular matching gives ACC **0.75** and PUR **1**.
- **Trivial partitions.** If both inputs have a single group or both consist entirely of singletons, all five scores are 1. This includes a single sample.

## Computational Efficiency

The original implementation scans the labels repeatedly and visits sample pairs for F1S. The new evaluator reuses the counts for all five metrics. For $R$ classes and $C$ clusters, building and scanning the dense table after label encoding takes $O(n+RC)$ time, plus the ACC matching cost. The table uses $O(RC)$ storage. The evaluator skips it when either input consists entirely of singletons.

| Samples | Groups on each side | Original (ms) | Current (ms) | Original / current |
| ---: | ---: | ---: | ---: | ---: |
| 500 | 10 | 2.4207 | 0.0867 | 27.9× |
| 2,000 | 10 | 12.9519 | 0.3219 | 40.2× |
| 5,000 | 10 | 69.8297 | 0.6597 | 105.8× |
| 5,000 | 30 | 124.6799 | 0.5727 | 217.7× |
| 5,000 | 60 | 290.7700 | 0.6512 | 446.5× |

These are median milliseconds per call for all five metrics in one Windows session with MATLAB R2025b. Ratios use unrounded times. Timing excludes clustering, data generation, directory changes and printing. Results vary with the machine and the label distribution.

## Reproducibility

From the repository root, run [compare_versions.m](compare_versions.m) to print the two examples and the timing table. The script calls `ClustEval.m` and `Legacy/ClusteringMeasure.m` directly. No manual path setup is needed.

```matlab
compare_versions
```

Use `scores = compare_versions()` to skip timing, or `[scores,timings] = compare_versions()` to capture both tables. The benchmark uses `rng(42,'twister')`, keeps the first occurrence of every group and redraws 20% of the labels uniformly. Both versions receive identical inputs. Each timing is the median of seven batches after warm-up. The script restores the working directory and random stream.

## License

Copyright (c) 2026 Zhoumin Lu.

The [MIT License](https://opensource.org/license/mit) applies only to [ClustEval.m](ClustEval.m) and [compare_versions.m](compare_versions.m) in the repository root. The seven original functions retain their own notices and terms. See [Legacy/README.md](Legacy/README.md) for attribution and license details.
