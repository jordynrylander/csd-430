<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map,java.sql.SQLException" %>

<jsp:useBean id="books" class="library.BookBean" scope="request" />

<%!
    // Escape HTML special characters to prevent XSS attacks.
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
    //  Jordyn Rylander
    // CSD 430
    // Module 7: MySQL Database Setup
    // This is the deleteBook.jsp page for the My Novel Diary project.

    request.setCharacterEncoding("UTF-8");

    String error = "";
    List<Map<String, Object>> allBooks = null;

    // Only delete a record when the form is submitted.
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            int bookId = Integer.parseInt(
                    request.getParameter("bookId"));

            // Delete the selected book using the JavaBean.
            if (books.deleteBook(bookId)) {
                response.sendRedirect("deleteBook.jsp?deleted=1");
                return;
            } else {
                error = "The selected book could not be found.";
            }

        } catch (IllegalArgumentException ex) {
            error = "Please select a valid book.";
        } catch (SQLException ex) {
            error = "The book could not be deleted.";
            application.log("Error deleting book", ex);
        }
    }

    // Load all books to display in the table and dropdown.
    try {
        allBooks = books.getAllBooks();
    } catch (SQLException ex) {
        error = "The book list could not be loaded.";
        application.log("Error loading books", ex);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Novel Diary | Remove a Writing Project</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<main class="container">

    <h1>My Novel Diary ♡</h1>
    <h2>Remove a Writing Project</h2>

    <p>
        Sometimes a story just isn't meant to be.
        Browse your bookshelf and select the writing project
        you would like to permanently remove from your diary.
    </p>

    <h3>About Your Writing Projects</h3>

    <p>
        Each record represents one of your writing projects.
        Every book has its own unique ID, title, author, and genre.
        Your writing status shows where you are in the writing
        process, while your current and target word counts help
        you keep track of your writing goals.
    </p>

    <% if ("1".equals(request.getParameter("deleted"))) { %>
        <p role="status">Your story has been removed!</p>
    <% } %>

    <% if (!error.isEmpty()) { %>
        <p role="alert"><%= escapeHtml(error) %></p>
    <% } %>

    <%-- Display all writing projects and keep the table
         headings visible even when the bookshelf is empty. --%>

    <div class="table-wrapper">
        <table>
            <caption>Your Bookshelf</caption>

            <thead>
                <tr>
                    <th>Book ID</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Genre</th>
                    <th>Writing Status</th>
                    <th>Current Word Count</th>
                    <th>Target Word Count</th>
                </tr>
            </thead>

            <tbody>
                <% if (allBooks != null) { %>
                    <% for (Map<String, Object> book : allBooks) { %>
                        <tr>
                            <td><%= escapeHtml(book.get("book_id")) %></td>
                            <td><%= escapeHtml(book.get("title")) %></td>
                            <td><%= escapeHtml(book.get("author_name")) %></td>
                            <td><%= escapeHtml(book.get("genre")) %></td>
                            <td><%= escapeHtml(book.get("writing_status")) %></td>
                            <td><%= escapeHtml(book.get("current_word_count")) %></td>
                            <td><%= escapeHtml(book.get("target_word_count")) %></td>
                        </tr>
                    <% } %>
                <% } %>
            </tbody>
        </table>
    </div>

    <%-- Let the user select a book by its ID and title. --%>

    <% if (allBooks != null && !allBooks.isEmpty()) { %>

        <form action="deleteBook.jsp" method="post"
              onsubmit="return confirm('Are you sure you want to permanently remove this story from your diary?');">

            <label for="bookId">Which story are we letting go of?</label>

            <select name="bookId" id="bookId" required>
                <option value="">Choose a title</option>

                <% for (Map<String, Object> book : allBooks) { %>
                    <option value="<%= book.get("book_id") %>">
                        <%= escapeHtml(book.get("book_id")) %> -
                        <%= escapeHtml(book.get("title")) %>
                    </option>
                <% } %>

            </select>

            <button type="submit">Remove from Diary</button>

        </form>

    <% } else if (allBooks != null) { %>

        <p>Your bookshelf is empty! ♡</p>

    <% } %>

    <p><a href="index.jsp">Return to My Diary</a></p>

</main>

</body>
</html>