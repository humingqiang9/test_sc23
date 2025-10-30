#!/usr/bin/perl
use strict;
use warnings;

# Sample text containing email addresses
my $text = "Please contact us at support\@example.com or sales\@company.org for more information. You can also reach admin\@test.net";

# Regular expression to find email addresses
my @emails = $text =~ /([a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})/g;

# Print found emails
print "Found emails: " . join(", ", @emails) . "\n";

# Save results to a file with a random name
my $random_filename = "email_results_" . int(rand(10000)) . ".txt";
open(my $fh, '>', $random_filename) or die "Could not open file '$random_filename' $!";
print $fh "Found emails: " . join(", ", @emails) . "\n";
close($fh);

print "Results saved to: $random_filename\n";