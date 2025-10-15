#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Example text containing email addresses
my $text = 'Contact us at support@example.com or admin@test.org for more information. Invalid emails: @invalid.com, user@.com, and valid@domain.co.uk';

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found " . scalar(@emails) . " email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# If you want to read from a file instead, uncomment the following lines:
# open(my $fh, '<', 'input.txt') or die "Could not open file: $!";
# my $content = do { local $/; <$fh> };
# my @file_emails = $content =~ /($email_regex)/g;
# close($fh);