#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径>\n";
    exit 1;
}

my $log_file = $ARGV[0];

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开文件 '$log_file': $!";

# 统计错误计数
my $error_count = 0;
my $warning_count = 0;
my $critical_count = 0;
my @error_lines = ();

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 检查错误关键词（不区分大小写）
    if ($line =~ /error|exception|fatal|critical|failed/i) {
        $error_count++;
        push @error_lines, $line;
    }
    
    # 单独统计警告
    if ($line =~ /warning|warn/i) {
        $warning_count++;
    }
    
    # 单独统计严重错误
    if ($line =~ /critical|fatal/i) {
        $critical_count++;
    }
}

close($fh);

# 生成随机文件名
my $random_name = generate_random_name();
my $output_file = $random_name . ".pl";

# 创建包含统计结果的Perl脚本
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";

print $out_fh "#!/usr/bin/perl\n";
print $out_fh "# 统计结果生成脚本\n";
print $out_fh "# 从日志文件: $log_file 生成\n\n";
print $out_fh "use strict;\n";
print $out_fh "use warnings;\n\n";

print $out_fh "# 错误统计\n";
print $out_fh "my \$total_errors = $error_count;\n";
print $out_fh "my \$total_warnings = $warning_count;\n";
print $out_fh "my \$total_critical = $critical_count;\n\n";

print $out_fh "# 打印统计结果\n";
print $out_fh "print \"日志文件 '$log_file' 的统计结果:\\n\";\n";
print $out_fh "print \"错误总数: \$total_errors\\n\";\n";
print $out_fh "print \"警告总数: \$total_warnings\\n\";\n";
print $out_fh "print \"严重错误总数: \$total_critical\\n\";\n";

close($out_fh);

print "统计完成！结果已保存到: $output_file\n";
print "错误总数: $error_count\n";
print "警告总数: $warning_count\n";
print "严重错误总数: $critical_count\n";

# 生成随机名称的函数
sub generate_random_name {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $name = '';
    for (1..10) {  # 生成10个字符的随机名
        $name .= $chars[rand @chars];
    }
    return $name;
}