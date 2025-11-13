=begin
Truncate and delete: Truncate removes all records when database, delete remove some records based on the where.

Data definition language (DDL):  commands are the commands which are used to define the database. CREATE, ALTER, DROP and TRUNCATE are some common DDL commands.
Data manipulation language (DML):  commands are commands which are used for manipulation or modification of data. INSERT, UPDATE and DELETE are some common DML commands.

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


inner join vs outer join
inner: when there is a match in both tables
outer: when there is a match in any of the tables.


WHERE / HAVING
having is used after group by.
where is before that aggregation.


collation = set to rules to determine how data is stored. CASE INSENSITIVE.


View ( a way to present )
Virtual table that contains information from a sql statement


duplicates
SELECT email, COUNT(*)
FROM Employees
GROUP BY email
HAVING COUNT(*) > 1;


Optimis locking ( when system aims for responsiveness )
 - Rare conflicts while the transaction is being made
 - Check conflicts before committing.
 - Allows concurrent transactions
 
Pesimist locking
 - Conflicts are going to happen
 - it locks data ensuring that only one transaction can access the data at a time.
 - Ensures data consisten


CI/CD
continiues integration
countinues deployment

=end

# ruby
# - singel table inherencia
# - polymoprhich associations
# - yield how to use it
# - 

#tdd
# - what is factory
# - mocking.

# -- integration test ( no )
# -- fixtures. where teh cassets is stored.
# -- engine and module ( no )
# -- why is bad to do get authentication.
# -- git pull and git fetch
# --- git cherrypick 


# ---- 
# 1. prepend() modules
# 2. n + 1
# 3. patrons 
# 4. event sourcing. ( database )
# 5. index cons
# 6. explain queries in db
# 7. stub and mock.
# 8. downside of microservices
# 9. transcations. 
# 10. isolation types.
-- 