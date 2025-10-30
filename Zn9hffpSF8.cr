require "http_client"

# Example Crystal code using an external shard
class CrystalDemo
  def self.run
    puts "Crystal application with external shards!"
    
    # Using the http_client shard
    client = HTTP::Client.new("httpbin.org")
    response = client.get("/get")
    
    puts "Status: #{response.status_code}"
    puts "Response: #{response.body}"
    
    client.close
  end
end

CrystalDemo.run