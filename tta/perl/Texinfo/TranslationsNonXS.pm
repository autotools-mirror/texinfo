# TranslationsNonXS.pm: translate strings in output.  Implementation of
#                       functions with an XS interface
#
# Copyright 2010-2027 Free Software Foundation, Inc.
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License,
# or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
#
# Original author: Patrice Dumas <pertusus@free.fr>
#
# ALTIMP perl/XSTexinfo/parser_document/TranslationsXS.xs
# ALTIMP C/main/translations.c

package Texinfo::Translations;

use strict;
use warnings;

# To check if there is no erroneous autovivification
#no autovivification qw(fetch delete exists store strict);

use Carp qw(cluck confess);

# nothing to do here, only in XS.
sub _XS_setup_output_strings($;$) {
  my ($localesdir, $in_strings_textdomain) = @_;
}

1;
