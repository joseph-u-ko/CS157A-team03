-- Login/Logout/Signup
USE poketrader;

SELECT username, passwordHashed, loggedIn, tickets, nextTicketTime
FROM users