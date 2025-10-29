#!/usr/bin/perl
use strict;
use warnings;

# Sample text with email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more information. Invalid: @.com, also invalid: user@\n.com";

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Find all email addresses
my @emails = $text =~ /($email_regex)/g;

# Generate a random filename
my $random_filename = "email_results_" . int(rand(10000)) . ".txt";

# Save the results to the file
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found email addresses:\n";
foreach my $email (@emails) {
    print $fh "- $email\n";
}
close $fh;

print "Results saved to file: $random_filename\n";
foreach my $email (@emails) {
    print "- $email\n";
}