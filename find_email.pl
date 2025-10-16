#!/usr/bin/perl
use strict;
use warnings;

# This script finds email addresses in a given text using a regular expression.

my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @invalid.com, also test@sub.domain.co.uk';

# Regular expression to match email addresses
# It looks for sequences of characters that follow the basic email format: user@domain.tld
my @emails = $text =~ /[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}