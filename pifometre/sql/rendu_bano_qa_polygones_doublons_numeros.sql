WITH
duplicates
AS
(SELECT numero,
        fantoir
FROM    bano_adresses
WHERE   code_insee = '__code_insee__' AND
        source = 'OSM' AND
        addr IS NULL
GROUP BY 1,2
HAVING COUNT(*) > 1)
SELECT fantoir,
       numero,
       ST_AsGeoJSON(ST_Buffer(ST_Convexhull(ST_Collect(geometrie)),0.0001))
FROM   bano_adresses
JOIN   duplicates
USING  (numero,fantoir)
WHERE  code_insee = '__code_insee__' AND
       source = 'OSM'
GROUP BY 1,2;
