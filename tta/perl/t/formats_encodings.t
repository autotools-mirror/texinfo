use strict;

use Encode;

use lib '.';
use Texinfo::ModulePath (undef, undef, undef, 'updirs' => 2);

use Texinfo::Configure;

use Texinfo::XSLoader;

require 't/test_utils.pl';

# do not use @node Top as it is ignored in LaTeX output
my $accents_text = '@node first
@top top

should be e`: @`{e} @`e

should be e\': @\'{e} @\'e

should be e^: @^{e} @^e

should be u": @"{u} @"u

should be i`: @`{i} @`i

should be i\': @\'{i} @\'i

should be i^: @^{i} @^i

should be u": @"{u} @"u

should be c,: @,{c} @,c

should be n~: @~{n} @~n

should be e=: @={e} @=e

should be e@w{\'}\': @H{e} @H e

should be e.: @dotaccent{e} @dotaccent e

should be e*: @ringaccent{e} @ringaccent e

should be ee[: @tieaccent{ee}

should be e(: @u{e} @u e

should be e_: @ubaraccent{e} @ubaraccent e

should be .e: @udotaccent{e} @udotaccent e

should be e<: @v{e} @v e

should be a; : @ogonek{a} @ogonek a

should be e; : @ogonek{e} @ogonek e

upside down: @questiondown{} @exclamdown{}

A-with-circle: @aa{},@AA{}

AE, OE ligatures: @ae{} @AE{} @oe{} @OE{}

dotless i, j: @dotless{i} @dotless{j}

Polish suppressed-L: @l{} @L{}

O-with-slash: @o{} @O{}

es-zet or sharp S: @ss{}

pounds sterling: @pounds{}

@c arg is command -- @dotless{i} is special-cased for HTML
should be dotless i`: @`{@dotless{i}}

should be dotless i\': @\'{@dotless{i}}

should be dotless i^: @^{@dotless{i}}

should be dotless i": @"{@dotless{i}}

@c arg is command -- @dotless{j}
should be dotless j`: @`{@dotless{j}}

should be dotless j\': @\'{@dotless{j}}

should be dotless j^: @^{@dotless{j}}

should be dotless j": @"{@dotless{j}}
';

my $latin1_accents_text = '@documentencoding ISO-8859-1

'.$accents_text;

my $weird_accents_text = '@documentencoding ISO-8859-1

@node Top
@top top

@node chap
@chapter Chapter

@={@~{@dotless{i}}}

@={@,{@~{n}}}

@={@ubaraccent{a}}

@^{@udotaccent{@`r}}

@={@\'{@`{r}}}
';

my @test_cases = (
['documentencoding_utf8_and_insertions',
'@documentencoding utf-8

-- --- \'\' `` ` \' @code{in code}. @~e.

@example
-- --- \'\' `` ` \' @code{in code}. @~e.
@end example
'],
['no_documentencoding_and_insertions',
'
-- --- \'\' `` ` \' @code{in code}. @~e.

@example
-- --- \'\' `` ` \' @code{in code}. @~e.
@end example
'],
);

my @test_full_doc = (
['accentenc',
$latin1_accents_text
],
['weird_accents',
$weird_accents_text
],
['weird_accents_disable_encoding',
$weird_accents_text, {}, {'ENABLE_ENCODING' => 0}
],
['accent',
$accents_text
],
['accent_enable_encoding',
$accents_text, {}, {'ENABLE_ENCODING' => 1, 'OUTPUT_CHARACTERS' => 1}
],
['accent_argument_non_ascii',
'@node Top
@top top

@node chap
@chapter Chapter
'."\@'{\x{00EA}}
\@'\x{00EA}
"],
['dotless_argument_non_ascii',
'@node Top
@top top

@node chap
@chapter Chapter
'."\@dotless{\x{00EA}}
\@dotless \x{00EA}
"],
['verb_delimiter_not_ascii',
'@node Top
@top top

@node chap
@chapter Chapter
'."\@verb{\x{00EA} some text \x{00EA}}
"],
# numerous LaTeX formatting errors
['at_commands_in_refs',
# with @-commands with different transliteration in C and Perl
undef, {'test_file' => 'at_commands_in_refs_full.texi',},
 {},
 {'TEST' => 1}], # TEST => 1 triggers @today constant expansion for diffs
);

my @html_text_cases = (
['accentenc_enable_encoding',
$latin1_accents_text, {}, {'ENABLE_ENCODING' => 1, 'OUTPUT_CHARACTERS' => 1}
],
);

# the tests are ordered such as to have skipped tests at the end
# and in skip conditions homogeneous blocks, to get readable
# comparisons of debugging output.
my @file_tests = (
['char_latin2_latin2_in_refs',
undef, {'test_file' => 'char_latin2_latin2_in_refs.texi',},
{'TRANSLITERATE_FILE_NAMES' => 0},
],
['sample_utf8',
undef, {'test_file' => 'sample_utf8.texi'},
],
['manual_simple_utf8_with_error',
undef, {'test_file' => 'manual_simple_utf8_with_error.texi'}
],
['manual_simple_latin1_with_error',
undef, {'test_file' => 'manual_simple_latin1_with_error.texi'}
],
['multiple_include_encodings',
undef, {'test_file' => 'multiple_include_encodings.texi',
        'skip' => $Texinfo::Configure::conversion_from_euc_cn ne 'yes'
                   ? 'No conversion from EUC-CN' : undef, }
],
['japanese_shift_jis',
# test fails on solaris11 with recent Perl, with encoding errors.  Could
# be because of solaris iconv.  Use conversion from EUC-CN as an evidence
# for problematic iconv even though it is not the actual issue.
# No test of transliteration, even though it could have been nice
# because of differences between C and Perl transliterations.
undef, {'test_file' => 'japanese_shift_jis.texi',
        'skip' => $Texinfo::Configure::conversion_from_euc_cn ne 'yes'
         ? 'No conversion from EUC-CN assuming errors with shift_jis' : undef,},
#{'TRANSLITERATE_FILE_NAMES' => 1},
],
# No test of transliteration, even though it could have been nice
# because of differences between C and Perl transliterations.
# transliteration is tested in tests "other"
['char_utf8_latin1_in_refs',
undef, {'test_file' => 'char_utf8_latin1_in_refs.texi',},
{'TRANSLITERATE_FILE_NAMES' => 0},
],
# transliteration is tested in tests "other"
['char_latin1_latin1_in_refs',
undef, {'test_file' => 'char_latin1_latin1_in_refs.texi',},
{'TRANSLITERATE_FILE_NAMES' => 0},
],
# This is interesting to test OUTPUT_ENCODING_NAME, but also
# to have a test with latin1 for formats that specify an output
# encoding, such as LaTeX
['char_latin1_latin1_in_refs_output_encoding_latin1',
undef, {'test_file' => 'char_latin1_latin1_in_refs.texi',},
{'TRANSLITERATE_FILE_NAMES' => 0,
 'OUTPUT_ENCODING_NAME' => 'ISO-8859-1'},
],
['char_us_ascii_latin1_in_refs',
undef, {'test_file' => 'char_us_ascii_latin1_in_refs.texi',},
# transliteration is not reproducible, tested in tests "other"
{'TRANSLITERATE_FILE_NAMES' => 0},
],
['at_commands_in_refs_utf8',
undef, {'test_file' => 'at_commands_in_refs_utf8.texi',},
{},
 # TEST => 1 triggers @today constant expansion for diffs
{'TEST' => 1,
 'TRANSLITERATE_FILE_NAMES' => 0}],
['at_commands_in_refs_latin1',
undef, {'test_file' => 'at_commands_in_refs_latin1.texi',},
{},
 # TEST => 1 triggers @today constant expansion for diffs
{'TEST' => 1,
 # interesting to test transliteration too
 'TRANSLITERATE_FILE_NAMES' => 0}],
);

my %info_tests = (
 'at_commands_in_refs' => 1,
);

my %html_tests = (
 'at_commands_in_refs' => 1,
);

my %xml_file_tests = (
 'char_latin1_latin1_in_refs' => 1,
 'char_latin1_latin1_in_refs_output_encoding_latin1' => 1,
);

my %latex_tests = ();

foreach my $test (@test_cases) {
  push @{$test->[2]->{'test_formats'}}, 'plaintext';
  if ($html_tests{$test->[0]}) {
    push @{$test->[2]->{'test_formats'}}, 'html';
  } else {
    push @{$test->[2]->{'test_formats'}}, 'html_text';
  }
  push @{$test->[2]->{'test_formats'}}, 'xml';
  push @{$test->[2]->{'test_formats'}}, 'docbook';
  push @{$test->[2]->{'test_formats'}}, 'latex_text'
    if ($latex_tests{$test->[0]});
  push @{$test->[2]->{'test_formats'}}, 'info'
    if ($info_tests{$test->[0]});
}

foreach my $test (@test_full_doc) {
  push @{$test->[2]->{'test_formats'}}, 'plaintext';
  if ($html_tests{$test->[0]}) {
    push @{$test->[2]->{'test_formats'}}, 'html';
  } else {
    push @{$test->[2]->{'test_formats'}}, 'html_text';
  }
  push @{$test->[2]->{'test_formats'}}, 'xml';
  push @{$test->[2]->{'test_formats'}}, 'docbook';
  push @{$test->[2]->{'test_formats'}}, 'latex_text';
  push @{$test->[2]->{'test_formats'}}, 'info'
    if ($info_tests{$test->[0]});
}

foreach my $test (@html_text_cases) {
  push @{$test->[2]->{'test_formats'}}, 'html_text';
}

foreach my $test (@file_tests) {
  push @{$test->[2]->{'test_formats'}}, 'file_html';
  push @{$test->[2]->{'test_formats'}}, 'file_info';
  if ($xml_file_tests{$test->[0]}) {
    push @{$test->[2]->{'test_formats'}}, ('file_xml', 'file_docbook', 'file_latex');
  }
}

run_all('formats_encodings', [@test_cases, @test_full_doc,
                              @file_tests, @html_text_cases]);
