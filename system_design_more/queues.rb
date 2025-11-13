=begin
Queues

Deliver messages asyncronous.

Message queue
Publisher/sub

They have a publisher  ( The one who creates the queue )
They have a subscriber ( The server that reads that quue )

Message queue
	If we want the message to arrive to only one instace of a server.

	RabbitMQ
	- Heavy process
	- Messages are stored until consumer retrieves them.

Pub/sub ( used as  notification mecanism.)
	When i want to notify multiples servers that the event happen.

	Kafka
	- Event streaming platform
=end