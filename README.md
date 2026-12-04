# Vehicle Insurance Propensity Pipeline: End-to-End MLOps with AWS S3, Docker & CI/CD

Welcome to this MLOps project, designed to demonstrate a robust pipeline for managing vehicle insurance data. This project aims to impress recruiters and visitors by showcasing the various tools, techniques, services, and features that go into building and deploying a machine learning pipeline for real-world data management. Follow along to learn about project setup, data processing, model deployment, and CI/CD automation!

---

## 📁 Project Setup and Structure

### Step 1: Project Template

- Start by executing the `template.py` file to create the initial project template, which includes the required folder structure and placeholder files.

### Step 2: Package Management

- Write the setup for importing local packages in `setup.py` and `pyproject.toml` files.
- **Tip**: Learn more about these files from `crashcourse.txt`.

### Step 3: Virtual Environment and Dependencies

- Create a virtual environment and install required dependencies from `requirements.txt`:
  ```bash
  conda create -n vehicle python=3.10 -y
  conda activate vehicle
  pip install -r requirements.txt
  ```
- Verify the local packages by running:
  ```bash
  pip list
  ```

---

## 📊 MongoDB Setup and Data Management

### Step 4: MongoDB Atlas Configuration

1. Sign up for [MongoDB Atlas](https://www.mongodb.com/cloud/atlas) and create a new project.
2. Set up a free M0 cluster, configure the username and password, and allow access from any IP address (`0.0.0.0/0`).
3. Retrieve the MongoDB connection string for Python and save it (replace `<password>` with your password).

### Step 5: Pushing Data to MongoDB

1. Create a folder named `notebook`, add the dataset, and create a notebook file `mongoDB_demo.ipynb`.
2. Use the notebook to push data to the MongoDB database.
3. Verify the data in MongoDB Atlas under Database > Browse Collections.

---

## 📝 Logging, Exception Handling, and EDA

### Step 6: Set Up Logging and Exception Handling

- Create logging and exception handling modules. Test them on a demo file `demo.py`.

### Step 7: Exploratory Data Analysis (EDA) and Feature Engineering

- Analyze and engineer features in the `EDA` and `Feature Engg` notebook for further processing in the pipeline.

---

## 📥 Data Ingestion

### Step 8: Data Ingestion Pipeline

- Define MongoDB connection functions in `configuration.mongo_db_connections.py`.
- Develop data ingestion components in the `data_access` and `components.data_ingestion.py` files to fetch and transform data.
- Update `entity/config_entity.py` and `entity/artifact_entity.py` with relevant ingestion configurations.
- Run `demo.py` after setting up MongoDB connection as an environment variable.

### Setting Environment Variables

- Set MongoDB URL:
  ```bash
  # For Bash
  export MONGODB_URL="mongodb+srv://<username>:<password>...."
  # For Powershell
  $env:MONGODB_URL = "mongodb+srv://<username>:<password>...."
  ```
- **Note**: On Windows, you can also set environment variables through the system settings.

---

## 🔍 Data Validation, Transformation & Model Training

### Step 9: Data Validation

- Define schema in `config.schema.yaml` and implement data validation functions in `utils.main_utils.py`.

### Step 10: Data Transformation

- Implement data transformation logic in `components.data_transformation.py` and create `estimator.py` in the `entity` folder.

### Step 11: Model Training

- Define and implement model training steps in `components.model_trainer.py` using code from `estimator.py`.

---

## 🌐 AWS Setup for Model Evaluation & Deployment

### Step 12: AWS Setup

1. Log in to the AWS console, create an IAM user, and grant `AdministratorAccess`.
2. Set AWS credentials as environment variables.

   ```bash
   # For Bash
   export AWS_ACCESS_KEY_ID="YOUR_AWS_ACCESS_KEY_ID"
   export AWS_SECRET_ACCESS_KEY="YOUR_AWS_SECRET_ACCESS_KEY"
   ```

3. Configure S3 Bucket and add access keys in `constants.__init__.py`.

### Step 13: Model Evaluation and Pushing to S3

- Create an S3 bucket named `my-model-mlopsproj` in the `us-east-1` region.
- Develop code to push/pull models to/from the S3 bucket in `src.aws_storage` and `entity/s3_estimator.py`.

---

## 🚀 Model Evaluation, Model Pusher, and Prediction Pipeline

### Step 14: Model Evaluation & Model Pusher

- Implement model evaluation and deployment components.
- Create `Prediction Pipeline` and set up `app.py` for API integration.

### Step 15: Static and Template Directory

- Add `static` and `template` directories for web UI.

---

## 🔄 CI/CD Setup with Docker, GitHub Actions, and AWS

### Step 16 🐳 Quick Start: One-Command Docker Compose Execution (Recommended)

You can spin up the entire local cloud stack—**LocalStack S3**, **automated model registry seeding**, and the **FastAPI web application**—with a single command without manually configuring Conda or environment variables.

### Prerequisites

- Ensure **Docker Desktop** is running.
- _(Optional)_ Create a `.env` file in the project root with your `MONGODB_URL` if you plan to trigger the `/train` endpoint.

### 1. Start the Full Stack

Open a terminal in the project root directory (`Vehicle_Insurance`) and run:

```bash
docker compose up --build
```

What happens automatically under the hood:

1. **`vehicle_localstack`**: Boots a LocalStack (`v4.4.0`) container emulating AWS S3 on port `4566` and waits until its health check passes.
2. **`vehicle_s3_seeder`**: Creates the `my-model-mlopsproj` bucket and uploads the trained `model.pkl` artifact into `model-registry/model.pkl`.
3. **`vehicle_insurance_app`**: Starts the FastAPI web server on container port `5000`, mapped to host port **`5080`** (avoiding Windows Hyper-V port `5000` reservations).

### 2. Run Live Predictions

1. Open your browser and navigate to: **`http://127.0.0.1:5080`**
2. Enter customer and vehicle details into the web form and click **Submit** to view real-time **`Response-Yes`** or **`Response-No`** predictions.

### 3. Stop and Clean Up Containers

```bash
docker compose down
```

## 🛠️ Additional Resources

- **Crash Course on setup.py and pyproject.toml**: See `crashcourse.txt` for details.
- **GitHub Secrets**: Manage secrets for secure CI/CD pipelines.

---

## 🎯 Project Workflow Summary

1. **Data Ingestion** ➔ **Data Validation** ➔ **Data Transformation**
2. **Model Training** ➔ **Model Evaluation** ➔ **Model Deployment**
3. **CI/CD Automation** with GitHub Actions, Docker, AWS EC2, and ECR

---

## 💬 Connect

If you found this project helpful or have any questions, feel free to reach out!

---

# This README provides a structured walkthrough of the MLOps project, showcasing the end-to-end pipeline, cloud integration, CI/CD setup, and robust data handling capabilities.

MLOps Project - Vehicle Insurance Data Pipeline
Welcome to this MLOps project, designed to demonstrate a robust pipeline for managing vehicle insurance data. This project aims to impress recruiters and visitors by showcasing the various tools, techniques, services, and features that go into building and deploying a machine learning pipeline for real-world data management. Follow along to learn about project setup, data processing, model deployment, and CI/CD automation!

📁 Project Setup and Structure
Step 1: Project Template
Start by executing the template.py file to create the initial project template, which includes the required folder structure and placeholder files.
Step 2: Package Management
Write the setup for importing local packages in setup.py and pyproject.toml files.
Tip: Learn more about these files from crashcourse.txt.
Step 3: Virtual Environment and Dependencies
Create a virtual environment and install required dependencies from requirements.txt:
conda create -n vehicle python=3.10 -y
conda activate vehicle
pip install -r requirements.txt
Verify the local packages by running:
pip list
📊 MongoDB Setup and Data Management
Step 4: MongoDB Atlas Configuration
Sign up for MongoDB Atlas and create a new project.
Set up a free M0 cluster, configure the username and password, and allow access from any IP address (0.0.0.0/0).
Retrieve the MongoDB connection string for Python and save it (replace <password> with your password).
Step 5: Pushing Data to MongoDB
Create a folder named notebook, add the dataset, and create a notebook file mongoDB_demo.ipynb.
Use the notebook to push data to the MongoDB database.
Verify the data in MongoDB Atlas under Database > Browse Collections.
📝 Logging, Exception Handling, and EDA
Step 6: Set Up Logging and Exception Handling
Create logging and exception handling modules. Test them on a demo file demo.py.
Step 7: Exploratory Data Analysis (EDA) and Feature Engineering
Analyze and engineer features in the EDA and Feature Engg notebook for further processing in the pipeline.
📥 Data Ingestion
Step 8: Data Ingestion Pipeline
Define MongoDB connection functions in configuration.mongo_db_connections.py.
Develop data ingestion components in the data_access and components.data_ingestion.py files to fetch and transform data.
Update entity/config_entity.py and entity/artifact_entity.py with relevant ingestion configurations.
Run demo.py after setting up MongoDB connection as an environment variable.
Setting Environment Variables
Set MongoDB URL:

# For Bash

export MONGODB_URL="mongodb+srv://<username>:<password>...."

# For Powershell

$env:MONGODB_URL = "mongodb+srv://<username>:<password>...."
Note: On Windows, you can also set environment variables through the system settings.
🔍 Data Validation, Transformation & Model Training
Step 9: Data Validation
Define schema in config.schema.yaml and implement data validation functions in utils.main_utils.py.
Step 10: Data Transformation
Implement data transformation logic in components.data_transformation.py and create estimator.py in the entity folder.
Step 11: Model Training
Define and implement model training steps in components.model_trainer.py using code from estimator.py.
🌐 AWS Setup for Model Evaluation & Deployment
Step 12: AWS Setup
Log in to the AWS console, create an IAM user, and grant AdministratorAccess.

Set AWS credentials as environment variables.

# For Bash

export AWS_ACCESS_KEY_ID="YOUR_AWS_ACCESS_KEY_ID"
export AWS_SECRET_ACCESS_KEY="YOUR_AWS_SECRET_ACCESS_KEY"
Configure S3 Bucket and add access keys in constants.**init**.py.

Step 13: Model Evaluation and Pushing to S3
Create an S3 bucket named my-model-mlopsproj in the us-east-1 region.
Develop code to push/pull models to/from the S3 bucket in src.aws_storage and entity/s3_estimator.py.
🚀 Model Evaluation, Model Pusher, and Prediction Pipeline
Step 14: Model Evaluation & Model Pusher
Implement model evaluation and deployment components.
Create Prediction Pipeline and set up app.py for API integration.
Step 15: Static and Template Directory
Add static and template directories for web UI.
🔄 CI/CD Setup with Docker, GitHub Actions, and AWS
Step 15: Static and Template Directory
Add static and template directories for web UI.

🔄 CI/CD Setup with Docker, GitHub Actions, and LocalStack Emulation

Step 16: Docker and Pipeline Setup

- Create an optimized, lightweight multi-platform Linux Dockerfile using a `python:3.10-slim-bookworm` base.
- Configure a `.dockerignore` file to exclude local virtual environments (`vehicle/`), caching directories (`__pycache__/`), and local logs to keep the image context clean.
- Set up a flat GitHub Actions workflow (`.github/workflows/aws.yaml`) configured to bypass external cloud dependencies by routing all core AWS operations through an emulated LocalStack container [LS1].

Step 17: LocalStack Cloud Simulation & Validation

- The GitHub Actions runner boots a local Mock LocalStack Service (v4.4.0) to emulate cloud S3 systems for free without live billing accounts [LS1].
- Automatically executes an isolated multi-pass environment dependency setup (`--no-deps`) to lock down target machine learning model weights (`scikit-learn==1.7.2`, `pandas==2.3.3`).
- Launches an automated `seed_s3.py` script inside the runner to test bucket allocation and model artifact registration against `http://127.0.0.1:4566`.
- Compiles the final verified application image container layout automatically on every push.

Step 18: Live Cloud Deployment Blueprint (Production Phase)
When ready to switch from local mock validation to a live AWS cloud environment:

- Create an IAM User (`usvisa-user`) and configure repository secrets under GitHub Settings for `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_DEFAULT_REGION`, and `ECR_REPO` [LS1].
- Spin up an AWS EC2 Ubuntu instance, install Docker, and register the system as a GitHub Self-Hosted Runner.
- Update your security inbound rules on the AWS console to open Custom TCP Port `5000` (matching your web application's routing framework).
- Access your production deployment globally by visiting `http://<YOUR_EC2_PUBLIC_IP>:5000`.

🛠️ Additional Resources
Crash Course on setup.py and pyproject.toml: See crashcourse.txt for details.
GitHub Secrets: Manage secrets for secure CI/CD pipelines.

🎯 Project Workflow Summary
Data Ingestion ➔ Data Validation ➔ Data Transformation
Model Training ➔ Model Evaluation ➔ Model Deployment
CI/CD Automation with GitHub Actions, Docker, LocalStack Emulation, and AWS Architecture Blueprint [LS1]
💬 Connect
If you found this project helpful or have any questions, feel free to reach out!

# in this code we have change our ci/cdw
