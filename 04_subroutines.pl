#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# 定义与调用子程序
# ==============================

# 无参数子程序
sub greet {
    say "Hello from a subroutine!";
}

greet();

# ==============================
# 有参数的子程序
# ==============================
sub add {
    my ($x, $y) = @_;   # @_ 包含所有传入参数
    return $x + $y;
}

my $sum = add(3, 7);
say "3 + 7 = $sum";

# ==============================
# 返回多个值
# ==============================
sub min_max {
    my @nums = @_;
    my $min = $nums[0];
    my $max = $nums[0];
    for my $n (@nums) {
        $min = $n if $n < $min;
        $max = $n if $n > $max;
    }
    return ($min, $max);
}

my ($min, $max) = min_max(3, 1, 4, 1, 5, 9, 2, 6);
say "min=$min, max=$max";

# ==============================
# 默认参数值
# ==============================
sub say_hello {
    my $name = shift // "World";   # // 是定义或运算符
    say "Hello, $name!";
}

say_hello();
say_hello("Perl");

# ==============================
# 递归
# ==============================
sub factorial {
    my ($n) = @_;
    return 1 if $n <= 1;
    return $n * factorial($n - 1);
}

say "5! = " . factorial(5);
say "10! = " . factorial(10);

# ==============================
# 将子程序赋值给变量（代码引用）
# ==============================
my $square = sub {
    my ($x) = @_;
    return $x * $x;
};

say "4^2 = " . $square->(4);

# 将子程序作为参数传递
sub apply {
    my ($func, @args) = @_;
    return $func->(@args);
}

say "apply square to 5: " . apply($square, 5);
