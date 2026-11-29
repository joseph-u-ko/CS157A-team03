import jakarta.servlet.ServletException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.ResultSet;

import pokemonInfo.*;

/**
 * Servlet implementation class AddFriendServlet
 */
@WebServlet("/tradeAction")
public class TradeActionServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	private static final String DB_URL = "jdbc:mysql://localhost:3306/poketrader?autoReconnect=true&useSSL=false";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = DBPassword.YOUR_PASSWORD;
    
    @Override
	protected void doPost(
			HttpServletRequest request,
			HttpServletResponse response)
			throws ServletException, IOException {
    	
    	// Gets the current session and current user's name
    	HttpSession session = request.getSession(false);
    	String loginPage = "login-and-signup.jsp";
    	String friendsPage = "friends.jsp";
    	String tradesPage = "trades.jsp";
    	String user = (String) session.getAttribute("currentUser");
    	String friend = request.getParameter("userB");
    	String action = request.getParameter("action"); // TODO what action to perform
    	
    	if (session == null ||
    		session.getAttribute("currentUser") == null) {
    		// User is not authenticated
    		System.out.println("Session Error: you have been logged out.");
    		response.sendRedirect(loginPage);
    		return;
    	}
    	
    	// TODO
    	// Add SQL queries as needed and add PreparedStatements to the try parameters accordingly
    	String SQL_getUserTrade = """
    			SELECT username, otherUser, tradeStatus, cardIDOffered
    			FROM users
    			WHERE username = ?
    			""";
    	String SQL_updateToConfirmed = """
    			UPDATE users
    			SET tradeStatus = "Confirmed"
    			WHERE username = ?
    			""";
    	String SQL_updateToAccepted = """
    			UPDATE users
    			SET tradeStatus = "Accepted"
    			WHERE username = ?
    			""";
    	String SQL_updateToNull = """
    			UPDATE users
    			SET tradeStatus = NULL
    			WHERE username = ?
    			""";
    	String SQL_cardExists = """
    			SELECT cardID, quantity
    			FROM owns
    			WHERE cardID = ? AND username = ?
    			""";
    	String SQL_addToQuantity = """
    			UPDATE owns
    			SET quantity = quantity + 1
    			WHERE username = ? AND cardID = ?
    			""";
    	String SQL_insertOwns = """
    			INSERT INTO owns (username, cardID, quantity)
    			VALUES (?, ?, ?)
    			""";
    	String SQL_subtractFromQuantity = """
    			UPDATE owns
    			SET quantity = quantity - 1
    			WHERE username = ? AND cardID = ?
    			""";
    	String SQL_deleteCardEntry = """
    			DELETE FROM owns
    			WHERE cardID = ? AND username = ?
    			""";
    	String SQL_tradeCompleted = """
    			UPDATE users
    			SET otherUser = NULL, status = NULL, cardIDOffered = NULL
    			WHERE username = ?
    			""";
    	try (Connection connection = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {
    			switch (action) {
    				case "accept":
    					PreparedStatement statement_getUserTrade = connection.prepareStatement(SQL_getUserTrade);
    					PreparedStatement statement_updateToConfirmed = connection.prepareStatement(SQL_updateToConfirmed);
    					
    					statement_getUserTrade.setString(1, friend);
    					ResultSet result = statement_getUserTrade.executeQuery();
    					if(result.next()) {
    						String tradeStatusCheck = result.getString("tradeStatus");
    						
    						if((tradeStatusCheck!=null) && (tradeStatusCheck.equals("Confirmed"))) { // Check whether otherUser has already responded with "Confirmed"
    							// Set tradeStatus to "Accepted" for otherUser
    							PreparedStatement statement_updateToAccepted = connection.prepareStatement(SQL_updateToAccepted);
    							statement_updateToAccepted.setString(1, friend);
    							statement_updateToAccepted.executeUpdate();
    							
    							// Set tradeStatus to null (NULL) for current user ONLY
    							PreparedStatement statement_updateToNull = connection.prepareStatement(SQL_updateToNull);
    							statement_updateToNull.setString(1, user);
    							statement_updateToNull.executeUpdate();
    							
    							// On receiving a card, make sure to check whether
        						// it is a new card (INSERT) or owned card (UPDATE)
    							
    							// user is receiving a card from friend
    							//statement_getUserTrade.setString(1, friend);
    	    					//ResultSet result2 = statement_getUserTrade.executeQuery();
    	    					//if (result2.next()) {
    	    						int card = result.getInt("cardIDOffered"); // has the card ID
    	    						PreparedStatement statement_cardExists = connection.prepareStatement(SQL_cardExists);
    	    						statement_cardExists.setInt(1, card);
    	    						statement_cardExists.setString(2, user);
    	        					ResultSet result3 = statement_cardExists.executeQuery();
    	        					if (result3.next()) { // not a new card - we update
    	        						// add 1 to the quantity for the user RECIEVING the card
        	    						PreparedStatement statement_addToQuantity = connection.prepareStatement(SQL_addToQuantity);
        	    						statement_addToQuantity.setString(1, user);
        	    						statement_addToQuantity.setInt(2, card);
        	    						statement_addToQuantity.executeUpdate();
    	        					}
    	        					else { // a new card - we insert
    	        						PreparedStatement statement_insertOwns = connection.prepareStatement(SQL_insertOwns);
    	        						statement_insertOwns.setString(1, user);
    	        						statement_insertOwns.setInt(2, card);
    	        						statement_insertOwns.setInt(3, 1); // setting the quantity to 1
    	        					}
    	        					// Changing sender's values
    	        					
    	        					// Check sending user's quantity amount [if it is 1, then delete, if it is >1 then subtract]
    	        					statement_cardExists.setInt(1, card);
    	        					statement_cardExists.setString(2, friend);
    	        					ResultSet result4 = statement_cardExists.executeQuery();
    	        					if (result4.next()) {
	    	        					int quantity = result4.getInt("quantity");
	    	        					
	    	        					if (quantity > 1) { // we subtract
	    	        						// If quantity is 2 or more, when we subtract it will not be  0 anyways, so we go ahead the with the subtract update
	        	    						PreparedStatement statement_subtractFromQuantity = connection.prepareStatement(SQL_subtractFromQuantity);
	        	    						statement_subtractFromQuantity.setString(1, friend);
	        	    						statement_subtractFromQuantity.setInt(2, card);
	        	    						statement_subtractFromQuantity.executeUpdate();
	    	        					}
	    	        					else if (quantity == 1) { // we delete
	    	        						// If quantity is 1, then if we subtract it will become 0, so we will delete anyways (so we just delete at 1)
	        	    						PreparedStatement statement_deleteCardEntry = connection.prepareStatement(SQL_deleteCardEntry);
	        	    						statement_deleteCardEntry.setInt(1, card);
	        	    						statement_deleteCardEntry.setString(2, friend);
	        	    						statement_deleteCardEntry.executeUpdate();
	    	        					}
    	        					}
    	        					
    	        					// We have done all the changes required, now we will reset status to NULL for currentUser
    	        					// Reset status to null (NULL) for current user ONLY
    	    						// Reset cardIDOffered to null (NULL) for current user ONLY
    	    						// Reset otherUser to null (NULL) for current user ONLY
    	    						PreparedStatement statement_tradeCompleted = connection.prepareStatement(SQL_tradeCompleted);
    	    						statement_tradeCompleted.setString(1, user);
    	    						statement_tradeCompleted.executeUpdate();
    	    					//}
    						}
    						// If not, (otherUser has not responded with "Confirmed)
    						// Set tradeStatus to "Confirmed" for current user
    						statement_updateToConfirmed.setString(1, user);
    						statement_updateToConfirmed.executeUpdate();
    						request.getRequestDispatcher(friendsPage).forward(request, response);
        					return;
    					}
    					break;
    				case "decline":
    					// TODO
    					// Set tradeStatus to "Declined" for otherUser
    					// Set tradeStatus to null (NULL) for current user ONLY
    					// Reset status to null (NULL) for current user ONLY
    					// Reset cardIDOffered to null (NULL) for current user ONLY
    					// Reset otherUser to null (NULL) for current user ONLY
    					break;
    				default:
    					// TODO
    					// Error, just in case
    					// Can just redirect with an error message
    					// The error attribute is "tradeRequestError"
    			}
    			
				// Success
				System.out.println("Trade Request action success");
				request.getRequestDispatcher(friendsPage).forward(request, response);
				return;
    	}
    	catch (SQLException e) {
    		e.printStackTrace();
    	}
    	
    }

}
