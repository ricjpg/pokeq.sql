create login PokeQueueApp with PASSWORD = 'Password123@';

create user PokeQueueApUser for login PokeQueueApp;

grant select on SCHEMA :: pokeqdb to PokeQueueApUser;
grant insert on SCHEMA :: pokeqdb to PokeQueueApUser;
grant update on SCHEMA :: pokeqdb to PokeQueueApUser;
grant delete on SCHEMA :: pokeqdb to PokeQueueApUser;
grant execute on SCHEMA :: pokeqdb to PokeQueueApUser;

select * from pokeqdb.messages
select * from pokeqdb.requests
select * from pokeqdb.status