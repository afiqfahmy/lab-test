<%-- 
    Document   : schedule
    Created on : 16 Jun 2026, 3:06:24 PM
    Author     : MP2-4
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.SessionBean" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>DriveSmart</title>
        <style>
            body {
                font-family: sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 25px;
            }
            .wrapper {
                max-width: 900px;
                margin: 20px auto;
                background: white;
                padding: 25px;
                border-radius: 8px;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }
            h2 {
                color: #0f172a;
                margin-top: 0;
            }
            p {
                color: #6b7280;
                font-size: 14px;
                margin-bottom: 20px;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                text-align: left;
                margin-top: 15px;
            }
            th, td {
                padding: 12px 15px;
                border-bottom: 1px solid #e5e7eb;
            }
            th {
                background-color: #f1f5f9;
                color: #475569;
                font-weight: bold;
                font-size: 13px;
                text-transform: uppercase;
            }
            tr:hover {
                background-color: #f8fafc;
            }
            .badge {
                display: inline-block;
                padding: 4px 8px;
                border-radius: 4px;
                font-size: 12px;
                font-weight: bold;
                background-color: #dbeafe;
                color: #1e40af;
            }
            .btn-add {
                background-color: #2563eb;
                color: white;
                padding: 10px 16px;
                border: none;
                border-radius: 4px;
                font-weight: bold;
                text-decoration: none;
                cursor: pointer;
                display: inline-block;
            }
            .btn-add:hover {
                background-color: #1d4ed8;
            }
            .actions-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 15px;
            }
        </style>
    </head>
    <body>

        <div class="wrapper">
            <h2>Schedule Operations</h2>
            <p>Real-time list pulling tracked assignments natively across system node entries:</p>

            <div class="actions-bar">
                <a href="index.jsp" style="text-decoration:none; color:#4b5563;">&larr; Dashboard</a>
                <a href="book_session.jsp" class="btn-add">+ Book A New Training Slot</a>
            </div>

            <table>
                <thead>
                    <tr>
                        <th>Session ID</th>
                        <th>Driver Student Target Name</th>
                        <th>Assigned Operations Branch</th>
                        <th>Lesson Classification</th>
                        <th>Current Status Code</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<SessionBean> sessionList = (List<SessionBean>) request.getAttribute("sessionList");

                        if (sessionList != null && !sessionList.isEmpty()) {
                            for (SessionBean sessionItem : sessionList) {
                    %>
                    <tr>
                        <td>#DS-<%= sessionItem.getSessionId()%></td>
                        <td><strong><%= sessionItem.getStudentName()%></strong></td>
                        <td><span class="badge"><%= sessionItem.getBranchLocation()%></span></td>
                        <td><%= sessionItem.getLessonType()%></td>
                        <td>
                            <span style="color: <%= "Completed".equals(sessionItem.getStatus()) ? "#059669" : "#d97706"%>; font-weight:bold;">
                                <%= sessionItem.getStatus()%>
                            </span>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr>
                        <td colspan="5" style="text-align: center; color: #9ca3af; padding: 30px 0;">
                            No operational scheduling tracking allocations registered or found.
                        </td>
                    </tr>
                    <% }%>
                </tbody>
            </table>
        </div>

    </body>
</html>

