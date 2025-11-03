#!/usr/bin/env ruby

# Create a hash with contact information
contact_info = {
  name: "Juan Pérez",
  email: "juan.perez@example.com",
  phone: "+1-555-123-4567",
  address: {
    street: "123 Main St",
    city: "Anytown",
    state: "CA",
    zip_code: "90210"
  },
  company: "Tech Solutions Inc.",
  position: "Software Developer"
}

# Generate a random filename
random_filename = "contact_#{rand(1000..9999)}.rb"

# Save the hash to the file
File.open(random_filename, 'w') do |file|
  file.write("contact_info = ")
  file.write(contact_info.to_s)
end

puts "Contact information saved to: #{random_filename}"
puts "Content: #{contact_info}"