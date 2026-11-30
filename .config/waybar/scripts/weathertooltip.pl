#!/usr/bin/perl
use strict;
use warnings;
use utf8;

binmode(STDIN,  ":encoding(UTF-8)");
binmode(STDOUT, ":encoding(UTF-8)");

my $pink  = "#ff8fa3";
my $red1  = "#ff4d6d";
my $red2  = "#e03a58";
my $soft  = "#c9a9b0";
my $gray  = "#888888";

my @out;

while (my $line = <STDIN>) {
    chomp $line;

    # escape for pango
    $line =~ s/&/&amp;/g;
    $line =~ s/</&lt;/g;
    $line =~ s/>/&gt;/g;

    # pick color
    my $color;
    if    ($. <= 6)                               { $color = $pink }
    elsif ($line =~ /┤/)                          { $color = $red1 }
    elsif ($line =~ /Morning|Noon|Evening|Night/) { $color = $red2 }
    elsif ($line =~ /Follow|wttr/)                { $color = $gray }
    else                                          { $color = $soft }

    # box color
    $line =~ s{([│┌┐└┘├┤┬┴┼─]+)}{<span foreground="$red1">$1</span>}g;

    push @out, qq{<span foreground="$color">$line</span>};
}

print join("\n", @out);
