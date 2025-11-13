=begin

LINKED LISTS ( have head and tail)
HEAD        TAIL 
1 - 2 - 3 - 4
SinglLe linked list
 - Sequential access 
 - Stack ( LIFO ), queues (FIFO)
 - 
doouble linnked lisst
 - Has previous and next
 - Insert at front or back o(1)
 - Access o(n)
 - Deques ( double ended queues)
 - Most recently used 


Binary tree
- Each node has a left and right child
- Usefull for search.
- Access o(log(n)) O(n) worst case.
- Insert / delete is o(log(n))
O(n) worst case scenario when searching.

Hash table
insert and delete o(1)

Graphs and graph traversal ( social network )
- Nodes connected in arbitrary way with edges.
- People are connected with other friends.
- traversal strategies bfs ( breadth-first-search)
  iS THE COMMOn one.
	working way out to each connection from the start to the end.
- depth first search ( dFS)
  goes all the way down with one path, then tries another path.


Search algorithms
 - Linear search 0(n) goes from the start until we find what we are looking for. 
 - Binary search: We first Sort data and then start in the middle. if i look in the middle i know that the value could be 
 either in the left or right based of what im looking for.
  if that is bigger, we move to the second portion of the array, if its smaller move the first half. O(log(n))

Sorting Algorithms
Insertion: O(n) - O(n^2) worst case
Merge sort: O(nlog(n))
Quicksort: O(n log(n)) Very Fast
Bubbe sort: Inefficient O(n^2)


Information Retreval
- Elastic Search
Foward index 
inverted index
( maps keyword were that key is appear in the document)
rank those keywords based on how many times appear.

TF-IDF 
- What tearms are more recurrent in a document?
- How often a word occurs in a document.

PageRank ( google solution for searching)

