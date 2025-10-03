create table Boards(
    board_id serial primary key,
    title varchar(100) not null,
    description text,
    owner_id int references users(user_id) not null,
    created_at timestamp default current_timestamp
);