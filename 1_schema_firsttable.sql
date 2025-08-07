create schema pokeqdb;

create table pokeqdb.MESSAGES(
    id int IDENTITY(1,1) PRIMARY KEY,
    [message] VARCHAR(255) NOT NULL
);

INSERT INTO pokeqdb.MESSAGES ([message]) VALUES ('SISTEMAS EXPERTOS');