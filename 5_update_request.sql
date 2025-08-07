CREATE PROCEDURE pokeqdb.update_poke_request(
    @id int
    , @status  NVARCHAR(255)
    , @url NVARCHAR(1000)
)
AS

SET NOCOUNT ON;

UPDATE pokeqdb.requests
set id_status = ( select id from pokeqdb.status where description = @status )
    , url = @url
    , updated = GETDATE()
WHERE id = @id;

ALTER TABLE pokeqdb.requests
ADD sample_size INT;

select 1 as completed;


select * from pokeqdb.requests

delete from pokeqdb.requests where id_status = 2

select id as id from pokeqdb.requests where id = 46