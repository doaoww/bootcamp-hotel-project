create table customers(
                          id bigint primary key generated always as identity,
                          first_name text not null,
                          last_name text not null,
                          date_of_birth date check(date_of_birth<now()) not null,
                          document_id text unique not null,
                          phone_number text,
                          email text ,
                          created_at timestamp
)
insert into customers values(1,'Dilyara',
                             'Vakhitova',
                             '06-11-2007',
                             '070611600975',
                             '8 700 982 5106',
                             'dilaravahitova215@gmail.com')

create table room_categories
(
    id       bigint primary key generated always as identity,
    category text check (category in ('Standard', 'Comfort', 'Deluxe', 'Suite')) not null,
    capacity int check (capacity > 0)                                            not null,
    price    int check (price > 0)                                               not null
);

create table rooms (
                       id bigint primary key generated always as identity,
                        room_number text not null,
                       category int references room_categories(id),
                       floor int check(floor >= 0) not null,
                       status text check(status in ('ACTIVE','MAINTENANCE','INACTIVE')) not null
)


create table services(
                         id bigint primary key generated always as identity not null,
                         name text not null,
                         price numeric not null check(price>=0),
                         status text not null check(status in ('AVAILABLE','NOT AVAILABLE'))
)

create table booked_rooms(
                             id bigint primary key generated always as identity not null,
                             booking_id bigint references bookings(id),
                             room_id bigint unique references rooms(id),
                             num_people int
)

create table bookings(
                         id bigint primary key generated always as identity not null,
                         regestarator_customer_id bigint references customers(id),
                         status text check(status in ('CREATED','CONFIRMED','CANCELLED','CHECKED_IN','CHECKED_OUT')),
                         created_at timestamp,
                         check_in timestamp,
                         check_out timestamp check(check_out>check_in)
)

create table booking_guests(
                               id bigint primary key generated always as identity not null,
                               booking_id bigint references bookings(id) not null,
                               customer1_id bigint references customers(id) not null,
                               customer2_id bigint references customers(id),
                               customer3_id bigint references customers(id),
                               customer4_id bigint references customers(id),
                               customer5_id bigint references customers(id)
)

create table transactions(
                             id bigint primary key generated always as identity not null,
                             booking_id bigint references bookings(id) not null,
                             payment_type text check(payment_type in ('CASH','CARD','TRANSFER')),
                             status text check(status in ('PENDING','SUCCESS','FAILED')),
                             sum_room numeric ,
                             sum_offers numeric ,
                             total_sum numeric ,
                             refund_sum numeric ,
                             paid_at timestamp
)


