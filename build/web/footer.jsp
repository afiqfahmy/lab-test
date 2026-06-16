<%-- 
    Document   : footer
    Created on : 16 Jun 2026, 3:19:56 PM
    Author     : MP2-4
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<div style="margin-top: 40px; padding: 20px; background-color: #1f2937; color: #9ca3af; text-align: center; border-radius: 0 0 8px 8px; font-size: 13px; border-top: 4px solid #10b981;">
    <p style="margin: 0 0 8px 0;">&copy; <%= java.time.Year.now().getValue()%>DriveSmart Academy</p>
    <p style="margin: 0; font-family: monospace; font-size: 11px; color: #10b981;">
        Server Synchronization Timestamp: <%= new java.util.Date()%>
    </p>
</div>
