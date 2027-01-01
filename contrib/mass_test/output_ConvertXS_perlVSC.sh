#! /bin/sh
# Setup output using XS in conversion
#
# Copyright 2024-2027 Free Software Foundation, Inc.
#
# This file is free software; as a special exception the author gives
# unlimited permission to copy and/or distribute it, with or without
# modifications, as long as this notice is preserved.
#
# This program is distributed in the hope that it will be useful, but
# WITHOUT ANY WARRANTY, to the extent permitted by law; without even the
# implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.


set -e

unset TEXINFO_XS

./generate_perlVSC.sh html compare_C $1
./generate_perlVSC.sh info compare_C $1
./generate_perlVSC.sh plaintext compare_C $1
