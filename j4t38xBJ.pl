#!/usr/bin/perl
# Log analysis results
# Generated from log file: /workspace/test.log

# Error statistics:
# Errors: 4
# Warnings: 2
# Critical/Fatal: 2
# Total issues: 8

sub count_errors {
    my ($log_file) = ;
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
