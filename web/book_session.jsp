<%-- 
    Document   : book_session
    Created on : 16 Jun 2026, 3:06:57 PM
    Author     : MP2-4
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>DriveSmart - New Session Booking</title>
        <style>
            body {
                font-family: sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 20px;
            }
            .form-container {
                max-width: 500px;
                margin: 40px auto;
                background: white;
                padding: 30px;
                border-radius: 8px;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }
            h2 {
                color: #1e3a8a;
                margin-top: 0;
                margin-bottom: 20px;
                text-align: center;
            }
            .form-group {
                margin-bottom: 15px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
                color: #4b5563;
            }
            input, select {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
                font-size: 14px;
            }
            .btn-submit {
                width: 100%;
                background-color: #10b981;
                color: white;
                padding: 12px;
                border: none;
                border-radius: 4px;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
                margin-top: 10px;
            }
            .btn-submit:hover {
                background-color: #059669;
            }
            .nav-links {
                text-align: center;
                margin-top: 15px;
            }
            .nav-links a {
                color: #2563eb;
                text-decoration: none;
                font-size: 14px;
            }
        </style>
    </head>
    <body>

        <div class="form-container">
            <h2>Book DriveSmart Session</h2>

            <form action="BookSessionServlet" method="POST">

                <div class="form-group">
                    <label for="student_name">Student Name:</label>
                    <input type="text" id="student_name" name="student_name" placeholder="E.g., Afiq Fahmi" required />
                </div>

                <div class="form-group">
                    <label for="branch_location">Branch Location:</label>
                    <select id="branch_location" name="branch_location" required>
                        <option value="">-- Select A Branch Node --</option>
                        <option value="Johor">Johor</option>
                        <option value="Kedah">Kedah</option>
                        <option value="Kelantan">Kelantan</option>
                        <option value="Melaka">Melaka</option>
                        <option value="Negeri Sembilan">Negeri Sembilan</option>
                        <option value="Pahang">Pahang</option>
                        <option value="Perak">Perak</option>
                        <option value="Perlis">Perlis</option>
                        <option value="Pulau Pinang">Pulau Pinang</option>
                        <option value="Sabah">Sabah</option>
                        <option value="Sarawak">Sarawak</option>
                        <option value="Selangor">Selangor</option>
                        <option value="Terengganu">Terengganu</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="lesson_type">Lesson Type:</label>
                    <select id="lesson_type" name="lesson_type" required>
                        <option value="">-- Select Lesson Type --</option>
                        <option value="Manual Car">Manual Car</option>
                        <option value="Automatic Car">Automatic Car</option>
                        <option value="Motorcycle">Motorcycle</option>
                    </select>
                </div>

                <button type="submit" class="btn-submit">Confirm Reservation Request</button>
            </form>

            <div class="nav-links">
                <a href="index.jsp">&larr; Back to Dashboard Hub</a>
            </div>
        </div>

    </body>
</html>

