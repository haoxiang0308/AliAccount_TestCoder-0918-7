#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# 函数：生成随机文件名
sub generate_random_name {
    my $length = 8;
    my @chars = ('a'..'z', 'A'..'Z', '0'..'9');
    my $random_name = '';
    for (1..$length) {
        $random_name .= $chars[rand @chars];
    }
    return $random_name . '.pl';
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出统计文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || 'error_stats.txt';

# 检查日志文件是否存在
unless (-e $log_file) {
    print "错误: 日志文件 '$log_file' 不存在\n";
    exit 1;
}

# 打开日志文件
open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";

# 初始化错误计数器
my %error_counts = (
    'ERROR' => 0,
    'FATAL' => 0,
    'WARNING' => 0,
    'CRITICAL' => 0
);

# 逐行读取日志文件
while (my $line = <$fh>) {
    chomp $line;
    
    # 统计不同类型的错误
    $error_counts{'ERROR'}++ if $line =~ /\bERROR\b/i;
    $error_counts{'FATAL'}++ if $line =~ /\bFATAL\b/i;
    $error_counts{'WARNING'}++ if $line =~ /\bWARNING\b/i;
    $error_counts{'CRITICAL'}++ if $line =~ /\bCRITICAL\b/i;
}

close($fh);

# 输出统计结果到文件
open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
print $out_fh "日志文件: $log_file\n";
print $out_fh "错误统计结果:\n";
print $out_fh "ERROR: $error_counts{'ERROR'}\n";
print $out_fh "FATAL: $error_counts{'FATAL'}\n";
print $out_fh "WARNING: $error_counts{'WARNING'}\n";
print $out_fh "CRITICAL: $error_counts{'CRITICAL'}\n";

my $total_errors = $error_counts{'ERROR'} + $error_counts{'FATAL'} + $error_counts{'WARNING'} + $error_counts{'CRITICAL'};
print $out_fh "总错误数: $total_errors\n";

close($out_fh);

print "错误统计完成！结果已保存到 '$output_file'\n";

# 创建一个随机命名的脚本文件，包含相同的逻辑
my $random_script_name = generate_random_name();
open(my $script_fh, '>', $random_script_name) or die "无法创建随机命名的脚本文件: $!";

print $script_fh <<'SCRIPT_EOF';
#!/usr/bin/perl
use strict;
use warnings;

# 错误统计脚本 - 随机生成的文件
# 此脚本解析日志文件并统计错误次数

sub parse_log_errors {
    my ($log_file, $output_file) = @_;
    
    # 检查日志文件是否存在
    unless (-e $log_file) {
        print "错误: 日志文件 '$log_file' 不存在\n";
        return;
    }
    
    # 打开日志文件
    open(my $fh, '<', $log_file) or die "无法打开日志文件 '$log_file': $!";
    
    # 初始化错误计数器
    my %error_counts = (
        'ERROR' => 0,
        'FATAL' => 0,
        'WARNING' => 0,
        'CRITICAL' => 0
    );
    
    # 逐行读取日志文件
    while (my $line = <$fh>) {
        chomp $line;
        
        # 统计不同类型的错误
        $error_counts{'ERROR'}++ if $line =~ /\bERROR\b/i;
        $error_counts{'FATAL'}++ if $line =~ /\bFATAL\b/i;
        $error_counts{'WARNING'}++ if $line =~ /\bWARNING\b/i;
        $error_counts{'CRITICAL'}++ if $line =~ /\bCRITICAL\b/i;
    }
    
    close($fh);
    
    # 输出统计结果到文件
    open(my $out_fh, '>', $output_file) or die "无法创建输出文件 '$output_file': $!";
    print $out_fh "日志文件: $log_file\n";
    print $out_fh "错误统计结果:\n";
    print $out_fh "ERROR: $error_counts{'ERROR'}\n";
    print $out_fh "FATAL: $error_counts{'FATAL'}\n";
    print $out_fh "WARNING: $error_counts{'WARNING'}\n";
    print $out_fh "CRITICAL: $error_counts{'CRITICAL'}\n";
    
    my $total_errors = $error_counts{'ERROR'} + $error_counts{'FATAL'} + $error_counts{'WARNING'} + $error_counts{'CRITICAL'};
    print $out_fh "总错误数: $total_errors\n";
    
    close($out_fh);
    
    print "错误统计完成！结果已保存到 '$output_file'\n";
}

# 检查命令行参数
if (@ARGV < 1) {
    print "用法: $0 <日志文件路径> [输出统计文件路径]\n";
    exit 1;
}

my $log_file = $ARGV[0];
my $output_file = $ARGV[1] || 'error_stats.txt';

parse_log_errors($log_file, $output_file);
SCRIPT_EOF

close($script_fh);

print "随机命名的脚本已创建: $random_script_name\n";