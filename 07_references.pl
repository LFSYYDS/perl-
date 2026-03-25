#!/usr/bin/perl
use strict;
use warnings;
use feature 'say';

# ==============================
# 标量引用
# ==============================
say "--- 标量引用 ---";
my $x = 42;
my $ref = \$x;          # \ 取引用

say "值: $x";
say "引用: $ref";
say "解引用: $$ref";    # $$ 解引用

$$ref = 100;            # 通过引用修改原值
say "修改后: $x";

# ==============================
# 数组引用
# ==============================
say "\n--- 数组引用 ---";
my @arr = (1, 2, 3, 4, 5);
my $aref = \@arr;

say "数组引用: $aref";
say "解引用（全部）: @$aref";
say "第2个元素: $$aref[1]";          # 方式1
say "第2个元素: $aref->[1]";         # 方式2（推荐）

# 匿名数组引用
my $anon_aref = [10, 20, 30];
say "匿名数组第1个: $anon_aref->[0]";

# ==============================
# 哈希引用
# ==============================
say "\n--- 哈希引用 ---";
my %hash = (name => "Bob", age => 25);
my $href = \%hash;

say "name: $$href{name}";         # 方式1
say "age:  $href->{age}";         # 方式2（推荐）

# 匿名哈希引用
my $person = { name => "Carol", city => "Shanghai" };
say "匿名哈希 name: $person->{name}";

# ==============================
# 数组的数组（二维数组）
# ==============================
say "\n--- 二维数组 ---";
my @matrix = (
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
);

for my $row (@matrix) {
    say join("  ", @$row);
}
say "matrix[1][2] = $matrix[1][2]";

# ==============================
# 哈希的哈希（嵌套哈希）
# ==============================
say "\n--- 嵌套哈希 ---";
my %employees = (
    alice => { dept => "Engineering", salary => 10000 },
    bob   => { dept => "Marketing",   salary => 8000  },
);

for my $name (sort keys %employees) {
    say "$name: dept=$employees{$name}{dept}, salary=$employees{$name}{salary}";
}

# 动态添加
$employees{carol} = { dept => "HR", salary => 7500 };
say "添加 carol 后员工数: " . scalar(keys %employees);

# ==============================
# 数组的哈希
# ==============================
say "\n--- 数组的哈希 ---";
my %skills = (
    alice => ["Perl", "Python", "C++"],
    bob   => ["Java", "Go"],
);

for my $name (sort keys %skills) {
    say "$name: " . join(", ", @{ $skills{$name} });
}
