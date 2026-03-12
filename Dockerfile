# Use the official Python image as the base
FROM python:3.10-slim

# Set the working directory inside the container
WORKDIR /usr/app

# Install standard dbt for PostgreSQL
RUN pip install --no-cache-dir dbt-postgres

# Copy your dbt project files into the container
COPY . .

ENV DBT_PROFILES_DIR=.

# Set the default command the container will run when it wakes up
CMD ["dbt", "run", "--profiles-dir", "."]