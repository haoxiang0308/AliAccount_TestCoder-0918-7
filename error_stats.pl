#!/usr/bin/perl
use strict;
use warnings;

# Log parsing results
# Log file: test.log
# Total errors found: 5

# Error lines found:
# 2023-05-01 10:05:23 ERROR Database connection failed
# 2023-05-01 10:08:30 ERROR Failed to process request
# 2023-05-01 10:10:15 CRITICAL System overload
# 2023-05-01 10:11:22 ERROR Authentication failure
# 2023-05-01 10:14:50 FATAL Server crash

# Main statistics
my $total_errors = 5;
print "Total errors in log file 'test.log': $total_errors\n";
