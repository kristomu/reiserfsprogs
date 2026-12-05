#!/bin/sh

# Create an image that exercises the bug in later Linux kernels
# that keeps some valid reiserfs images from being mounted.

dd if=/dev/zero bs=48M count=1 of=reiser_test.img
../mkreiserfs/mkreiserfs -f --format 3.5 --block-size 4096 reiser_test.img