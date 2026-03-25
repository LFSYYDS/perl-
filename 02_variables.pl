#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# 标量变量 (Scalar) - 以 $ 开头
# ==============================
my $name   = "Perl";
my $version = 5;
my $pi      = 3.14159;

say "语言: $name";
say "版本: $version";
say "圆周率: $pi";

# 数值运算
my $a = 10;
my $b = 3;
say "$a + $b = " . ($a + $b);
say "$a - $b = " . ($a - $b);
say "$a * $b = " . ($a * $b);
say "$a / $b = " . ($a / $b);
say "$a % $b = " . ($a % $b);   # 取余
say "$a ** $b = " . ($a ** $b); # 幂运算

# ==============================
# 数组 (Array) - 以 @ 开头
# ==============================
my @fruits = ("apple", "banana", "cherry");

say "\n--- 数组 ---";
say "数组: @fruits";
say "第一个元素: $fruits[0]";
say "最后一个元素: $fruits[-1]";
say "数组长度: " . scalar(@fruits);

# push / pop
push @fruits, "date";
say "push 后: @fruits";
my $popped = pop @fruits;
say "pop 出: $popped，数组: @fruits";

# shift / unshift
unshift @fruits, "avocado";
say "unshift 后: @fruits";
my $shifted = shift @fruits;
say "shift 出: $shifted，数组: @fruits";

# 数组切片
my @slice = @fruits[0, 1];
say "切片 [0,1]: @slice";

# ==============================
# 哈希 (Hash) - 以 % 开头
# ==============================
my %person = (
    name => "Alice",
    age  => 30,
    city => "Beijing",
);

say "\n--- 哈希 ---";
say "姓名: $person{name}";
say "年龄: $person{age}";
say "城市: $person{city}";

# 添加键值对
$person{email} = "alice\@example.com";

# 遍历哈希
say "所有键值对:";
for my $key (sort keys %person) {
    say "  $key => $person{$key}";
}

# 判断键是否存在
if (exists $person{age}) {
    say "age 键存在";
}

# 删除键
delete $person{email};
say "删除 email 后键数: " . scalar(keys %person);
