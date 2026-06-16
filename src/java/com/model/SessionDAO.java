/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class SessionDAO {

    private String jdbcURL = "jdbc:mysql://localhost:3306/drivesmart_db?useSSL=false&serverTimezone=UTC";
    private String jdbcUsername = "root";
    private String jdbcPassword = ""; 

    protected Connection getConnection() {
        Connection connection = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
        } catch (SQLException e) {
            System.err.println("SQL Exception: Unable to establish database connection.");
            e.printStackTrace();
        } catch (ClassNotFoundException e) {
            System.err.println("JDBC Driver class not found.");
            e.printStackTrace();
        }
        return connection;
    }

    public boolean bookSession(SessionBean session) {
        String sql = "INSERT INTO Training_Sessions (student_name, branch_location, lesson_type, status) VALUES (?, ?, ?, ?)";
        boolean rowInserted = false;

        try (Connection connection = getConnection();
                PreparedStatement statement = connection.prepareStatement(sql)) {

            statement.setString(1, session.getStudentName());
            statement.setString(2, session.getBranchLocation());
            statement.setString(3, session.getLessonType());
            statement.setString(4, session.getStatus());

            rowInserted = statement.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error executing insert statement in bookSession method.");
            e.printStackTrace();
        }
        return rowInserted;
    }

    public List<SessionBean> getAllSessions() {
        List<SessionBean> sessions = new ArrayList<>();
        String sql = "SELECT * FROM Training_Sessions ORDER BY branch_location ASC";

        try (Connection connection = getConnection();
                PreparedStatement statement = connection.prepareStatement(sql);
                ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                int id = resultSet.getInt("session_id");
                String name = resultSet.getString("student_name");
                String location = resultSet.getString("branch_location");
                String type = resultSet.getString("lesson_type");
                String currentStatus = resultSet.getString("status");

                SessionBean session = new SessionBean(id, name, location, type, currentStatus);
                sessions.add(session);
            }

        } catch (SQLException e) {
            System.err.println("Error executing retrieval statement in getAllSessions method.");
            e.printStackTrace();
        }
        return sessions;
    }
}
