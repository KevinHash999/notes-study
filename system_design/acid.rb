=begin
A = Atomocity ( EITHER transaction fails or succeds )
- So if a transaction fails when its being written we roll it back. 
C = CONSISTENCY (Applying all the constraints so the data can be written followed those rules )
I = ISOLETION  ( Each transaction should be treated as independent, no transaction are affected by any other transation that is still in progress.)
D = Durability (  Once a transation is commited it stays even if the system crashes)


CAP THEOREM - Helps me choose a database for tackle a problem.
- Availability
- Consistency
- Partition-tolerance ( durability )


Consistency - Availability ( Mysql)
Availability - Partition-tolerance ( Cassandra )
Consistency - Partition-tolerance ( MongoDb , DynamoDb)
end