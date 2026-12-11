--1
SELECT 
	Nome,
	ano
FROM Filmes

--2
SELECT
	*
FROM Filmes
ORDER BY Ano ASC

--3
SELECT
	*
FROM Filmes
WHERE Nome = 'De volta para o futuro'

--4
SELECT
	*
FROM Filmes
WHERE Ano = 1997

--5
SELECT
	*
FROM Filmes
WHERE Ano > 2000

--6
SELECT
	*
FROM Filmes
WHERE Duracao > 100 AND Duracao < 150
ORDER BY Duracao ASC

--7
SELECT
	Ano,
	COUNT(*) Quantidade
FROM Filmes
GROUP BY Ano
ORDER BY Quantidade desc

--8
SELECT
	*
FROM Atores
WHERE Genero = 'M'

--9
SELECT
	*
FROM Atores
WHERE Genero = 'F'
ORDER BY PrimeiroNome ASC

--10
SELECT
	Filmes.Nome,
	Generos.Genero
FROM Filmes
INNER JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON FilmesGenero.IdGenero = Generos.Id
ORDER BY Generos.Id, Filmes.Duracao

--11
SELECT
    Filmes.Nome,
    Generos.Genero
FROM Filmes
INNER JOIN FilmesGenero ON Filmes.Id = FilmesGenero.IdFilme
INNER JOIN Generos ON FilmesGenero.IdGenero = Generos.Id
WHERE Generos.Genero = 'Mistério'
ORDER BY Generos.Id

--12
SELECT
    Filmes.Nome,
	Atores.PrimeiroNome,
	Atores.UltimoNome,
	ElencoFilme.Papel
FROM Filmes
INNER JOIN ElencoFilme on Filmes.Id = ElencoFilme.IdFilme
INNER JOIN Atores on ElencoFilme.IdAtor = atores.Id
ORDER BY Filmes.Ano