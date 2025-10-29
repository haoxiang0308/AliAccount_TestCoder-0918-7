#!/usr/bin/perl
# Generated log analysis results
# Log file analyzed: sample.log
# Total errors found: 4

# Error breakdown:
# 2 occurrence(s): Database connection failed
# 1 occurrence(s): File not found
# 1 occurrence(s): Invalid user credentials

# Error counts hash
my %error_counts = (
    'Database connection failed' => 2,
    'File not found' => 1,
    'Invalid user credentials' => 1,
);

my $total_errors = 4;

# Print results
print "Total errors: $total_errors\n";
foreach my $error (sort keys %error_counts) {
    print "$error_counts{$error} occurrence(s): $error\n";
}
