<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,java.util.Map,java.sql.SQLException" %>
<jsp:useBean id="books" class="library.BookBean" scope="request" />

<%!
    // Escapes HTML special characters to prevent XSS attacks.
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
    request.setCharacterEncoding("UTF-8");

    String error = "";
    List<Map<String, Object>> allBooks = null;

    // Only a submitted form can add a record.
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            int currentCount = Integer.parseInt(
                    request.getParameter("current_word_count"));
            int targetCount = Integer.parseInt(
                    request.getParameter("target_word_count"));

            books.addBook(
                    request.getParameter("title"),
                    request.getParameter("author_name"),
                    request.getParameter("genre"),
                    request.getParameter("writing_status"),
                    currentCount,
                    targetCount
            );

            // Redirect to the same page with a success message to prevent form resubmission.
            response.sendRedirect("saveBook.jsp?saved=1");
            return;

        } catch (NumberFormatException ex) {
            error = "Enter valid whole numbers for both word counts.";
        } catch (IllegalArgumentException ex) {
            error = ex.getMessage();
        } catch (SQLException ex) {
            error = "The book could not be saved. Please try again.";
            application.log("Error saving book", ex);
        }
    }

    // Retrieve all books to display in the table, even if the form submission failed.
    try {
        allBooks = books.getAllBooks();
    } catch (SQLException ex) {
        error = error + " The book list could not be loaded.";
        application.log("Error loading books", ex);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Novel Diary | All Books</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <h1>My Novel Diary</h1>
    <h2>All Writing Projects</h2>

    <p>This diary tracks each book's author, genre, writing status,
       current word count, and target word count.
       Each book has a unique ID assigned by the database.</p>

    <% if ("1".equals(request.getParameter("saved"))) { %>
        <p role="status">Your book was saved successfully!</p>
    <% } %>

    <% if (!error.isEmpty()) { %>
        <p role="alert"><%= escapeHtml(error) %></p>
    <% } %>

    <% if (allBooks != null && !allBooks.isEmpty()) { %>
        <table border="1">
            <caption>All books currently stored in My Novel Diary</caption>
            <thead>
                <tr>
                    <th scope="col">Book ID</th>
                    <th scope="col">Title</th>
                    <th scope="col">Author</th>
                    <th scope="col">Genre</th>
                    <th scope="col">Writing Status</th>
                    <th scope="col">Current Word Count</th>
                    <th scope="col">Target Word Count</th>
                </tr>
            </thead>
            <tbody>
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
            </tbody>
        </table>
    <% } else if (allBooks != null) { %>
        <p>No books have been added yet.</p>
    <% } %>

    <p><a href="addBook.jsp">Create Another Book</a></p>
    <p><a href="selectBook.jsp">Find a Book by ID</a></p>
    <p><a href="index.jsp">Back to Home</a></p>
</body>
</html>