#!/usr/bin/perl
# 错误统计结果
# 从日志文件: /workspace/test.log

my $error_count = 4;
my $warning_count = 2;
my $info_count = 4;

# 错误详情:
my @errors = (
    "2023-10-29 10:00:10 ERROR Database connection failed",
    "2023-10-29 10:00:20 ERROR Authentication failed for user admin",
    "2023-10-29 10:00:35 ERROR Failed to write to backup file",
    "2023-10-29 10:00:45 ERROR System shutdown due to critical error",
);

print "错误总数: $error_count\n";
print "警告总数: $warning_count\n";
print "信息总数: $info_count\n";
print "发现 " . scalar(@errors) . " 个错误条目\n";

# 也可以打印每个错误
foreach my $error_msg (@errors) {
    print "错误: $error_msg\n";
}
