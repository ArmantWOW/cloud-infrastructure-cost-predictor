from fastapi import FastAPI
from src.schemas import PredictionRequest
from src.service import predict_cost
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = FastAPI()

@app.get("/")
def health():
    logger.info("Health check endpoint called")
    return {"message": "I am alive"}

@app.post("/predict")
def predict(request: PredictionRequest):

    logger.info(
        f"Prediction request received: cpu={request.cpu}, memory={request.memory}, storage={request.storage}"
    )

    try:
        result = predict_cost(
            request.cpu,
            request.memory,
            request.storage
        )

        logger.info(f"Prediction result: {result}")

        return {"predicted_cost": result}

    except Exception as e:
        logger.error(f"Prediction failed: {str(e)}")
        return {"error": "Prediction failed"}