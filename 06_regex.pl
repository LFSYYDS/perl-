#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# 基本匹配  =~  m//
# ==============================
my $str = "Hello, Perl 5.38!";

say "--- 基本匹配 ---";
if ($str =~ /Perl/) {
    say "'$str' 包含 'Perl'";
}

# 不匹配  !~
if ($str !~ /Python/) {
    say "不包含 'Python'";
}

# ==============================
# 捕获组
# ==============================
say "\n--- 捕获组 ---";
if ($str =~ /Perl (\d+\.\d+)/) {
    say "版本号: $1";
}

# 多个捕获组
my $date = "2026-03-25";
if ($date =~ /(\d{4})-(\d{2})-(\d{2})/) {
    say "年=$1  月=$2  日=$3";
}

# ==============================
# 修饰符
# ==============================
say "\n--- 修饰符 ---";
my $text = "The Quick Brown Fox";

# i - 忽略大小写
say "包含 quick（忽略大小写）: " . ($text =~ /quick/i ? "是" : "否");

# g - 全局匹配（返回所有匹配）
my $words_str = "one two three one two one";
my @matches = ($words_str =~ /one/g);
say "one 出现次数: " . scalar(@matches);

# ==============================
# 替换  s///
# ==============================
say "\n--- 替换 s/// ---";
my $s = "I love cats and cats love me";
(my $s2 = $s) =~ s/cats/dogs/;        # 只替换第一个
say "替换第一个: $s2";

(my $s3 = $s) =~ s/cats/dogs/g;       # 替换所有
say "替换全部: $s3";

# 忽略大小写替换
my $s4 = "Hello HELLO hello";
$s4 =~ s/hello/Hi/gi;
say "忽略大小写替换: $s4";

# ==============================
# 分割  split
# ==============================
say "\n--- split ---";
my $csv = "apple,banana,cherry,date";
my @items = split(/,/, $csv);
say "split 结果: " . join(" | ", @items);

# ==============================
# 连接  join
# ==============================
say "join 结果: " . join("-", @items);

# ==============================
# 常用元字符速查
# ==============================
say "\n--- 元字符示例 ---";
my @tests = ("abc123", "hello", "test_99", "2026");
for my $t (@tests) {
    my @found;
    push @found, "有数字"   if $t =~ /\d/;
    push @found, "有字母"   if $t =~ /[a-zA-Z]/;
    push @found, "有下划线" if $t =~ /_/;
    say "$t: " . join(", ", @found);
}
