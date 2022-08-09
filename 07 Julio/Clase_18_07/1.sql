SELECT AlbumId AS numero, Title AS titulo
FROM albums 
order by Title desc 

SELECT Title 
FROM albums
ORDER BY 1 DESC /*Ordenamiento descendiente, por defecto ASC ascendente*/

SELECT ArtistId, COUNT(AlbumId) as albums
FROM albums
GROUP BY 1
ORDER BY 2 DESC
LIMIT 5

SELECT *
FROM albums
LIMIT 1

SELECT name, Milliseconds, Bytes, AlbumId
FROM tracks
WHERE AlbumId IN (2,1,3) /*Para filtrar*/
WHERE name LIKE ('%The%') 
WHERE AlbumId BETWEEN 2 AND 5

SELECT name, Milliseconds, Bytes, AlbumId
FROM tracks
WHERE AlbumId >= 1 AND AlbumId <=2 
ORDER BY 4 DESC

SELECT name, Milliseconds, Bytes, AlbumId
FROM tracks
WHERE AlbumId NOT IN (1,2,3) /*BETWEEN reemplaza esto*/
ORDER BY 4 DESC
