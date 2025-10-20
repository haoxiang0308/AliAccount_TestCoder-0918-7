#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Sample text with emails
my $text = 'Contact us at admin@example.com or support@test.org for more info.';

# Find all email addresses
my @emails = $text =~ /($email_regex)/g;

print "Found emails: \n";
foreach my $email (@emails) {
    print "$email\n";
}
