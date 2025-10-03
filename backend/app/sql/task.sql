create tablr Tasks(
    task_id serial primary key,
    title text not null,
    description text,
    status enum('todo', 'in_progress', 'done') not null default 'todo',
    priority enum('low', 'medium', 'high') not null default 'medium',
    deadline timestamp,
    list_id integer references Lists(list_id) on delete cascade,
    assigned_id integer references Users(user_id) on delete set null,
    created_at timestamp default current_timestamp
);