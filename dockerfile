# Use an official lightweight Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install dependencies
RUN pip install fastapi uvicorn jinja2

# Copy code into the container
COPY app.py .
COPY templates/ ./templates/
COPY static/ ./static/

# Expose port 8000
EXPOSE 8000

# Run the app with uvicorn
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
