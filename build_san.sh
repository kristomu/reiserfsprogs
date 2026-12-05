#!/bin/sh

# Configures and builds reiserfsprogs with debug
# symbols, ASAN, and UBSAN.

make clean
CFLAGS="-ggdb -fsanitize=address,undefined" ./configure
make