# 1. Start with Python
FROM python:3.12-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy the dependency list
COPY requirements.txt .

# 4. Install Flask
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy the application files
COPY . .

# 6. Document the application port
EXPOSE 5000

# 7. Start the application
CMD ["python", "app.py"]