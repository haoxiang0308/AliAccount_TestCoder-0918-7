#!/usr/bin/perl
use strict;
use warnings;

# Regular expression to find email addresses
my $email_pattern = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Text to search for emails
my $sample_text = <<'END_TEXT';
Here are some email addresses:
- valid@example.com
- user.name+tag@domain.co.uk
- test123@sub.domain.org
- invalid@.com (this won't match)
- @invalid.com (this won't match either)
- another.valid.email@company.info
END_TEXT

print "Searching for email addresses in the text...\n\n";

# Find all matches
my @found_emails = $sample_text =~ /$email_pattern/g;

print "Found " . scalar(@found_emails) . " email addresses:\n";
for my $email (@found_emails) {
    print "  * $email\n";
}

print "\nDone!\n";