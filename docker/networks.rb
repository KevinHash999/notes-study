=begin

CONNECT CONTAINER TO LOCAL MACHINE
#the ip to connect from docker to my local machine.
host.docker.internal


CONNECT CONTAINER TO CONTAINER
connect to database (mongo example)
- create an image pulling from dockerhub
- docker run mongo
- docker inspect mongo 
  retrieve from networksettings the value of IPaddress
- mongodb://172.17.0.2:27017 


Container Networks
allow multiple containers to communicate between each other.
--network  

ALL CONTAINERS NEED TO BE ON THE SAME NETWORK.
1) Create a network: docker netwrok create testing-network
2) docker run -d --name mongodb --network testing-network
3) use address mongodb://mongodb:27017/swfavorties
