=begin


Caching

Pros:
 - Improves read performance ( Memory and disk are much faster than network and this is where we store with cache things. )
 - Reduce the load or the amount of times we query to the database.

Cons:
 - May bring unconsistency if its not well handled.
 - Complexity
 - Consumes resources ( ram, memory)


Strategies 
 - Cache aside: Application has access to the cache and the storage. Is it in cache? if not, go to the database and save it.
 - Read through: Does not have acccess to storage, instead just with the cache. (more simple)
 - Write thorugh: When we update something it gets stored in the cache.

Policies:
 - LRU ( Least recently used) is faster and cheaper
 - LFU ( Least frecuently used) more complicated and requires more resources because it has a counter.
   ( To keep track of most frecuently keys)


REDIS
 - In memory key/value store limited by ram
 - Time to live ( how much time the cahceh will leave)
 - Can store cache in disk (persist data every second)
=end