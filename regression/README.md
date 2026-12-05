## Linux 4.x/5.x regression

The kernel patch [https://lkml.iu.edu/hypermail/linux/kernel/2101.0/04813.html](d24396...) introduced an additional check on ih_entry_count. However, the test is too strict and judges even some blank images created by mkreiserfs to be corrupt.

Early 4.x kernels can still read reiserfs images, but later ones are affected by this bug.

I'm not sure what the correct test should be, and the reiserfs source has in any case been removed from the kernel since 6.13, but fsck/pass0.c uses `DEH_SIZE` around `get_ih_entry_count(ih)`, so it might be the case that the test should use `DEH_SIZE` instead of `IH_SIZE`.

The script gen_image.sh will create a sample image that passes reiserfsck but that cannot be mounted by late kernels.

A mount will produce something along the lines of

````
REISERFS (device loop1): found reiserfs format "3.5" with standard journal
REISERFS (device loop1): using ordered data mode
reiserfs: using flush barriers
REISERFS (device loop1): journal params: device loop1, size 8192, journal first block 18, max trans len 1024, max batch 900, max commit age 30, max trans age 30
REISERFS (device loop1): checking transaction log (loop1)
REISERFS warning: reiserfs-5093 is_leaf: item entry count seems wrong *3.5*[1 2 0(1) DIR], item_len 35, item_location 4029, free_space(entry_count) 2
REISERFS error (device loop1): vs-5150 search_by_key: invalid format found in block 8211. Fsck?
REISERFS (device loop1): Remounting filesystem read-only
REISERFS error (device loop1): vs-13070 reiserfs_read_locked_inode: i/o failure occurred trying to find stat data of [1 2 0x0 SD]
REISERFS warning (device loop1):  reiserfs_fill_super: corrupt root inode, run fsck
````