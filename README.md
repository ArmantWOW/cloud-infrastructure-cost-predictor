
Cloud Infrastructure Cost Predictor🚀 Overview

The Cloud Infrastructure Cost Predictor is a machine learning microservice designed to estimate the cost of cloud resources (CPU, RAM, and Storage) before they are deployed. This project serves as an end-to-end example of ML Engineering and Infrastructure as Code (IaC), bridging the gap between data science and production-grade DevOps practices.

🛠 Tech Stack
Category Tools
Language Python 
Backend FastAPI 
Machine Learning Scikit-learn, Pandas ContainerizationDocker 
InfrastructureTerraform, AWS (Planned) 

🏗 System Architecture

The service operates as a containerized microservice that exposes a REST API for real-time inference:
User Request ➔ FastAPI ➔ Prediction Service ➔ ML Model ➔ Predicted Cost.

ml-project/
├── src/                    # API and Service logic
│   ├── api.py              # FastAPI application
│   ├── service.py          # Prediction service logic 

Cloud Infrastructure Cost Predictor 🚀 Overview

The Cloud Infrastructure Cost Predictor is a machine learning microservice designed to estimate the cost of cloud resources based on system specifications. This project serves as an end-to-end example of ML Engineering and Production-Ready Deployment, bridging the gap between data science and DevOps.

Category,Tools
Language,Python 
Backend,FastAPI 
Machine Learning,"Scikit-learn, Pandas "
Containerization,Docker 
Infrastructure,"Terraform, AWS (Planned) "

 📂 Project Structure
 Following a modular microservice architecture:
├── src/                    # API and Service logic
│   ├── api.py              # FastAPI application
│   ├── service.py          # Prediction service logic
>>>>>>> 89b8364 (Initialize project structure and add source files)
│   ├── model_loader.py     # Model loading utilities
│   ├── schemas.py          # Request validation
│   ├── train.py            # Model training script
│   └── __init__.py         # Package initialization
├── models/                 # Trained ML models 
├── data/                   # Training datasets 
├── notebooks/              # Experimentation and EDA
├── Dockerfile              # Container definition 
└── requirements.txt        # Python dependencies

🚦 Getting Started
Running with Docker
The containerized service is available on Docker Hub for immediate deployment:Pull the image:Bashdocker pull armantwow/ml-cost-api:2.0
Run the container:Bashdocker run -d -p 8000:8000 armantwow/ml-cost-api:2.0
Access Documentation:
Open http://localhost:8000/docs to view the interactive Swagger API documentation.

🗺 DevOps Roadmap

Currently, the project is moving into Phase 2: Automated Deployment:
Infrastructure as Code: Automate AWS EC2 provisioning using Terraform.
Network Security: Configure VPCs and Security Groups via code.
CI/CD: Implement GitHub Actions to automate image builds and deployment.
Observability: (Wildcard) Integrate Prometheus and Grafana for real-time API monitoring.

=======
├── models/                 # Trained ML models
├── data/                   # Training datasets
├── notebooks/              # Experimentation and EDA
├── Dockerfile              # Container definition
└── requirements.txt        # Python dependencies

🚦 Getting Started

Local Setup

1. Install dependencies: pip install -r requirements.txt 
2. Start the API: uvicorn src.api:app --reload 

Running with Docker
The containerized service is available for immediate deployment:

1. Pull the image:
Bashdocker pull armantwow/ml-cost-api:2.0
2. Run the container:
Bashdocker run -d -p 8000:8000 armantwow/ml-cost-api:2.0

Access documentation at: http://localhost:8000/docs.

🗺 DevOps Roadmap

Moving into Phase 2: Automated Deployment:

Infrastructure as Code: Automate AWS EC2 provisioning using Terraform.
Network Security: Configure Security Groups via code.
CI/CD: Implement automated image builds and deployment pipelines.

