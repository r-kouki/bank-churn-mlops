# Stage 1: make sure there is a model. model/ is not in git, so a clean clone has none.
# A model already in model/ is used as it is; otherwise one is trained, on data/bank_churn.csv
# if you have it and on generated data if not.
FROM python:3.9-slim AS model

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir --default-timeout=120 -r requirements.txt

COPY . .
RUN if [ ! -f model/churn_model.pkl ]; then \
        if [ ! -f data/bank_churn.csv ]; then python generate_data.py; fi && \
        python train_model.py; \
    fi

# Stage 2: the API
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir --default-timeout=120 -r requirements.txt

# Copy application code and the model
COPY app/ ./app/
COPY --from=model /app/model/ ./model/

# Expose port
EXPOSE 8000

# Start the application
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
