from fastapi import FastAPI
import uvicorn
import random
import string

app = FastAPI()

@app.post("/data")
async def create_item(data: dict):
    """
    A POST endpoint that accepts JSON data
    """
    # Process the incoming data
    item_id = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    response_data = {
        "id": item_id,
        "received_data": data,
        "message": "Data received successfully"
    }
    return response_data

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)