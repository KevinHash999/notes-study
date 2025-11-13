=begin
	
Docker
is a tool to build containers.


Docker container
Unit of software that containts the code and the dependencias to run that code.


docker ps  - LIST all running containers
docker stop id  - stop a container



Docker images
	- Hold all the logic that the container needs
	- Templates for containers. 
	- The image contains the tools and the required tools to execute the code
	- Image is created with a dockerfile using build .
IMAGE TAG
 - name:tag ( name (node), tag ( version: 1))
 CREATE IMG WITH TAG
 - docker build -t node:latest . 

How to create a image
	- Via docker hub ( docker run node ) it will run a image in docker hub called node, 
		the latest
	- Creating ourself


Docker containers
  - Is my running application based on a image.
	- Execute the code within the images.
	- The running instance of an image.
	- I run a container BASED on a image.

With a image we can have multiple containers.


Image layers
	An image is build based on layers which are the instructions on the docker file, every
	instruction is a layer.
	-- When a layer changes ( code ) all the after layers will run again.

DOCKERFILE
COPY .. (the first dot represents all the files that are on the same level as the dockerfile will be copied, second: where its going to be stored in the container)
RUN (executes a command)
WORKDIR /app ( all the commands will be executed from this command )

RUN ( executes the command when the image gets created)
CMD (executes the command when the container gets started based on the image)

CMD ["node", "server.js"]

HOW TO SHARE IMAGES
- DockerHub

- Private registry


COMMANDS
- it ( interactive )
- docker run ( create a container of an image which terminates into running a container  )
- docker build . ( create an image based on a dockerfile ) ( dot means that the dockerfile is in my current folder im in the terminal )
- docker start ( runs a created container in dettach mode ( detach does not shows any log)) 
- p 3000:80 publish the container in a port ( exposed:listening from )
- a shows all containers also the ones that are stopped
  -a to run in attach mode
- d runs the container in detach mode, does not present any logs.
- attach ( attach to a container and it shows the log)
- logs -f ( shows logs from the container to keep listening WITH F)
- rm ( removes a container but first stop it. Can pass multiple container ej: a b c)
- rmi ( removes image)
- run -rm ( when ever the container stops , the container gets removed)
- inspect image-id ( information for the image, port exposed, env variables, etc )

