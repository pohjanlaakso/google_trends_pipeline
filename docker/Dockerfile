# docker/Dockerfile

# Use a Rocker (R-focused) base image
FROM rocker/tidyverse:latest

# Set the working directory inside the container
WORKDIR /app

# Copy the R package requirements file and install them
# Ensure you have a 'requirements.R' file in your project root
COPY requirements.R /app/
RUN Rscript requirements.R

# Copy the R script and other necessary files
COPY data_fetch.R /app/

# Create a directory for the output
RUN mkdir -p /app/output

# The command to execute when the container starts
# This runs your R script
CMD ["Rscript", "data_fetch.R"]