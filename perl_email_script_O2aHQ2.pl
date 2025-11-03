#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email-адресов
my $email_regex = qr/\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/;

# Пример текста с email-адресами
my $text = "Контактные данные: john.doe\@example.com, jane_smith\@test.org и admin\@website.net";

# Поиск и вывод найденных email-адресов
while ($text =~ /($email_regex)/g) {
    print "Найден email: $1\n";
}