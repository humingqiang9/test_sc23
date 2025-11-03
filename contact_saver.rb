#!/usr/bin/env ruby

# Create a hash with contact information
contact_info = {
  name: "Juan Pérez",
  email: "juan.perez@example.com",
  phone: "+1-555-123-4567",
  address: "123 Main Street, City, Country",
  company: "Example Corp",
  position: "Software Developer"
}

# Generate a random filename
random_filename = "contact_#{rand(1000..9999)}.txt"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.write("Contact Information:\n")
  file.write("=" * 20 + "\n")
  contact_info.each do |key, value|
    file.write("#{key.to_s.capitalize}: #{value}\n")
  end
end

puts "Contact information saved to: #{random_filename}"
puts "Content:"
puts contact_info