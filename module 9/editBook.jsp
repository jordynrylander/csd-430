<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.Map,java.sql.SQLException" %>
<jsp:useBean id="books" class="library.BookBean" scope="request" />

<%!
    // Safely displays database text in HTML and input values.
    private String escapeHtml(Object value) {
        if (value == null) {
            return "";
        }

        return value.toString()
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    // Validate the selected ID and retrieve its current record.
    Map<String, Object> book = null;
    String error = "";

    try {
        int bookId = Integer.parseInt(request.getParameter("bookId"));

        if (bookId <= 0) {
            error = "Choose a valid book ID.";
        } else {
            book = books.getBookById(bookId);

            if (book == null) {
                error = "That book could not be found.";
            }
        }
    } catch (NumberFormatException ex) {
        error = "Choose a valid book ID.";
    } catch (SQLException ex) {
        error = "The book could not be loaded. Please try again.";
        application.log("Error loading book for editing", ex);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Novel Diary | Edit Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="container">
        <h1>My Novel Diary</h1>
        <h2>Edit Your Writing Project</h2>

        <p>Update the book's details and writing progress.
           Its unique book ID stays the same.</p>

        <% if (!error.isEmpty()) { %>
            <p role="alert"><%= escapeHtml(error) %></p>
        <% } else if (book != null) { %>

            <form action="updateBook.jsp" method="post">
                <%-- The ID identifies the record; it is not an editable field. --%>
                <p>
                    <strong>Book ID:</strong>
                    <%= escapeHtml(book.get("book_id")) %>
                </p>

                <input type="hidden" name="bookId"
                       value="<%= escapeHtml(book.get("book_id")) %>">

                <p>
                    <label for="title">Book title:</label><br>
                    <input type="text" id="title" name="title"
                           maxlength="120" required
                           value="<%= escapeHtml(book.get("title")) %>">
                </p>

                <p>
                    <label for="author_name">Author name:</label><br>
                    <input type="text" id="author_name" name="author_name"
                           maxlength="100" required
                           value="<%= escapeHtml(book.get("author_name")) %>">
                </p>

                <p>
                    <label for="genre">Genre:</label><br>
                    <input type="text" id="genre" name="genre"
                           maxlength="60" required
                           value="<%= escapeHtml(book.get("genre")) %>">
                </p>

                <p>
                    <label for="writing_status">Writing status:</label><br>
                    <input type="text" id="writing_status"
                           name="writing_status" list="statuses"
                           maxlength="30" required
                           pattern="Planning|Drafting|Revising|Complete"
                           title="Use Planning, Drafting, Revising, or Complete."
                           value="<%= escapeHtml(book.get("writing_status")) %>">

                    <datalist id="statuses">
                        <option value="Planning">
                        <option value="Drafting">
                        <option value="Revising">
                        <option value="Complete">
                    </datalist>
                </p>

                <p>
                    <label for="current_word_count">
                        Current word count:
                    </label><br>
                    <input type="number" id="current_word_count"
                           name="current_word_count"
                           min="0" max="2147483647" step="1" required
                           value="<%= escapeHtml(book.get("current_word_count")) %>">
                </p>

                <p>
                    <label for="target_word_count">
                        Target word count:
                    </label><br>
                    <input type="number" id="target_word_count"
                           name="target_word_count"
                           min="0" max="2147483647" step="1" required
                           value="<%= escapeHtml(book.get("target_word_count")) %>">
                </p>

                <button type="submit">Save Changes</button>
            </form>

        <% } %>

        <p><a href="selectUpdateBook.jsp">Choose Another Book</a></p>
        <p><a href="index.jsp">Back to Home</a></p>
    </main>
</body>
</html>