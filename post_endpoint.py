from fastapi import FastAPI
from pydantic import BaseModel
import random
import string
import os

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str = None
    value: int

@app.post("/items/")
async def create_item(item: Item):
    """
    POST endpoint that accepts item data and returns a confirmation
    """
    # Process the item data here
    response_data = {
        "id": random.randint(1, 1000),
        "name": item.name,
        "description": item.description,
        "value": item.value,
        "status": "created"
    }
    return response_data

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)