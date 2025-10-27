#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to match email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Sample text containing email addresses
my $text = <<'END_TEXT';
Contact us at support@example.com for more information.
You can also reach John at john.doe@company.org or
send feedback to feedback@website.net.
For urgent matters, email admin@business.co.uk
END_TEXT

print "Searching for email addresses...\n\n";

# Find all email addresses in the text
my @emails = $text =~ /$email_regex/g;

print "Found the following email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

print "\nDone!\n";