<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Novel Diary | Create New Book</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <%-- Form for adding a new book to the diary. --%>
    <h1>My Novel Diary</h1>
    <h2>Create New Book</h2>

    <p>Fill in the details for your new writing project and set your word-count goals. </p>

    <form action="saveBook.jsp" method="post">
        <p>
            <label for="title">Book title:</label><br>
            <input type="text" id="title" name="title"
                   maxlength="120" required>
        </p>

        <p>
            <label for="author_name">Author name:</label><br>
            <input type="text" id="author_name" name="author_name"
                   value="Jordyn Rylander" maxlength="100" required>
        </p>

        <p>
            <label for="genre">Genre:</label><br>
            <input type="text" id="genre" name="genre"
                   maxlength="60" placeholder="For example, Fantasy" required>
        </p>

        <p>
            <label for="writing_status">Writing status:</label><br>
            <select id="writing_status" name="writing_status" required>
                <option value="">Choose a status</option>
                <option value="Planning">Planning</option>
                <option value="Drafting">Drafting</option>
                <option value="Revising">Revising</option>
                <option value="Complete">Complete</option>
            </select>
        </p>

        <p>
            <label for="current_word_count">Current word count:</label><br>
            <input type="number" id="current_word_count"
                   name="current_word_count" min="0"
                   max="2147483647" step="1" value="0" required>
        </p>

        <p>
            <label for="target_word_count">Target word count:</label><br>
            <input type="number" id="target_word_count"
                   name="target_word_count" min="0"
                   max="2147483647" step="1" required>
        </p>

        <button type="submit">Save New Book</button>
    </form>

    <p><a href="index.jsp">Back to Home</a></p>
</body>
</html>