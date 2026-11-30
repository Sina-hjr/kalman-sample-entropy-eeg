# Third-party dependency setup

The experiment scripts require `SampEnVar.m` from the authors' [KF-EN repository](https://github.com/nwu-zn/KF-EN), which accompanies Zhang et al. (2024), [DOI](https://doi.org/10.1371/journal.pone.0305872).

1. Obtain `SampEnVar.m` directly from the [upstream file](https://github.com/nwu-zn/KF-EN/blob/main/SampEnVar.m), or use your existing unmodified copy from that repository.
2. Save it under this directory as `third_party/SampEnVar.m` (no `(1)` suffix). The experiment scripts already add this directory to MATLAB's path.
3. Keep the upstream copyright and license notices with your local copy. The upstream MIT license supplied with the code is included as [LICENSE-KF-EN.txt](LICENSE-KF-EN.txt). The original file credits Kijoon Lee (March 21, 2012), [Sample Entropy](https://www.mathworks.com/matlabcentral/fileexchange/35784-sample-entropy). The separate original File Exchange license text was not verified, so the function itself is not redistributed in this portfolio package. It is ignored by Git.

`powernoise.m` is included unchanged under its own CC BY-SA 2.5 terms, as stated in its header. See [THIRD_PARTY.md](../THIRD_PARTY.md) for details.
