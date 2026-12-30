FROM python:3.14-slim

WORKDIR /app

ENV APP_ENV=production

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 8000

CMD ["python", "app.py"]

# Summary: Dockerfile instructions
# Instruction	Purpose

# FROM	Select base image
# WORKDIR	Set working directory
# COPY	Copy files into image
# RUN	Execute commands during building
# ENV	Set environment variables
# EXPOSE	Document intended container port
# CMD	Set default startup command
# ENTRYPOINT	Set the main executable