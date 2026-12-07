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
    request.setCharacterEncoding("UTF-8");

    String error = "";
    Map<String, Object> book = null;
    int bookId = 0;

    try {
        bookId = Integer.parseInt(request.getParameter("bookId"));

        if (bookId <= 0) {
            throw new IllegalArgumentException("Choose a valid book ID.");
        }

        // If the form was submitted, attempt to update the book record.
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            int currentCount = Integer.parseInt(
                    request.getParameter("current_word_count"));
            int targetCount = Integer.parseInt(
                    request.getParameter("target_word_count"));

            boolean updated = books.updateBook(
                    bookId,
                    request.getParameter("title"),
                    request.getParameter("author_name"),
                    request.getParameter("genre"),
                    request.getParameter("writing_status"),
                    currentCount,
                    targetCount
            );

            if (updated) {
                // Redirect to the results page with a success indicator.
                response.sendRedirect(
                        "updateBook.jsp?bookId=" + bookId + "&updated=1");
                return;
            } else {
                error = "That book no longer exists.";
            }
        }

        // Retrieve the current book record for display in the form.
        book = books.getBookById(bookId);

        if (book == null && error.isEmpty()) {
            error = "That book could not be found.";
        }

    } catch (NumberFormatException ex) {
        error = "The book ID and word counts must be valid whole numbers.";
    } catch (IllegalArgumentException ex) {
        error = ex.getMessage();
    } catch (SQLException ex) {
        error = "The request could not be completed. Please try again.";
        application.log("Error updating or retrieving book", ex);
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Novel Diary | Updated Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="container">
        <h1>My Novel Diary</h1>
        <h2>Book Updated Results</h2>

        <p>Each record represents one writing project.
           The table shows its saved details, including its unchanged
           unique book ID.</p>

        <% if (!error.isEmpty()) { %>
            <p role="alert"><%= escapeHtml(error) %></p>
        <% } else if (book != null) { %>

            <% if ("1".equals(request.getParameter("updated"))) { %>
                <p role="status">Your book was updated successfully!</p>
            <% } %>

            <div class="table-wrapper">
                <table>
                    <caption>Saved writing project details</caption>
                    <thead>
                        <tr>
                            <th scope="col">Book ID (Integer)</th>
                            <th scope="col">Title (Text)</th>
                            <th scope="col">Author (Text)</th>
                            <th scope="col">Genre (Text)</th>
                            <th scope="col">Writing Status (Text)</th>
                            <th scope="col">Current Word Count (Integer)</th>
                            <th scope="col">Target Word Count (Integer)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><%= escapeHtml(book.get("book_id")) %></td>
                            <td><%= escapeHtml(book.get("title")) %></td>
                            <td><%= escapeHtml(book.get("author_name")) %></td>
                            <td><%= escapeHtml(book.get("genre")) %></td>
                            <td><%= escapeHtml(book.get("writing_status")) %></td>
                            <td><%= escapeHtml(book.get("current_word_count")) %></td>
                            <td><%= escapeHtml(book.get("target_word_count")) %></td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <p>
                Current word count is the number of words written so far.
                Target word count is the project's writing goal.
            </p>
        <% } %>

        <% if (bookId > 0) { %>
            <p><a href="editBook.jsp?bookId=<%= bookId %>">Return to Edit Form</a></p>
        <% } %>

        <p><a href="selectUpdateBook.jsp">Choose Another Book</a></p>
        <p><a href="index.jsp">Back to Home</a></p>
    </main>
</body>
</html>