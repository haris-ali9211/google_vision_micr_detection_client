# Use an official Python runtime as a parent image
FROM python:3.10-slim

# Set the working directory
WORKDIR /app

# Copy requirements.txt to the working directory (we'll define this below)
COPY requirements.txt .

# Install system dependencies for opencv-python-headless and other packages
RUN apt-get update && apt-get install -y \
    libgl1-mesa-glx \
    libglib2.0-0


# Install the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY . .

# Set environment variables for Google Cloud
# Make sure the credentials are in the same directory as the Dockerfile
ENV GOOGLE_APPLICATION_CREDENTIALS=""

# Expose the port FastAPI will run on
EXPOSE 8000

# Run the FastAPI server
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]


