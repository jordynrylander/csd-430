/* Jordyn Rylander
CSD 430
12/6/2026*/


package library;

import java.io.Serializable;
import java.sql.*;

public class BookBean implements Serializable {

    // Allows Java to recognize this as a JavaBean
    private static final long serialVersionUID = 1L;

    // Database connection information
    private String url = "jdbc:mysql://localhost:3306/CSD430";
    private String username = "student1";
    private String password = "pass";

    // Constructor
    public BookBean() {
    }


    // Connects the JavaBean to the MySQL database
    public Connection getConnection() throws SQLException {
        return DriverManager.getConnection(url, username, password);
    }


    // Retrieves one selected book from the database
    public java.util.Map<String, Object> getBookById(int bookId)
            throws SQLException {

        String sql = "SELECT * FROM jordyn_librarydata WHERE book_id = ?";

        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setInt(1, bookId);

            try (ResultSet rs = statement.executeQuery()) {

                if (rs.next()) {
                    java.util.Map<String, Object> book =
                            new java.util.HashMap<>();

                    book.put("book_id", rs.getInt("book_id"));
                    book.put("title", rs.getString("title"));
                    book.put("author_name", rs.getString("author_name"));
                    book.put("genre", rs.getString("genre"));
                    book.put("writing_status", rs.getString("writing_status"));
                    book.put("current_word_count",
                            rs.getInt("current_word_count"));
                    book.put("target_word_count",
                            rs.getInt("target_word_count"));

                    return book;
                }
            }
        }

        return null;
    }


   
    // Retrieves book IDs and titles for the dropdown
    public java.util.List<String[]> getBooks() throws SQLException {

        java.util.List<String[]> books = new java.util.ArrayList<>();

        String sql = "SELECT book_id, title FROM jordyn_librarydata ORDER BY book_id";

        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {
                books.add(new String[] {
                    String.valueOf(rs.getInt("book_id")),
                    rs.getString("title")
                });
            }
        }

        return books;
    }

    // Adds a new book to the database
    // Validates input and throws IllegalArgumentException for invalid data
    public void addBook(String title, String authorName, String genre,
                        String writingStatus, int currentWordCount,
                        int targetWordCount) throws SQLException {

        if (title == null || title.trim().isEmpty()
                || title.trim().length() > 120) {
            throw new IllegalArgumentException(
                    "Enter a title between 1 and 120 characters.");
        }

        if (authorName == null || authorName.trim().isEmpty()
                || authorName.trim().length() > 100) {
            throw new IllegalArgumentException(
                    "Enter the author's name between 1 and 100 characters.");
        }

        if (genre == null || genre.trim().isEmpty()
                || genre.trim().length() > 60) {
            throw new IllegalArgumentException(
                    "Enter a genre between 1 and 60 characters.");
        }

        if (!"Planning".equals(writingStatus)
                && !"Drafting".equals(writingStatus)
                && !"Revising".equals(writingStatus)
                && !"Complete".equals(writingStatus)) {
            throw new IllegalArgumentException(
                    "Choose a valid writing status.");
        }

        if (currentWordCount < 0 || targetWordCount < 0) {
            throw new IllegalArgumentException(
                    "Word counts cannot be negative.");
        }

        String sql = "INSERT INTO jordyn_librarydata "
                + "(title, author_name, genre, writing_status, "
                + "current_word_count, target_word_count) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, title.trim());
            statement.setString(2, authorName.trim());
            statement.setString(3, genre.trim());
            statement.setString(4, writingStatus);
            statement.setInt(5, currentWordCount);
            statement.setInt(6, targetWordCount);

            statement.executeUpdate();
        }
    }


    // Retrieves all book records from the database
    public java.util.List<java.util.Map<String, Object>> getAllBooks()
            throws SQLException {

        java.util.List<java.util.Map<String, Object>> books =
                new java.util.ArrayList<>();

        String sql = "SELECT book_id, title, author_name, genre, "
                + "writing_status, current_word_count, target_word_count "
                + "FROM jordyn_librarydata ORDER BY book_id";

        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(sql);
             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {
                java.util.Map<String, Object> book =
                        new java.util.HashMap<>();

                book.put("book_id", rs.getInt("book_id"));
                book.put("title", rs.getString("title"));
                book.put("author_name", rs.getString("author_name"));
                book.put("genre", rs.getString("genre"));
                book.put("writing_status", rs.getString("writing_status"));
                book.put("current_word_count",
                        rs.getInt("current_word_count"));
                book.put("target_word_count",
                        rs.getInt("target_word_count"));

                books.add(book);
            }
        }

        return books;
    }

    // Updates an existing book record in the database.
    // Validates input and throws IllegalArgumentException for invalid data.
    public boolean updateBook(int bookId, String title,
                              String authorName, String genre,
                              String writingStatus,
                              int currentWordCount,
                              int targetWordCount) throws SQLException {

        if (bookId <= 0) {
            throw new IllegalArgumentException("Choose a valid book ID.");
        }

        if (title == null || title.trim().isEmpty()
                || title.trim().length() > 120) {
            throw new IllegalArgumentException(
                    "Enter a title between 1 and 120 characters.");
        }

        if (authorName == null || authorName.trim().isEmpty()
                || authorName.trim().length() > 100) {
            throw new IllegalArgumentException(
                    "Enter an author name between 1 and 100 characters.");
        }

        if (genre == null || genre.trim().isEmpty()
                || genre.trim().length() > 60) {
            throw new IllegalArgumentException(
                    "Enter a genre between 1 and 60 characters.");
        }

        if (!"Planning".equals(writingStatus)
                && !"Drafting".equals(writingStatus)
                && !"Revising".equals(writingStatus)
                && !"Complete".equals(writingStatus)) {
            throw new IllegalArgumentException(
                    "Use Planning, Drafting, Revising, or Complete.");
        }

        if (currentWordCount < 0 || targetWordCount < 0) {
            throw new IllegalArgumentException(
                    "Word counts cannot be negative.");
        }

        String sql = "UPDATE jordyn_librarydata SET "
                + "title = ?, author_name = ?, genre = ?, "
                + "writing_status = ?, current_word_count = ?, "
                + "target_word_count = ? WHERE book_id = ?";

        try (Connection connection = getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, title.trim());
            statement.setString(2, authorName.trim());
            statement.setString(3, genre.trim());
            statement.setString(4, writingStatus);
            statement.setInt(5, currentWordCount);
            statement.setInt(6, targetWordCount);
            statement.setInt(7, bookId);

            int affected = statement.executeUpdate();

            // If no rows were affected, check if the book still exists
            // This handles the case where the book ID might not exist in the database.
            if (affected == 0) {
                try (PreparedStatement check = connection.prepareStatement(
                        "SELECT book_id FROM jordyn_librarydata "
                        + "WHERE book_id = ?")) {
                    check.setInt(1, bookId);
                    try (ResultSet result = check.executeQuery()) {
                        return result.next();
                    }
                }
            }

            return true;
        }
    }

// Deletes a book record from the database based on the provided book ID.
public boolean deleteBook(int bookId) throws SQLException {

    // Ensure the book ID is valid.
    if (bookId <= 0) {
        throw new IllegalArgumentException("Invalid book ID.");
    }

    String sql = "DELETE FROM jordyn_librarydata WHERE book_id = ?";

    try (Connection connection = getConnection();
         PreparedStatement statement = connection.prepareStatement(sql)) {

        statement.setInt(1, bookId);

        // Execute the delete operation and return true if one row was affected, indicating successful deletion.
        return statement.executeUpdate() == 1;
    }
}
}
