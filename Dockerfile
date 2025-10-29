# 1️⃣ Use an official Python image from Docker Hub
FROM python:3.9

# 2️⃣ Set working directory inside the container
WORKDIR /app

# 3️⃣ Copy project files into container
COPY . .

# 4️⃣ Install dependencies
RUN pip install -r requirements.txt

# 5️⃣ Expose port 5000 so the app can be accessed
EXPOSE 5000

# 6️⃣ Start the app
CMD ["python", "app.py"]

