=begin

Caching: Is a mechanism to store information in memory so we dont hit the database n times.

Strategies:

Caching layer
- Keep in memories copies of values frecuently used
- excelent when for applications with more reads than writes
- Think about the expiratino policy, how long will the cache expire. Dont make it too short
- Cold start ( how to initially populate the caching layer to warm up the cache without bringin down whatever needs to be cached?)

Eviction Policies
LRU ( Least recently used )
LFU ( Least Frequently used )
FIFO ( First in First out )

Caching TEchnologies

- memcached ( in memory key/value store )
- Redis (Snapshots, pub/sub)
- Elasticache ( AWS )


CDNS
- Geografically distrubution of servers to avoid high latency when accessing my website. 
- cost a lot
Providers: Cloudfront, google cloud cdn, azure cdn.