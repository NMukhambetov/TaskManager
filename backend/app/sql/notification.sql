create table Notifications(
    notification_id serial primary key,
    user_id integer references Users(user_id) on delete cascade,
    message text not null,
    is_read boolean default false,
    created_at timestamp default current_timestamp
);