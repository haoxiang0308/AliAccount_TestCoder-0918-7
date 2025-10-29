#!/usr/bin/perl
# Generated log analysis results
# Log file analyzed: /workspace/test_log.log
# Total errors found: 5

# Error breakdown:
# 3 occurrence(s): Connection timeout
# 1 occurrence(s): Disk space full
# 1 occurrence(s): Invalid input format

# Error counts hash
my %error_counts = (
    'Connection timeout' => 3,
    'Disk space full' => 1,
    'Invalid input format' => 1,
);

my $total_errors = 5;

# Print results
print "Total errors: $total_errors\n";
foreach my $error (sort keys %error_counts) {
    print "$error_counts{$error} occurrence(s): $error\n";
}
