<%--
    Jordyn Rylander
    CSD 430
    Module 8.3
    My Novel Diary Library Project
    This is the index page for the My Novel Diary project.
--%>


<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Novel Diary - CSD 430</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <%-- Navigation for the database project from Modules 5 through 7. --%>
    <h1>My Novel Diary</h1>
    <h2>CSD 430 - Modules 5, 6, 7, 8, and 9</h2>

    <p>
        My Novel Diary uses MySQL, JDBC, JavaBeans, and JSP
        to store and display writing projects. Each record includes
        a book ID, title, author, genre, writing status,
        current word count, and target word count.
    </p>

    <p>
        The sample records use popular book titles with fictional
        authorship and writing progress for this class project.
    </p>

    <h3>Project Navigation</h3>
    <ul>
        <li>
            <a href="selectBook.jsp">
                Modules 5/6: Find a Book by ID (READ)
            </a>
        </li>
        <li>
            <a href="addBook.jsp">
                Module 7: Add a Book (CREATE)
            </a>
        </li>
        <li>
            <a href="saveBook.jsp">
                Module 7: View All Books (READ)
            </a>
        </li>
        <li>
            <a href="selectUpdateBook.jsp">
                Module 8: Update a Book (UPDATE)
            </a>
        </li>
        <li>
            <a href="deleteBook.jsp">
                Module 9: Remove a Writing Project (DELETE)
            </a>
        </li>
    </ul>
</body>
</html>