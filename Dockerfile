# Use Python base image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements.txt first (to cache dependencies)
COPY requirements.txt /app/

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the code
COPY . /app

# Run the bot
CMD ["python", "bot.py"]
