# Bank Churn MLOps

FastAPI service that predicts bank customer churn, with a model training pipeline, drift detection and a GitHub Actions CI/CD pipeline that deploys to Azure Container Apps.

## Endpoints

| Method | Path | Purpose |
| --- | --- | --- |
| GET | `/` | Service information |
| GET | `/health` | Health check |
| POST | `/predict` | Churn prediction for one customer |
| POST | `/predict/batch` | Churn predictions for several customers |
| POST | `/drift/check` | Check incoming data for drift |
| POST | `/drift/alert` | Raise a drift alert |

Interactive docs are served at `/docs` once the app is running.

## Getting started

```bash
pip install -r requirements.txt
python generate_data.py      # create the training dataset
python train_model.py        # train and save the model
uvicorn app.main:app --reload
```

Run the tests with `pytest`.

## Docker

```bash
docker build -t bank-churn-api .
docker run -p 8000:8000 bank-churn-api
```

The build trains a model if `model/` has none, so it works from a clean clone. A model you trained
yourself is used as it is.

## CI/CD

Pushing a tag such as `v1.0.0` runs the tests, builds the image and deploys it to Azure Container Apps. See [CICD_DEPLOYMENT_GUIDE.md](CICD_DEPLOYMENT_GUIDE.md) for the Azure setup.
