from fastapi import FastAPI
import uuid

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    Accepts a POST request with JSON data and returns a confirmation with a unique ID
    """
    item_id = str(uuid.uuid4())
    return {
        "id": item_id,
        "received_data": data,
        "message": "Data received successfully"
    }

# To run this application, use: uvicorn fastapi_endpoint_abc123:app --reload