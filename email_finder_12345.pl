#!/usr/bin/perl
use strict;
use warnings;

# Function to find email addresses using regex
sub find_emails {
    my $text = shift;
    
    # Regular expression to match email addresses
    my @emails = $text =~ /\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b/g;
    
    return @emails;
}

# Example usage
my $sample_text = "Contact us at info@example.com or support@company.org for more information. You can also reach john.doe+newsletter@domain.co.uk";

my @found_emails = find_emails($sample_text);

print "Found email addresses:\n";
foreach my $email (@found_emails) {
    print "- $email\n";
}

# If you want to search in a file, uncomment the following code:
# open(my $fh, '<', 'input.txt') or die "Could not open file: $!";
# my $content = do { local $/; <$fh> };
# close($fh);
# 
# my @file_emails = find_emails($content);
# print "\nEmails found in file:\n";
# foreach my $email (@file_emails) {
#     print "- $email\n";
# }