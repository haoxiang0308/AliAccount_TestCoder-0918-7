#!/usr/bin/perl
use strict;
use warnings;

# 日志文件路径
my $log_file = shift || die "请提供日志文件路径作为参数\n";

# 检查日志文件是否存在
unless (-e $log_file) {
    die "日志文件 '$log_file' 不存在\n";
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!\n";

# 统计错误数量
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

while (my $line = <$fh>) {
    chomp $line;
    
    # 统计包含"error"的行（不区分大小写）
    if ($line =~ /error/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 同时统计警告和严重错误
    if ($line =~ /warning/i) {
        $warning_count++;
    }
    
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 输出统计结果
print "日志分析结果:\n";
print "总错误数: $error_count\n";
print "警告数: $warning_count\n";
print "严重错误数: $critical_count\n";
print "\n详细错误信息:\n";

for my $error (@error_lines) {
    print "$error\n";
}

# 生成随机的.pl文件名
my $random_num = int(rand(10000));
my $output_file = "log_stats_$random_num.pl";

# 创建一个包含统计结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!\n";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 日志分析统计结果\n";
print $out_fh "# 生成时间: " . localtime() . "\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 统计数据\n";
print $out_fh "my \$log_file = '$log_file';\n";
print $out_fh "my \$error_count = $error_count;\n";
print $out_fh "my \$warning_count = $warning_count;\n";
print $out_fh "my \$critical_count = $critical_count;\n\n";

print $out_fh "# 错误详情\n";
print $out_fh "my \@error_lines = (\n";
for my $error (@error_lines) {
    # 转义特殊字符
    $error =~ s/\\/\\\\/g;  # 转义反斜杠
    $error =~ s/\"/\\\"/g;  # 转义双引号
    print $out_fh "    \"$error\",\n";
}
print $out_fh ");\n\n";

print $out_fh "# 打印结果\n";
print $out_fh "print \"日志分析结果:\\n\";\n";
print $out_fh "print \"日志文件: \$log_file\\n\";\n";
print $out_fh "print \"总错误数: \$error_count\\n\";\n";
print $out_fh "print \"警告数: \$warning_count\\n\";\n";
print $out_fh "print \"严重错误数: \$critical_count\\n\";\n";
print $out_fh "print \"\\n详细错误信息:\\n\";\n";
print $out_fh "for my \$error (\@error_lines) {\n";
print $out_fh "    print \"\$error\\n\";\n";
print $out_fh "}\n";

close($out_fh);

print "\n结果已保存到: $output_file\n";