#!/usr/bin/perl
use strict;
use warnings;
use File::Basename;

# Function to generate a random filename
sub generate_random_filename {
    my $chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    my $filename = '';
    for (1..10) {
        $filename .= substr($chars, rand(length($chars)), 1);
    }
    return $filename . '.pl';
}

# Function to parse log file and count errors
sub parse_log_file {
    my ($log_file) = @_;
    
    # Check if log file exists
    unless (-e $log_file) {
        die "Log file '$log_file' does not exist!\n";
    }
    
    open(my $fh, '<', $log_file) or die "Cannot open log file '$log_file': $!";
    
    my $error_count = 0;
    my @error_lines = ();
    
    while (my $line = <$fh>) {
        chomp $line;
        
        # Look for common error patterns (case-insensitive)
        if ($line =~ /error|exception|critical|fatal|fail/i) {
            $error_count++;
            push @error_lines, $line;
        }
    }
    
    close($fh);
    
    return ($error_count, \@error_lines);
}

# Main script
print "Log File Error Counter\n";
print "======================\n";

# Get log file path from command line argument or use a default
my $log_file = $ARGV[0] || '/var/log/syslog';  # Default to system log, can be changed

if (@ARGV == 0) {
    print "Usage: $0 <log_file_path>\n";
    print "Using default log file: $log_file\n";
    print "Or provide a log file as an argument.\n";
    
    # For demo purposes, we'll create a sample log file
    print "Creating a sample log file for demonstration...\n";
    $log_file = 'sample.log';
    open(my $sample_fh, '>', $log_file) or die "Cannot create sample log file: $!";
    print $sample_fh "2023-10-01 10:00:01 INFO Application started\n";
    print $sample_fh "2023-10-01 10:00:05 DEBUG Processing request\n";
    print $sample_fh "2023-10-01 10:00:10 ERROR Database connection failed\n";
    print $sample_fh "2023-10-01 10:00:15 INFO Retrying connection\n";
    print $sample_fh "2023-10-01 10:00:20 ERROR Connection timeout\n";
    print $sample_fh "2023-10-01 10:00:25 WARNING Low memory\n";
    print $sample_fh "2023-10-01 10:00:30 CRITICAL System failure\n";
    print $sample_fh "2023-10-01 10:00:35 INFO Application shutdown\n";
    close($sample_fh);
    print "Sample log file 'sample.log' created.\n";
}

# Parse the log file
my ($error_count, $error_lines) = parse_log_file($log_file);

print "\nLog file: $log_file\n";
print "Total errors found: $error_count\n";
print "\nError lines:\n";
print "-" x 50 . "\n";
foreach my $error_line (@$error_lines) {
    print "$error_line\n";
}

# Generate random filename for the script
my $random_filename = generate_random_filename();

# Write this script to the randomly named file
open(my $out_fh, '<', __FILE__) or die "Cannot read current script: $!";
my @script_lines = <$out_fh>;
close($out_fh);

open(my $new_fh, '>', $random_filename) or die "Cannot create file '$random_filename': $!";
print $new_fh @script_lines;
close($new_fh);

print "\nThis script has been saved to a randomly named file: $random_filename\n";
print "The script can be used to analyze log files for errors.\n";