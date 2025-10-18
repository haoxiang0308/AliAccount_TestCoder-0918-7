#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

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

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    # Count errors in the log file
    open my $fh, '<', $log_file or die "Cannot open '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        # Look for common error patterns (case insensitive)
        if ($line =~ /error|exception|fatal|critical|fail/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close $fh;
    
    return ($error_count, \@error_lines);
}

# Main script
if (@ARGV < 1) {
    print "Usage: $0 <log_file> [output_file]\n";
    print "If output_file is not provided, a random filename will be generated.\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file;

if (@ARGV > 1) {
    $output_file = $ARGV[1];
} else {
    $output_file = generate_random_filename();
    print "Generated random output filename: $output_file\n";
}

# Parse the log file
my ($error_count, $error_lines) = parse_log_file($log_file);

# Create the output script
open my $out_fh, '>', $output_file or die "Cannot create '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# Log parsing results\n";
print $out_fh "# Log file: $log_file\n";
print $out_fh "# Total errors found: $error_count\n\n";

print $out_fh "# Error lines found:\n";
foreach my $line (@$error_lines) {
    print $out_fh "# " . substr($line, 0, 70) . (($line =~ /.{71,}/) ? "..." : "") . "\n";
}

print $out_fh "\n# Main statistics\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "print \"Total errors in log file '$log_file': \$total_errors\\n\";\n";

close $out_fh;

print "Successfully parsed log file '$log_file'\n";
print "Found $error_count errors\n";
print "Results saved to '$output_file'\n";