BEGIN;
INSERT INTO terminal VALUES ('A',20),('B',15),('C',15);
INSERT INTO airline VALUES
 ('UA','United','A'),('NW','Northwest','A'),('AA','American','A'),
 ('DL','Delta','B'),('JB','JetBlue','B'),('SWA','Southwest','C');
INSERT INTO departures VALUES
 ('2014-12-11','UA',34),('2014-12-11','NW',17),('2014-12-11','AA',11),
 ('2014-12-11','DL',20),('2014-12-11','JB',6),('2014-12-12','UA',29),
 ('2014-12-12','DL',20),('2014-12-12','SWA',17);
COMMIT;
