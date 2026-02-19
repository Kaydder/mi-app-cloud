FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Install dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code
COPY app.py .

# Set environment variable for port used by Cloud Run
ENV PORT=8080

# Expose the port
EXPOSE 8080

# Run the application
CMD ["python", "app.py"]