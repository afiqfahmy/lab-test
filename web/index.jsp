<%-- 
    Document   : index
    Created on : 16 Jun 2026, 3:21:45 PM
    Author     : MP2-4
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>DriveSmart Academy</title>
        <style>
            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f3f4f6;
                color: #1f2937;
                margin: 0;
                padding: 30px;
            }
            .main-container {
                max-width: 900px;
                margin: 0 auto;
                background: #ffffff;
                border-radius: 8px;
                box-shadow: 0 10px 15px -3px rgba(0,0,0,0.05);
            }
            .content-body {
                padding: 40px;
            }
            .welcome-text {
                text-align: center;
                margin-bottom: 40px;
            }
            .welcome-text h2 {
                margin: 0 0 10px 0;
                color: #111827;
                font-size: 28px;
            }
            .welcome-text p {
                margin: 0;
                color: #6b7280;
                font-size: 15px;
            }

            .menu-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 30px;
            }
            .menu-card {
                border: 1px solid #e5e7eb;
                border-radius: 8px;
                padding: 25px;
                background-color: #fafafa;
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .menu-card:hover {
                transform: translateY(-2px);
                box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);
            }
            .menu-card h3 {
                margin: 0 0 12px 0;
                font-size: 18px;
            }
            .menu-card p {
                margin: 0 0 20px 0;
                color: #4b5563;
                font-size: 14px;
                line-height: 1.5;
            }

            .nav-link-btn {
                display: inline-block;
                width: 100%;
                text-align: center;
                color: #ffffff;
                text-decoration: none;
                padding: 12px;
                font-weight: bold;
                border-radius: 6px;
                box-sizing: border-box;
                transition: background 0.2s;
            }
            .booking-theme {
                background-color: #10b981;
            }
            .booking-theme:hover {
                background-color: #059669;
            }
            .schedule-theme {
                background-color: #2563eb;
            }
            .schedule-theme:hover {
                background-color: #1d4ed8;
            }
        </style>
    </head>
    <body>

        <div class="main-container">
            <!-- import static header -->
            <%@ include file="header.html" %> 

            <div class="content-body">
                <div class="welcome-text">
                    <h2>Portal</h2>
                </div>

                <div class="menu-grid">
                    <div class="menu-card">
                        <h3 style="color: #10b981;">Module A: Session Booking</h3>
                        <!-- link to book_session.jsp files -->
                        <a href="book_session.jsp" class="nav-link-btn booking-theme">Open Booking Form &rarr;</a>
                    </div>

                    <div class="menu-card">
                        <h3 style="color: #2563eb;">Module B: Centralized Schedule</h3>
                        <a href="ScheduleServlet" class="nav-link-btn schedule-theme">View Schedule Dashboard &rarr;</a>
                    </div>
                </div>
            </div>

            <!-- import dynamic footer -->
            <%@ include file="footer.jsp" %>
        </div>

    </body>
</html>

