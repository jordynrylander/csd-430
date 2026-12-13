<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.sql.SQLException" %>
<jsp:useBean id="books" class="library.BookBean" scope="request" />

<%
    // Retrieve database keys for the update selection dropdown.
    List<String[]> bookList = null;
    String error = "";

    try {
        bookList = books.getBooks();
    } catch (SQLException ex) {
        error = "The book list could not load. Please try again.";
        application.log("Error loading books for update", ex);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Novel Diary | Pick a Book to Edit</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="container">
        <h1>My Novel Diary</h1>
        <h2>Pick a Book to Edit</h2>

        <p>Pick a book to load its current details.
           You can update the writing information while keeping
           the same book ID.</p>

        <% if (!error.isEmpty()) { %>
            <p role="alert"><%= error %></p>
        <% } else if (bookList != null && !bookList.isEmpty()) { %>

            <form action="editBook.jsp" method="get">
                <label for="bookId">Book ID:</label>

                <select id="bookId" name="bookId" required>
                    <option value="">Pick a book ID</option>

                    <% for (String[] book : bookList) { %>
                        <option value="<%= book[0] %>">
                            <%= book[0] %> — <%= book[1].replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;") %>
                        </option>
                    <% } %>
                </select>

                <button type="submit">Edit Selected Book</button>
            </form>

        <% } else { %>
            <p>No books are available to edit.</p>
        <% } %>

        <p><a href="index.jsp">Back to Home</a></p>
    </main>
</body>
</html>