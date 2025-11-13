=begin



VERTICAL SCALING
- instead of adding aditonal servers, i just add a bigger server which means more resources to the server i currently have.
- Add more hardware, cpu power, ram power.
- It has a limit, limit on amount of ram, amount of cpus.

HORIZONTAL SCALING
- Multiple servers
- Load balancer which distrubutes the request into the multiple servers.


Statefull 

Stateless
- Requests dont depend on something stored in the server from previous request.
- Each request should have all teh necessary information to handle the request.
- Dont save information from previous requests, instead, each request have all the infomration needed.
end


Serverless architecture 
Lambda server 
You give a snippet a code and they figure out how to handle it .

Cold stand by: having backups and whenever the system is down re create but at the cost of losing data .

Warm stand by:
- replication : is always copying data from the main database to the backup database 
- When things are written things are copy to the other database

Hot stand by: ( horizontal scaling) 
- instead of replication data is written in multiple databases hosts at the same time .

Sharding database: NOSQL
- Partition of the database 
- We can add multiple shards as needed.
- Each shard has its backup associated to it .
- Each shard is running replication.
- Combining data on multiple shards could be challenging .
- is common for NOSQL databases, because is hard to make joins.
- resharding is challenging because that new data need to be partitioned into all the shards.
- hotspots
- simple key/value stores.

Denormalizing
- When you have the data repeated in one place
Normalizing
- when data is not repetead.

