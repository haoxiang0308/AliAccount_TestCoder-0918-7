#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test-site.co.uk";

# Regular expression to find email addresses
my @emails = $text =~ /\b[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+\b/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "$email\n";
}