#!/bin/sh

# Configures and builds reiserfsprogs with debug
# symbols for valgrind use.

make clean
CFLAGS="-ggdb" ./configure
make