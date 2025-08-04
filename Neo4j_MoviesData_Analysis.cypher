name,query,id,parentId,isFolder
Movies_UseCases,,0,,true
1.	What people acted in a movie?,"//1.	What people acted in a movie?
MATCH (p:Person) -[r:ACTED_IN] ->(m:Movie)
RETURN p,r,m",1,0,false
2. What person directed a movie?,"//2. What person directed a movie?
MATCH(p:Person) -[r:DIRECTED] ->(m:Movie)
RETURN p,r,m",2,0,false
3.What movies did a person act in?,"//3.What movies did a person act in?
MATCH (p:Person)-[r:ACTED_IN]-> (m:Movie)
RETURN p.name, m.title
",3,0,false
4. How many users rated a movie?,"//4. How many users rated each movie?
MATCH (p:Person) -[r:REVIEWED]->(m:Movie)
RETURN m.title as movie , COUNT(r) as number_of_ratings",4,0,false
5. Who was the youngest person to act in a movie?,"// 5. Who was the youngest person to act in a movie?
MATCH (p:Person) -[r:ACTED_IN] -(m:Movie)
WHERE p.born is NOT NULL
RETURN p.name AS Actor, p.born AS Birth_year, m.title AS Movie
ORDER BY p.born DESC
LIMIT 1",5,0,false
6. What role did a person play in a movie?,"// 6. What role did a person play in a movie?
MATCH(p:Person) -[r:ACTED_IN]->(m:Movie)
RETURN p.name AS Name, r.roles AS Role, m.title AS Movie",6,0,false
7. What is the highest rated movie in a particular year according to IMDb?,"// 7. What is the highest rated movie in a particular year according to IMDb?

MATCH (m:Movie)
WHERE m.released STARTS WITH '1995'
RETURN m.title AS Movie, m.imdbRating AS Rating
ORDER BY m.imdbRating DESC
LIMIT 1
",7,0,false
8. What drama movies did an actor act in?,"// 8. What drama movies did an actor act in?
// Use case for the actor 'Tom Hanks'

MATCH (p:Person)-[:ACTED_IN]->(m:Movie)
WHERE p.name = 'Tom Hanks' AND 'Drama' IN m.genres
RETURN m.title AS Movie
",8,0,false
9. What users gave a movie a rating of 5?,"// 9. What users gave a movie a rating of 5?
// Run this Cypher code to test this use case using the movie 'Apollo 13'

MATCH (p:Person)-[r:REVIEWED]->(m:Movie {title: 'Apollo 13'})
WHERE r.rating = 5
RETURN p.name AS User, r.rating AS Rating
",9,0,false
10: What actors were born before 1950?,"// 10: What actors were born before 1950?
MATCH (p:Person) -[r:ACTED_IN]-()
WHERE p.born <1950
RETURN p.name as Name, p.born as Birth_Year",10,0,false