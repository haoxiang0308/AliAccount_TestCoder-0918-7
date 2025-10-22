import redis
import random
import string

# Create a Redis client
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Set a key-value pair in Redis
    key = 'my_key'
    value = 'my_value'
    r.set(key, value)
    
    print(f"Set key '{key}' with value '{value}' in Redis")
except redis.exceptions.ConnectionError:
    print("Redis server not available, but generating random file anyway...")
    r = None

# Generate a random filename and save this script to it
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Get the current script content
script_content = '''import redis
import random
import string

# Create a Redis client
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Set a key-value pair in Redis
    key = 'my_key'
    value = 'my_value'
    r.set(key, value)
    
    print(f"Set key '{{key}}' with value '{{value}}' in Redis")
except redis.exceptions.ConnectionError:
    print("Redis server not available, but generating random file anyway...")
    r = None

# Generate a random filename and save this script to it
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Get the current script content
# [Content would be here, but it's dynamic]

# Write the script content to the new random filename
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to {{random_filename}}")
'''

# Write the script content to the new random filename
with open(random_filename, 'w') as f:
    f.write(script_content)

print(f"Script saved to {random_filename}")