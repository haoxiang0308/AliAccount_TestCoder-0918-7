require "http_client"
require "json"

# Example of using the HTTP client dependency
def fetch_data
  client = HTTP::Client.new("httpbin.org")
  response = client.get("/get")
  puts "Status: #{response.status_code}"
  puts "Body: #{response.body}"
  
  # Example of using JSON
  data = {"message" => "Hello, Crystal!", "language" => "Crystal"}
  json_string = data.to_json
  puts "JSON: #{json_string}"
  
  parsed = JSON.parse(json_string)
  puts "Parsed message: #{parsed["message"]}"
end

puts "Crystal application using Shards dependencies"
fetch_data