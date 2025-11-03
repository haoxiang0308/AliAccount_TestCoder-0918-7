#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text with some email addresses
my $text = 'Contact us at support@example.com or sales@company.org. You can also reach john.doe+newsletter@gmail.com for more information. Invalid emails like @invalid.com or user@.com won\'t match.';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# You can also use this script to read from a file
# Example of how to read from a file and find emails:
# open(my $fh, '<', 'input.txt') or die "Could not open file: $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# my @file_emails = $content =~ /$email_regex/g;
# print "Emails found in file: " . join(", ", @file_emails) . "\n";