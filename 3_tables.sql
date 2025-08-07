create table pokeqdb.[status](
    id int IDENTITY(1,1) PRIMARY KEY,
    [description] VARCHAR(255) NOT NULL
)

INSERT INTO pokeqdb.[status] ([description]) 
VALUES ('sent'),('inprogress'),('completed'),('failed');



create table pokeqdb.[requests](
    id int IDENTITY(1,1) PRIMARY KEY,
    [type] NVARCHAR(255) NOT NULL,
    id_status int NOT NULL,
    [url] NVARCHAR(1000) NOT NULL, 
    created DATETIME DEFAULT GETDATE(),
    updated DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (id_status) REFERENCES pokeqdb.[status](id)
)