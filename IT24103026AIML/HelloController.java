package com.example.lab04;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class HelloController {
    @FXML
    public TextField StudentIdText;
    public TextField StudentNameText;
    public TextField StudentAgeText;
    public TextField StudentGpaText;
    public TextField StudentAddressText;
    public Label Status;

    @FXML
    protected void addNewStudent() {
        System.out.println("Adding new student");

        String url = "jdbc:sqlserver://localhost:1433;databaseName=StudentInformation;encrypt=false;";
        String user = "sa";
        String password = "789";


        try {
            // Load SQL Server driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Connect to DB
            Connection con = DriverManager.getConnection(url, user, password);

            int ID = Integer.parseInt(StudentIdText.getText());
            String name = StudentNameText.getText();
            int age = Integer.parseInt(StudentAgeText.getText());
            double Gpa = Double.parseDouble(StudentGpaText.getText());
            String Address = StudentAddressText.getText();

            String sql = "INSERT INTO student (ID, Name, Age, GPA, Address) VALUES(?, ?, ?, ?, ?)";

            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, ID);
            stmt.setString(2, name);
            stmt.setInt(3, age);
            stmt.setDouble(4, Gpa);
            stmt.setString(5, Address);

            stmt.executeUpdate();
            con.close();

            System.out.println("Adding new student Successfully");
            Status.setText("Data Insertion Successful");

        } catch (Exception e) {
            System.out.println("Error: " + e);
            System.out.println("Adding new student Failed");
            Status.setText("Data Insertion Failed");
        }
    }

    @FXML
    protected void updateStudent() {
        System.out.println("Updating student");

        String url = "jdbc:sqlserver://localhost:1433;databaseName=StudentInformation;encrypt=false;";
        String user = "sa";
        String password = "789";


        try {
            // Load SQL Server driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Connect to DB
            Connection con = DriverManager.getConnection(url, user, password);

            int ID = Integer.parseInt(StudentIdText.getText());
            String name = StudentNameText.getText();
            int age = Integer.parseInt(StudentAgeText.getText());
            double Gpa = Double.parseDouble(StudentGpaText.getText());
            String Address = StudentAddressText.getText();

            String sql = "UPDATE student SET Name = ?, Age = ?, GPA = ?, Address = ? WHERE ID = ?";

            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, name);
            stmt.setInt(2, age);
            stmt.setDouble(3, Gpa);
            stmt.setString(4, Address);
            stmt.setInt(5, ID);  // WHERE condition

            stmt.executeUpdate();
            con.close();

            System.out.println("Updating student Successfully");
            Status.setText("Data Update Successful");

        } catch (Exception e) {
            System.out.println("Error: " + e);
            System.out.println("Updating student Failed");
            Status.setText("Data Update Failed");
        }
    }
    @FXML
    protected void deleteStudent() {
        System.out.println("Deleting student");

        String url = "jdbc:sqlserver://localhost:1433;databaseName=StudentInformation;encrypt=false;";
        String user = "sa";
        String password = "789";


        try {
            // Load SQL Server driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // Connect to DB
            Connection con = DriverManager.getConnection(url, user, password);

            int ID = Integer.parseInt(StudentIdText.getText());

            String sql = "DELETE FROM student WHERE ID = ?";

            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.setInt(1, ID); 

            stmt.executeUpdate();
            con.close();

            System.out.println("Deleting student Successfully");
            Status.setText("Data Delete Successful");

        } catch (Exception e) {
            System.out.println("Error: " + e);
            System.out.println("Deleting student Failed");
            Status.setText("Data Delete Failed");
        }
    }
}