=begin

Docker compose
Tool to run multiple build and run commands with just one command.
Replaces docker build and docker run with one configuration file.

--build ( need to rebuild images)


 
version: "3.8" # version of the Docker Compose spec which is being used
services: # "Services" are in the end the Containers that your app needs
  web:
    build: # Define the path to your Dockerfile for the image of this container
      context: .
      dockerfile: Dockerfile-web
    volumes: # Define any required volumes / bind mounts
      - logs:/app/logs
db:
 
build:
  context: ./db
  dockerfile: Dockerfile-web
volumes:
  - data:/data/db


docker compose up
docker compose run npm init --rm