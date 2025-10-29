#!/usr/bin/perl
use strict;
use warnings;

# Function to generate a random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_string = '';
    for (1..$length) {
        $random_string .= $chars[rand @chars];
    }
    return $random_string . ".pl";
}

# Check if log file is provided as argument
if (@ARGV != 1) {
    print "Usage: $0 <log_file>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Check if log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Hash to store error counts
my %error_counts = ();
my $total_errors = 0;

# Open and read the log file
open(my $fh, '<', $log_file) or die "Could not open file '$log_file': $!";

while (my $line = <$fh>) {
    chomp $line;
    
    # Look for ERROR entries in the log
    if ($line =~ /ERROR/) {
        $total_errors++;
        
        # Extract the specific error message (after the timestamp and "ERROR")
        if ($line =~ /\d{4}-\d{2}-\d{2} \d{2}:\d{2}:\d{2} ERROR (.+)/) {
            my $error_msg = $1;
            $error_counts{$error_msg}++;
        } else {
            # If the format is different, count the entire line as error
            $error_counts{$line}++;
        }
    }
}

close($fh);

# Generate random filename for output
my $output_filename = generate_random_filename();

# Write the results to the randomly named Perl file
open(my $out_fh, '>', $output_filename) or die "Could not create output file '$output_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Generated log analysis results\n";
print $out_fh "# Log file analyzed: $log_file\n";
print $out_fh "# Total errors found: $total_errors\n\n";

print $out_fh "# Error breakdown:\n";
foreach my $error_msg (sort keys %error_counts) {
    print $out_fh "# $error_counts{$error_msg} occurrence(s): $error_msg\n";
}

print $out_fh "\n# Error counts hash\n";
print $out_fh "my \%error_counts = (\n";
foreach my $error_msg (sort keys %error_counts) {
    my $escaped_msg = $error_msg;
    $escaped_msg =~ s/\\/\\\\/g;  # Escape backslashes
    $escaped_msg =~ s/'/\\'/g;    # Escape single quotes
    print $out_fh "    '$escaped_msg' => $error_counts{$error_msg},\n";
}
print $out_fh ");\n\n";
print $out_fh "my \$total_errors = $total_errors;\n\n";
print $out_fh "# Print results\n";
print $out_fh "print \"Total errors: \$total_errors\\n\";\n";
print $out_fh "foreach my \$error (sort keys \%error_counts) {\n";
print $out_fh "    print \"\$error_counts{\$error} occurrence(s): \$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "Log analysis complete!\n";
print "Results saved to: $output_filename\n";
print "Total errors found: $total_errors\n";

if ($total_errors > 0) {
    print "Error breakdown:\n";
    foreach my $error_msg (sort keys %error_counts) {
        print "  $error_counts{$error_msg} occurrence(s): $error_msg\n";
    }
}