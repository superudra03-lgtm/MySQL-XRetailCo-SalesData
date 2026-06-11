# X RETAIL DATA INSERTS

INSERT INTO vendor VALUES ('PG','Pacifica Gear');
INSERT INTO vendor VALUES ('MK','Mountain King');


INSERT INTO category VALUES ('CP','Camping');
INSERT INTO category VALUES ('FW','Footwear');

INSERT INTO product VALUES ('P01','Zzz Bag',100,'PG','CP');
INSERT INTO product VALUES ('P02','Easy Boot',70,'MK','FW');
INSERT INTO product VALUES ('P03','Cosy Sock',15,'MK','FW');
INSERT INTO product VALUES ('P04','Dura Boot',90,'PG','FW');
INSERT INTO product VALUES ('P05','Tiny Tent',150,'MK','CP');
INSERT INTO product VALUES ('P06','Biggy Tent',250,'MK','CP');

INSERT INTO region VALUES ('C','Chicago');
INSERT INTO region VALUES ('T','Tristate');

INSERT INTO store VALUES ('S1','60600','C');
INSERT INTO store VALUES ('S2','60605','C');
INSERT INTO store VALUES ('S3','35400','T');

INSERT INTO customer VALUES ('C12333','Tina','60137');
INSERT INTO customer VALUES ('C23444','Tont','60611');
INSERT INTO customer VALUES ('C34555','Pam','35401');

INSERT INTO salestransaction VALUES ('T111','C12333','S1','20130101');
INSERT INTO salestransaction VALUES ('T222','C23444','S2','20130101');
INSERT INTO salestransaction VALUES ('T333','C12333','S3','20130102');
INSERT INTO salestransaction VALUES ('T444','C34555','S3','20130102');
INSERT INTO salestransaction VALUES ('T555','C23444','S3','20130102');

INSERT INTO soldvia VALUES ('P01','T111',1);
INSERT INTO soldvia VALUES ('P02','T222',1);
INSERT INTO soldvia VALUES ('P03','T333',5);
INSERT INTO soldvia VALUES ('P01','T333',1);
INSERT INTO soldvia VALUES ('P04','T444',1);
INSERT INTO soldvia VALUES ('P02','T444',2);
INSERT INTO soldvia VALUES ('P04','T555',4);
INSERT INTO soldvia VALUES ('P05','T555',2);
INSERT INTO soldvia VALUES ('P06','T555',1);










