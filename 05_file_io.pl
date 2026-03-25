#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# 写文件
# ==============================
my $filename = "/tmp/perl_test.txt";

open(my $fh_write, '>', $filename) or die "无法写入文件 $filename: $!";
print $fh_write "第一行\n";
print $fh_write "第二行\n";
print $fh_write "第三行\n";
close($fh_write);
say "文件写入完成: $filename";

# ==============================
# 读文件（逐行）
# ==============================
say "\n--- 逐行读取 ---";
open(my $fh_read, '<', $filename) or die "无法读取文件 $filename: $!";
while (my $line = <$fh_read>) {
    chomp $line;   # 去掉行末换行符
    say "读到: $line";
}
close($fh_read);

# ==============================
# 读文件（一次读入所有行）
# ==============================
say "\n--- 读入所有行 ---";
open($fh_read, '<', $filename) or die "无法读取文件 $filename: $!";
my @lines = <$fh_read>;
close($fh_read);
chomp @lines;
say "共 " . scalar(@lines) . " 行";
say "第2行: $lines[1]";

# ==============================
# 追加写文件
# ==============================
open(my $fh_append, '>>', $filename) or die "无法追加文件 $filename: $!";
print $fh_append "追加的第四行\n";
close($fh_append);
say "\n追加完成";

# 重新读取确认
open($fh_read, '<', $filename) or die $!;
say "追加后内容:";
while (<$fh_read>) {
    chomp;
    say "  $_";
}
close($fh_read);

# ==============================
# 判断文件是否存在
# ==============================
say "\n--- 文件测试运算符 ---";
say "文件存在: " . (-e $filename ? "是" : "否");
say "是普通文件: " . (-f $filename ? "是" : "否");
say "是目录: "     . (-d $filename ? "是" : "否");
say "文件大小: " . (-s $filename) . " 字节";

# 清理临时文件
unlink $filename;
say "\n临时文件已删除";
