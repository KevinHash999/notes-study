=begin


Load balancer
- Is a machine that servers as a layer to help distrubute the traffic between multiple servers that host the application.
- reverse proxy is what does all the logic.

how to know which server to pick?
 - Random
 - Round Robin ( distributes the traffic organized )
 - resoruce based
 - least connections

TYPES
 - Layer 4
 - Layer 7 (more complex)

Nginx

Benefits
	- if one of the server fails, load balancer goes to another server for the request.
	- Makes sysstem horizontal scalable and resilience.
=end