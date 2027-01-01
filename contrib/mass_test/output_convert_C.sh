#! /bin/sh
# Setup output using C in conversion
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

./generate_C.sh html compare_native $1
./generate_C.sh info compare_native $1
./generate_C.sh plaintext compare_native $1
