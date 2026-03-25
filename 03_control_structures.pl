#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# if / elsif / else
# ==============================
my $score = 85;

say "--- if/elsif/else ---";
if ($score >= 90) {
    say "优秀";
} elsif ($score >= 75) {
    say "良好";
} elsif ($score >= 60) {
    say "及格";
} else {
    say "不及格";
}

# unless（相当于 if not）
unless ($score < 60) {
    say "通过考试";
}

# 三元运算符
my $result = ($score >= 60) ? "pass" : "fail";
say "结果: $result";

# ==============================
# for 循环
# ==============================
say "\n--- for 循环 ---";
for (my $i = 1; $i <= 5; $i++) {
    print "$i ";
}
print "\n";

# ==============================
# foreach 循环
# ==============================
say "\n--- foreach 循环 ---";
my @colors = ("red", "green", "blue");
foreach my $color (@colors) {
    say "颜色: $color";
}

# 使用默认变量 $_
say "使用 \$_ 遍历:";
for (@colors) {
    say "  $_";
}

# ==============================
# while 循环
# ==============================
say "\n--- while 循环 ---";
my $count = 1;
while ($count <= 3) {
    say "count = $count";
    $count++;
}

# until（相当于 while not）
say "\n--- until 循环 ---";
my $n = 5;
until ($n <= 0) {
    print "$n ";
    $n--;
}
print "\n";

# ==============================
# next / last / redo
# ==============================
say "\n--- next（跳过偶数） ---";
for my $i (1..10) {
    next if $i % 2 == 0;  # 跳过偶数
    print "$i ";
}
print "\n";

say "\n--- last（遇到5停止） ---";
for my $i (1..10) {
    last if $i == 5;
    print "$i ";
}
print "\n";

# ==============================
# 范围运算符 ..
# ==============================
say "\n--- 范围 1..5 ---";
my @nums = (1..5);
say "@nums";
