import os
from dotenv import load_dotenv
import joblib

load_dotenv()

MODEL_PATH = os.getenv("MODEL_PATH")

if MODEL_PATH is None:
    raise ValueError("MODEL_PATH enviroment variable not set")

def load_model():
    return joblib.load(MODEL_PATH)