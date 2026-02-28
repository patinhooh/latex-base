use strict;

our $BUILD_DIR = '.aux';
# Disable shell escape for safety when building automatically
my $shell_escape = 0;

unless (-d $BUILD_DIR) {
    mkdir $BUILD_DIR or warn "Could not create $BUILD_DIR: $!";
}

$aux_dir = $BUILD_DIR;
# $out_dir = $BUILD_DIR; # set output to build dir

$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
# If you use lualatex or xelatex, set $lualatex or $xelatex similarly

# Extensions to clean (split by space)
my $clean_ext = 'aux bcf blg fls fdb_latexmk log out nav snm toc synctex.gz vrb idx ilg ind lof lot';
push @generated_exts, split(' ', $clean_ext);

# Use pdflatex to produce PDF by default
$pdf_mode = 1;