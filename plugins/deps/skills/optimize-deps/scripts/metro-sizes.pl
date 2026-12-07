#!/usr/bin/env perl
# Usage: metro-sizes.pl <bundle.js> [source-regex]
# Without a regex: bytes per package. With one: matching modules' bytes grouped by subpath.
use strict;
use warnings;

my ($base, $pattern) = @ARGV;
die "usage: metro-sizes.pl <bundle.js> [source-regex]\n" unless $base;

sub slurp { open my $fh, '<:raw', $_[0] or die "$_[0]: $!\n"; local $/; <$fh> }

open my $jq, '-|', 'jq', '-r', 'if .sections then .sections[] | "\\(.offset.line) \\(.offset.column) \\(.map.sources[0] // "?")" else error("not an index sourcemap; export with --source-maps --no-bytecode") end', "$base.map"
  or die "jq: $!\n";
my @sections = map { chomp; [ split / /, $_, 3 ] } <$jq>;
close $jq or die "jq failed on $base.map\n";
my $js = slurp($base);
utf8::decode($js);
my @starts = (0);
push @starts, pos($js) while $js =~ /\n/g;
my $abs = sub { $starts[ $_[0][0] ] + $_[0][1] };

my (%bytes, %mods);
my $sum = 0;
for my $i (0 .. $#sections) {
  my $src = $sections[$i][2];
  next if defined $pattern && $src !~ /$pattern/;
  my $end = $i < $#sections ? $abs->($sections[ $i + 1 ]) : length $js;
  my $len = $end - $abs->($sections[$i]);
  my $key;
  if (defined $pattern) {
    ($key = $src) =~ s{.*node_modules/}{};
    $key = join '/', grep defined, (split m{/}, $key)[0 .. 2];
  } else {
    my @pkgs = $src =~ m{node_modules/(?!\.pnpm)((?:\@[^/]+/)?[^/]+)}g;
    $key = @pkgs ? $pkgs[-1] : $src =~ m{(^|/)src/} ? '(app src)' : '(other)';
  }
  $bytes{$key} += $len;
  $mods{$key}++;
  $sum += $len;
}

my $total = length $js;
printf "%s %d KB of %.2f MB\n", (defined $pattern ? 'matched' : 'total'), $sum / 1024, $total / 1048576;
my @keys = (sort { $bytes{$b} <=> $bytes{$a} } keys %bytes)[0 .. 54];
for my $k (grep defined, @keys) {
  printf "%6d KB %5.1f%% %5d mods %s\n", $bytes{$k} / 1024, 100 * $bytes{$k} / $total, $mods{$k}, $k;
}
