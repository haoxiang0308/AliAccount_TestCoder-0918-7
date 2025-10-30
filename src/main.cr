require "http_client"

# Example of using the HTTP client shard
def fetch_example
  client = HTTP::Client.new("httpbin.org")
  response = client.get("/get")
  puts "Status: #{response.status_code}"
  puts "Body: #{response.body}"
ensure
  client&.close
end

puts "Using external shard: HTTP::Client"
fetch_example