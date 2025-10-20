import os
import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with a timestamp"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"fastapi_endpoint_{timestamp}_{random_string}.py"

def create_fastapi_endpoint_file():
    """Create a FastAPI endpoint file with a random name"""
    random_filename = generate_random_filename()
    filepath = os.path.join("/workspace", random_filename)
    
    fastapi_code = '''from fastapi import FastAPI
from pydantic import BaseModel
from typing import Optional
import uuid

app = FastAPI()

class Item(BaseModel):
    name: str
    description: Optional[str] = None
    price: float
    tax: Optional[float] = None

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns the saved item with an ID
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "name": item.name,
        "description": item.description,
        "price": item.price,
        "tax": item.tax,
        "message": "Item created successfully"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
'''
    
    with open(filepath, 'w') as f:
        f.write(fastapi_code)
    
    print(f"FastAPI endpoint saved to: {filepath}")
    return filepath

if __name__ == "__main__":
    create_fastapi_endpoint_file()