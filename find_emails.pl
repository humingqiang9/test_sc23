#!/usr/bin/perl
use strict;
use warnings;

# Регулярное выражение для поиска email
my $email_regex = qr/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/;

# Пример текста для поиска
my $text = q{
    Контакты для связи:
    - Отдел продаж: sales@example.com
    - Поддержка: support@company.org
    - Личный адрес: john.doe+test@mail.co.uk
    - Ошибка: not-an-email@
    - Еще один: admin@test-domain.net
};

# Поиск всех email в тексте
my @emails = ($text =~ /($email_regex)/g);

print "Найденные email адреса:\n";
foreach my $email (@emails) {
    print "  - $email\n";
}

print "\nВсего найдено: " . scalar(@emails) . " email(ов)\n";
