#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Contact us at support\@example.com or sales\@company.org for more info. You can also reach john.doe+newsletter\@sub.domain.co.uk.";

# Regular expression to find email addresses
# This regex looks for:
# - A sequence of word characters, dots, or hyphens
# - Followed by an @ symbol
# - Followed by a sequence of word characters or hyphens
# - Followed by one or more groups of a dot and more word characters or hyphens
# The original regex had capturing groups which only captured parts of the match.
# We redefine the array here to use a regex that captures the whole email address.
my @emails = $text =~ /[\w\.\-]+@[\w\-]+(?:\.[\w\-]+)+/g;

print "Found emails: @emails\n";

# Write the found emails to a file with a random name
my $filename = "found_emails_" . int(rand(10000)) . ".txt";
open my $fh, '>', $filename or die "Could not open file '$filename' $!";
foreach my $email (@emails) {
    print $fh "$email\n";
}
close $fh;

print "Emails saved to '$filename'.\n";
