# Legacy evaluation functions

[English](../README.md) · [中文说明](../README.zh-CN.md)

The original [ClusteringMeasure.m](ClusteringMeasure.m) and its six dependencies are preserved byte for byte, including all credits and copyright notices. Run [compare_versions](../compare_versions.m) from the repository root to compare this version with [ClustEval](../ClustEval.m). The script locates the original files automatically.

## Provenance

We thank Deng Cai, Niclas Börlin, Chris McComb and Yifeng Li for their contributions.

| Original file | Provenance or notice in the tested file |
| --- | --- |
| [`ClusteringMeasure.m`](ClusteringMeasure.m) | Eight-line historical caller with no license notice |
| [`bestMap.m`](bestMap.m), [`MutualInfo.m`](MutualInfo.m) | Deng Cai, version 2.0, May 2007. Both files match this [MatlabFunc snapshot](https://github.com/ZJULearning/MatlabFunc/tree/97504df0f597c1980ab76ddc0c9c5d669043c6c9/Tools) byte for byte. |
| [`hungarian.m`](hungarian.m) | Niclas Börlin, Umeå University, 1996. The executable code matches the author's [assignprob.zip](https://www.mathworks.com/matlabcentral/fileexchange/94-assignprob-zip). This copy matches the [MatlabFunc snapshot](https://github.com/ZJULearning/MatlabFunc/tree/97504df0f597c1980ab76ddc0c9c5d669043c6c9/Tools) byte for byte. The [BSD 2-Clause license](https://addons.mathworks.com/downloads/e5/e5418b24-4a80-11e4-9553-005056977bd0/1.0.0/license.txt) is reproduced below. |
| [`rand_index.m`](rand_index.m) | Byte-identical to [Chris McComb's 2015 revision](https://github.com/cmccomb/rand_index/blob/185b0da46328d63cf359dea01443d04f7c4861e3/rand_index.m). The [current upstream repository](https://github.com/cmccomb/rand_index) provides the BSD 3-Clause license reproduced below. Its coverage of this 2015 revision has not been confirmed. |
| [`purity.m`](purity.m) | Yifeng Li, copyright 2012. The file specifies GPL version 3 or later. See [COPYING](COPYING) for the full GPLv3 text. |
| [`f1score.m`](f1score.m) | No author or license notice in the archived file |

**The [MIT License](https://opensource.org/license/mit) excludes this entire directory.** Each file remains subject to its original terms. The archived copies of `bestMap.m` and `MutualInfo.m` contain no explicit redistribution grant. Verify the applicable permissions before redistributing the original files.

<details>
<summary>BSD 2-Clause License for hungarian.m</summary>

```text
Copyright (c) 1996, Niclas Borlin, niclas.borlin@cs.umu.se
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

* Redistributions of source code must retain the above copyright notice, this
  list of conditions and the following disclaimer.

* Redistributions in binary form must reproduce the above copyright notice,
  this list of conditions and the following disclaimer in the documentation
  and/or other materials provided with the distribution
THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT OWNER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

</details>

<details>
<summary>BSD 3-Clause License for rand_index.m (current upstream)</summary>

```text
BSD 3-Clause License

Copyright (c) 2015-2026, Chris McComb
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
   list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its contributors
   may be used to endorse or promote products derived from this software
   without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
```

</details>
