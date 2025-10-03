create table Comments(
    comment_id serial primary key,
    task_id integer references Tasks(task_id) on delete cascade,
    author_id integer references Users(user_id) on delete set null,
    content text not null,
    created_at timestamp default current_timestamp
);