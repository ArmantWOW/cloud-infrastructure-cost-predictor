from pydantic import BaseModel, Field

class PredictionRequest(BaseModel):
    cpu: int = Field(gt=0)
    memory: int = Field(gt=0)
    storage: int = Field(gt=0)
