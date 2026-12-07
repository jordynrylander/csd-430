package library;

import java.nio.file.Files;
import java.nio.file.Path;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

/**
 * Jordyn Rylander
 * CSD 430
 * Module 7: MySQL Database Setup
 * 
 *
 * This class sets up the MySQL database for the application.
 * It can create, populate, or drop the database tables based on the command-line argument.
 * 
 * Usage:
 *  java library.DatabaseSetup create   // Creates the database tables
 *  java library.DatabaseSetup populate // Populates the database tables with sample data
 *  java library.DatabaseSetup drop     // Drops the database tables
 * 
 *
 */
public class DatabaseSetup {

    public static void main(String[] args) throws Exception {
        if (args.length != 1) {
            System.out.println(
                    "Usage: library.DatabaseSetup create|populate|drop");
            return;
        }

        String filename;
        switch (args[0].toLowerCase()) {
            case "create":
                filename = "jordyncreateTable.sql";
                break;
            case "populate":
                filename = "jordynpopulateTable.sql";
                break;
            case "drop":
                filename = "jordyndropTable.sql";
                break;
            default:
                System.out.println("Choose create, populate, or drop.");
                return;
        }

        String username = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");

        if (username == null) {
            username = "student1";
        }
        if (password == null) {
            password = "pass";
        }

        // Read the SQL file, ignoring comment lines that start with "--".
        StringBuilder sql = new StringBuilder();
        for (String line : Files.readAllLines(Path.of(filename))) {
            if (!line.stripLeading().startsWith("--")) {
                sql.append(line).append("\n");
            }
        }

        // Connect to the server; the scripts select or create CSD430.
        try (Connection connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/", username, password);
             Statement statement = connection.createStatement()) {

            // These three scripts use semicolons only between statements.
            for (String command : sql.toString().split(";")) {
                if (!command.isBlank()) {
                    statement.execute(command.trim());
                }
            }

            System.out.println("Completed: " + filename);
        }
    }
}