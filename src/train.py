from sklearn.linear_model import LinearRegression
import joblib
from utils import load_data, split_features_target

# Load data
df = load_data("data/costs.csv")

# Separarate variables
X, y = split_features_target(df)

# Create model
model = LinearRegression()

# Train
model.fit(X, y)

# Save model
joblib.dump(model, "models/model.pkl")

