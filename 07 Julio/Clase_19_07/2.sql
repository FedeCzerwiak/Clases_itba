SELECT * FROM albums LIMIT 10

SELECT * FROM artists LIMIT 10

SELECT * 
FROM albums 
LEFT JOIN artists
ON albums.ArtistId = artists.ArtistId

SELECT * 
FROM artists
LEFT JOIN albums
ON albums.ArtistId = artists.ArtistId
WHERE albums.AlbumId IS NULL

SELECT artists.Name, albums.Title
FROM artists
LEFT JOIN albums
ON albums.ArtistId = artists.ArtistId

SELECT art.Name, alb.Title
FROM artists AS art 
LEFT JOIN albums AS alb 	
ON alb.ArtistId = art.ArtistId

SELECT Name, Title
FROM artists AS art 
LEFT JOIN albums AS alb 	
ON alb.ArtistId = art.ArtistId
WHERE AlbumId IS NOT NULL

SELECT Name, Title
FROM artists AS art 
LEFT JOIN albums AS alb 	
ON alb.ArtistId = art.ArtistId
WHERE AlbumId IS NULL

SELECT Name, Title
FROM artists AS art 
INNER JOIN albums AS alb 	
ON alb.ArtistId = art.ArtistId

SELECT Name, Title
FROM albums AS alb
INNER JOIN artists AS art	
ON alb.ArtistId = art.ArtistId

SELECT *
FROM tracks
INNER JOIN albums 
ON albums.AlbumId = tracks.AlbumId
INNER JOIN artists
ON artists.ArtistId = albums.ArtistId

SELECT tracks.name AS tema, albums.Title, artists.Name
FROM tracks
INNER JOIN albums 
ON albums.AlbumId = tracks.AlbumId
INNER JOIN artists
ON artists.ArtistId = albums.ArtistId
ORDER BY tracks.Name 

SELECT m.FirstName || ' ' || m.LastName AS manager,
		e.FirstName || ' ' || e.LastName AS employee
FROM employees e
INNER JOIN employees m 
ON m.EmployeeId = e.ReportsTo
ORDER BY manager

SELECT * 
FROM employees

SELECT FirstName, LastName, 'empleado'
FROM employees
UNION
SELECT FirstName, LastName, 'ciente'
FROM customers

