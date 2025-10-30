#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Define configuration data
config_data = {
  server_name: 'web-server-01',
  port: 8080,
  debug_mode: true,
  max_connections: 1000,
  db_host: 'localhost',
  db_port: 5432,
  db_name: 'myapp'
}

# Read the ERB template
template_content = File.read('config.erb')

# Create an ERB object and set the binding to our config data
erb = ERB.new(template_content)
generated_config = erb.result_with_hash(config_data)

# Generate a random filename
random_filename = "config_#{SecureRandom.hex(8)}.txt"

# Write the generated configuration to the random filename
File.write(random_filename, generated_config)

puts "Generated configuration file: #{random_filename}"