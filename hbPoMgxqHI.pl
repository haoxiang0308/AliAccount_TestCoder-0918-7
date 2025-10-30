#!/usr/bin/perl
use strict;
use warnings;

# Check if filename is provided as command line argument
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

# Open the file for reading
open(my $fh, '<', $filename) or die "Cannot open file '$filename': $!";

# Hash to store word frequencies
my %word_count;

# Read the file line by line
while (my $line = <$fh>) {
    # Convert to lowercase and split into words
    # Using regex to match words (alphanumeric characters and apostrophes within words)
    while ($line =~ /\b([a-z0-9']*[a-z0-9]+)\b/gi) {
        my $word = lc($1);  # Convert to lowercase for case-insensitive counting
        $word_count{$word}++;
    }
}

close($fh);

# Sort words by frequency (in descending order)
my @sorted_words = sort { $word_count{$b} <=> $word_count{$a} } keys %word_count;

print "Word frequencies in '$filename':\n";
print "-----------------------------\n";

# Print the results
foreach my $word (@sorted_words) {
    printf "%-20s : %d\n", $word, $word_count{$word};
}

print "\nTotal unique words: " . scalar(keys %word_count) . "\n";
print "Total words: " . sum(values %word_count) . "\n";

# Helper function to sum values
sub sum {
    my $total = 0;
    $total += $_ for @_;
    return $total;
}