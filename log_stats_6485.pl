#!/usr/bin/perl
# 日志分析统计结果
# 生成时间: Wed Oct 22 09:49:34 2025

use strict;
use warnings;

# 统计数据
my $log_file = '/workspace/test.log';
my $error_count = 4;
my $warning_count = 2;
my $critical_count = 1;

# 错误详情
my @error_lines = (
    "2023-06-15 10:31:02 ERROR Database connection failed",
    "2023-06-15 10:32:10 ERROR Authentication error",
    "2023-06-15 10:33:05 ERROR Unable to process request",
    "2023-06-15 10:35:01 ERROR Connection timeout",
);

# 打印结果
print "日志分析结果:\n";
print "日志文件: $log_file\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";
print "\n详细错误信息:\n";
for my $error (2023-06-15 10:31:02 ERROR Database connection failed 2023-06-15 10:32:10 ERROR Authentication error 2023-06-15 10:33:05 ERROR Unable to process request 2023-06-15 10:35:01 ERROR Connection timeout) {
    print "$error\n";
}
