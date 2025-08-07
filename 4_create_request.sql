ALTER PROCEDURE pokeqdb.create_poke_request(
    @type NVARCHAR(255),
    @sample_size int
)
AS 

SET NOCOUNT ON;

insert into pokeqdb.requests(
    [type]
    , [url]
    , id_status
    , [sample_size]
) values(
    @type
    , ''
    , ( select id from pokeqdb.status where description = 'sent' )
    , @sample_size
)

select max(id) as id from pokeqdb.requests;