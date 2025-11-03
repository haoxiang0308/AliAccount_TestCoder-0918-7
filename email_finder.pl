#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
# This pattern looks for:
# - One or more word characters, dots, hyphens, or underscores before @
# - @ symbol
# - One or more word characters, dots, or hyphens after @
# - Ends with a dot and 2-6 letters (top-level domain)
my $email_regex = qr/\b[\w\.\-]+@[\w\.\-]+\.[a-zA-Z]{2,6}\b/;

# Example text to search in
my $text = 'Contact us at support@example.com or sales@company.org for more information. Invalid: @invalid.com or test@.com';

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found emails:\n";
foreach my $email (@emails) {
    print "$email\n";
}

# You can also use it to find emails in a file or user input
# Uncomment the following lines to read from STDIN:
# print "\nEnter text to search for emails:\n";
# my $input = <STDIN>;
# chomp $input;
# my @found_emails = $input =~ /$email_regex/g;
# print "Emails found in input:\n";
# foreach my $email (@found_emails) {
#     print "$email\n";
# }