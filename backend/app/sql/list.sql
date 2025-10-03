create table Lists(
    list_id serial primary key,
    title text not null,
    board_id integer references Boards(board_id) on delete cascade,
    position integer not null
);