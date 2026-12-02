insert into room_categories(category, capacity, price) values
                                                           ('Standard',2,15000),
                                                           ('Comfort',4,25000),
                                                           ('Deluxe',6,35000),
                                                           ('Suite',8,45000);
insert into customers values(1,'Dilyara',
                             'Vakhitova',
                             '06-11-2007',
                             '070611600975',
                             '8 700 982 5106',
                             'dilaravahitova215@gmail.com');

insert into services(name, price,status) values
                                             ('Breakfast',5000,'AVAILABLE'),
                                             ('Airport Transfer.',6000,'AVAILABLE'),
                                             ('Sauna',10000,'AVAILABLE'),
                                             ('Laundry',3000,'NOT AVAILABLE'),
                                             ('Extra Bed',5000,'NOT AVAILABLE'),
                                             ('Gym',5000,'AVAILABLE'),
                                             ('Dinner',5500,'AVAILABLE');

insert into rooms(room_number, category,floor,status) values
                                                          ('A100',1,1,'ACTIVE'),
                                                          ('A101',2,1,'ACTIVE'),
                                                          ('A102',3,1,'ACTIVE'),
                                                          ('A103',4,1,'ACTIVE'),
                                                          ('B100',1,2,'ACTIVE'),
                                                          ('B101',2,2,'ACTIVE'),
                                                          ('B102',3,2,'ACTIVE'),
                                                          ('B103',4,2,'INACTIVE'),
                                                          ('C100',1,3,'ACTIVE'),
                                                          ('C101',2,3,'ACTIVE'),
                                                          ('C102',3,3,'ACTIVE'),
                                                          ('C103',4,3,'INACTIVE');

