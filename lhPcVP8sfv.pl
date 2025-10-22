#!/usr/bin/perl
# 统计结果生成脚本
# 从日志文件: /workspace/test.log 生成

use strict;
use warnings;

# 错误统计
my $total_errors = 5;
my $total_warnings = 2;
my $total_critical = 2;

# 打印统计结果
print "日志文件 '/workspace/test.log' 的统计结果:\n";
print "错误总数: $total_errors\n";
print "警告总数: $total_warnings\n";
print "严重错误总数: $total_critical\n";
