=begin
TCP = transmission control protocol.
- is relaiable ( trusted )
- order messages
- slow
- comment networking protocol

UDCP = FOR FAST protocols when all you need is fast data ( streaming, stock market)
- Messages may not be ordered
- Speeds is more important than loosing some data.


 
HTTP  ( Hyper text transfer protocol )
 	- Request-response protocol.
	- Has status, body, headers.

Methods: Get ( fetch user), post( create), delete ( delete resource),
 put( update), path(do the same but partially for example just an attribute.) 

 post: can be used for get if there are many charecters

Status: Number that returns based on the call, 
200 success, 400: client error, 300: redirection, 500: server error 
100: validate informational.

REST - architectural style on how to struct api - guidelines how to build url
 - Standars url structure
 - Stander use of http verbs
 - Http status

Restfulness
 - Get ( Read )
 - Delete ( delete )
 - post ( create )
 - put ( update )

 urls:
 /[resource]/id

 Get /users/123


 Graphql ( transfer protocol released by facebook )

 - Fetching only the data that you need
 - Results are less cachablee beceuse you can modify which attributes to retrieve.
 - overfetching ( you can tell just what attributes you want to retrieve)
 - underfetching

 Query
 Mutations
 Fragments
=end