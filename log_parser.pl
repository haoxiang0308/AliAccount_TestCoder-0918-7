#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 日志解析和错误统计脚本
sub parse_log_and_count_errors {
    my ($log_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    my $error_count = 0;
    my $warning_count = 0;
    my $info_count = 0;
    my @error_lines = ();
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计错误、警告和信息行
        if ($line =~ /ERROR|Error|error/i) {
            $error_count++;
            push @error_lines, $line;
        } elsif ($line =~ /WARNING|Warning|warning/i) {
            $warning_count++;
        } elsif ($line =~ /INFO|Info|info/i) {
            $info_count++;
        }
    }
    
    close($fh);
    
    # 创建随机命名的输出文件
    my $random_name = generate_random_name();
    my $output_file = $random_name . ".pl";
    
    # 将结果写入随机命名的Perl文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    
    print $out_fh "#!/usr/bin/perl\n";
    print $out_fh "# 错误统计结果\n";
    print $out_fh "# 从日志文件: $log_file\n\n";
    print $out_fh "my \$error_count = $error_count;\n";
    print $out_fh "my \$warning_count = $warning_count;\n";
    print $out_fh "my \$info_count = $info_count;\n\n";
    print $out_fh "# 错误详情:\n";
    print $out_fh "my \@errors = (\n";
    
    foreach my $error (@error_lines) {
        print $out_fh "    \"" . escape_string($error) . "\",\n";
    }
    
    print $out_fh ");\n\n";
    print $out_fh "print \"错误总数: \$error_count\\n\";\n";
    print $out_fh "print \"警告总数: \$warning_count\\n\";\n";
    print $out_fh "print \"信息总数: \$info_count\\n\";\n";
    print $out_fh "print \"发现 \" . scalar(\@errors) . \" 个错误条目\\n\";\n\n";
    print $out_fh "# 也可以打印每个错误\n";
    print $out_fh "foreach my \$error_msg (\@errors) {\n";
    print $out_fh "    print \"错误: \$error_msg\\n\";\n";
    print $out_fh "}\n";
    
    close($out_fh);
    
    print "错误统计已完成！结果已保存到: $output_file\n";
    print "错误总数: $error_count\n";
    print "警告总数: $warning_count\n";
    print "信息总数: $info_count\n";
}

# 生成随机文件名
sub generate_random_name {
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $name = 'log_stats_';
    
    for (1..8) {
        $name .= $chars[rand @chars];
    }
    
    return $name;
}

# 转义字符串中的特殊字符
sub escape_string {
    my ($str) = @_;
    $str =~ s/\\/\\\\/g;  # 转义反斜杠
    $str =~ s/"/\\"/g;    # 转义双引号
    return $str;
}

# 如果脚本直接运行，则解析命令行参数
if (@ARGV < 1) {
    print "用法: $0 <log_file_path>\n";
    print "示例: $0 /path/to/logfile.log\n";
    exit 1;
}

my $log_file = $ARGV[0];
parse_log_and_count_errors($log_file);