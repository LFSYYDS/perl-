#!/usr/bin/perl
use strict;
use warnings;

# 这是单行注释
# Hello World 示例

print "Hello, World!\n";
print "你好，Perl！\n";

# print 与 say 的区别：say 自动换行
use feature 'say';
say "say 会自动换行";

# 字符串拼接使用 .
my $greeting = "Hello" . ", " . "Perl";
say $greeting;

# 字符串重复使用 x
my $line = "-" x 20;
say $line;
