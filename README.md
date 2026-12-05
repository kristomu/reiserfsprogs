## Reiserfsprogs improvements

I found myself needing to recover and get data off an old corrupted reiserfs volume, but also found that reiserfsprogs would often crash and that Linux wouldn't read the recovered images.

This repo contains bugfixes for out-of-bounds memory access bugs in reiserfsprogs as well as a reproducer of the regression causing modern Linuxes to reject some valid reiserfs images.

These modifications may not matter much since reiserfs [has been removed from modern kernels since 6.13](https://www.phoronix.com/news/ReiserFS-Deleted-Linux-6.13), but, on the other hand, someone might find them useful. Hence this repo.

The original reiserfsprogs README file has been preserved as README.orig.