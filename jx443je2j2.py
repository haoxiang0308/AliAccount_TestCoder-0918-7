import redis
import random
import string

def set_redis_key_value():
    """
    Connects to Redis and sets a key-value pair
    """
    try:
        # Connect to Redis (assumes Redis is running on localhost:6379)
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        
        # Generate a random key name
        random_key = 'key_' + ''.join(random.choices(string.ascii_letters + string.digits, k=10))
        random_value = 'value_' + ''.join(random.choices(string.ascii_letters + string.digits, k=15))
        
        # Set the key-value in Redis
        r.set(random_key, random_value)
        
        print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
        
        # Verify the value was set
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Could not connect to Redis. Please ensure Redis server is running.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    set_redis_key_value()