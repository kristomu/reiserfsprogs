#!/bin/sh

echo "Running autoreconf"
autoreconf
echo "Running aclocal"
aclocal
echo "Running autoconf"
autoconf
echo "Running automake"
automake --add-missing
echo "Done. Use ./configure next."