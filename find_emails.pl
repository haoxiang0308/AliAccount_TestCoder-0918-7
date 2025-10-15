#!/usr/bin/perl
use strict;
use warnings;

# Regular expression for matching email addresses
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b/;

# Sample text containing email addresses
my $text = <<'END_TEXT';
Contact us at support@example.com for more information.
You can also reach John at john.doe@company.org or
send feedback to feedback@website.net.
Invalid emails like @invalid.com or user@.com won't match.
END_TEXT

# Find all email addresses in the text
my @emails = $text =~ /($email_regex)/g;

print "Found email addresses:\n";
foreach my $email (@emails) {
    print "- $email\n";
}

# Save the found emails to a file
my $output_file = "found_emails_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $output_file) or die "Could not open file '$output_file' $!";
print $fh "Found email addresses:\n";
foreach my $email (@emails) {
    print $fh "- $email\n";
}
close($fh);

print "\nEmail addresses saved to: $output_file\n";