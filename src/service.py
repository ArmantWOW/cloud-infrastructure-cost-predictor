import pandas as pd
from .model_loader import load_model

cost_model = load_model()

def predict_cost(cpu: int, memory: int, storage: int):
    data = pd.DataFrame([[cpu, memory, storage]],
                        columns=["cpu", "memory", "storage"])

    prediction = cost_model.predict(data)
    return float(prediction[0])
