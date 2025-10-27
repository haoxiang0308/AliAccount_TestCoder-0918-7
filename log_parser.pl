#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate random filename
sub generate_random_filename {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# Function to count errors in log file
sub count_errors {
    my ($log_file) = @_;
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $critical_count = 0;
    
    while (my $line = <$fh>) {
        chomp $line;
        if ($line =~ /error/i) {
            $error_count++;
        }
        if ($line =~ /warning/i) {
            $warning_count++;
        }
        if ($line =~ /critical|fatal/i) {
            $critical_count++;
        }
    }
    
    close($fh);
    
    return ($error_count, $warning_count, $critical_count);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Check if log file is provided as argument
if (@ARGV < 1) {
    print "Usage: $0 <log_file>\n";
    print "Example: $0 /path/to/application.log\n";
    exit 1;
}

my $log_file = $ARGV[0];

# Verify log file exists
unless (-e $log_file) {
    print "Error: Log file '$log_file' does not exist.\n";
    exit 1;
}

# Count errors in the log file
my ($errors, $warnings, $criticals) = count_errors($log_file);

# Print results
print "Log file: $log_file\n";
print "Errors found: $errors\n";
print "Warnings found: $warnings\n";
print "Critical/Fatal errors found: $criticals\n";
print "Total issues found: " . ($errors + $warnings + $criticals) . "\n";

# Generate random filename and save results
my $random_filename = generate_random_filename();
print "\nSaving results to: $random_filename\n";

open(my $out_fh, '>', $random_filename) or die "Cannot create output file '$random_filename': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# Log analysis results\n";
print $out_fh "# Generated from log file: $log_file\n\n";
print $out_fh "# Error statistics:\n";
print $out_fh "# Errors: $errors\n";
print $out_fh "# Warnings: $warnings\n";
print $out_fh "# Critical/Fatal: $criticals\n";
print $out_fh "# Total issues: " . ($errors + $warnings + $criticals) . "\n\n";

# Include the parsing logic in the saved file
print $out_fh "sub count_errors {\n";
print $out_fh "    my (\$log_file) = @_;\n";
print $out_fh "    open(my \$fh, '<', \$log_file) or die \"Cannot open log file '\$log_file': \$!\";\n";
print $out_fh "    \n";
print $out_fh "    my \$error_count = 0;\n";
print $out_fh "    my \$warning_count = 0;\n";
print $out_fh "    my \$critical_count = 0;\n";
print $out_fh "    \n";
print $out_fh "    while (my \$line = <\$fh>) {\n";
print $out_fh "        chomp \$line;\n";
print $out_fh "        if (\$line =~ /error/i) {\n";
print $out_fh "            \$error_count++;\n";
print $out_fh "        }\n";
print $out_fh "        if (\$line =~ /warning/i) {\n";
print $out_fh "            \$warning_count++;\n";
print $out_fh "        }\n";
print $out_fh "        if (\$line =~ /critical|fatal/i) {\n";
print $out_fh "            \$critical_count++;\n";
print $out_fh "        }\n";
print $out_fh "    }\n";
print $out_fh "    \n";
print $out_fh "    close(\$fh);\n";
print $out_fh "    \n";
print $out_fh "    return (\$error_count, \$warning_count, \$critical_count);\n";
print $out_fh "}\n";

close($out_fh);

print "Script saved successfully!\n";