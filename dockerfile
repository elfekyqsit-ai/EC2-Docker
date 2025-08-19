# Use an official lightweight Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install dependencies
RUN pip install fastapi uvicorn

# Copy code into the container
COPY app.py .

# Expose port 8000
EXPOSE 8000

# Run the app
CMD ["python", "app.py"]
