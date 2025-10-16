#!/usr/bin/perl
use strict;
use warnings;

# Check if a filename is provided
if (@ARGV != 1) {
    print "Usage: $0 <filename>\n";
    exit 1;
}

my $filename = $ARGV[0];

# Check if file exists
unless (-e $filename) {
    print "Error: File '$filename' does not exist.\n";
    exit 1;
}

# Hash to store word frequencies
my %word_freq = ();

# Open and read the file
open(my $fh, '<', $filename) or die "Could not open file '$filename': $!";

while (my $line = <$fh>) {
    # Convert to lowercase and extract words (alphanumeric characters and apostrophes within words)
    $line = lc($line);
    while ($line =~ /(\w+(?:'\w+)?)/g) {
        $word_freq{$1}++;
    }
}

close($fh);

# Print the word frequencies, sorted by count in descending order
print "Word frequencies in '$filename':\n";
print "-------------------------------\n";

for my $word (sort { $word_freq{$b} <=> $word_freq{$a} } keys %word_freq) {
    printf "%-20s : %d\n", $word, $word_freq{$word};
}