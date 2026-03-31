INSERT INTO districts(county_id, name)
SELECT id, 'District #10' FROM counties WHERE name='Montserrado';

INSERT INTO clans(district_id, name)
SELECT d.id, c.name FROM districts d
CROSS JOIN (VALUES ('Central Urban Cluster'),('Waterside Cluster'),('Paynesville Belt')) as c(name)
WHERE d.name='District #10';

INSERT INTO communities(county_id,district_id,clan_id,name,population_estimate,publication_status,women_rep_rate,youth_rep_rate,pwd_rep_rate)
SELECT co.id, d.id, cl.id, x.name, x.pop, 'verified', x.w, x.y, x.p
FROM counties co
JOIN districts d ON d.county_id=co.id AND d.name='District #10'
JOIN clans cl ON cl.district_id=d.id
JOIN (VALUES
('Old Road Junction',7400,38,31,7),
('SKD Boulevard',6500,41,33,8),
('Duport Road East',5900,35,29,6),
('Omega Corridor',8200,42,36,9),
('Vai Town Annex',4800,39,27,6)
) AS x(name,pop,w,y,p) ON TRUE
LIMIT 5;
