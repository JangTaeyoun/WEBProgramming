<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String userId = (String) session.getAttribute("userId");
    String targetId = request.getParameter("targetId");
    String message = request.getParameter("message");

    if (userId == null || targetId == null || message == null || message.trim().isEmpty()) {
        response.sendRedirect("chat.jsp?targetId=" + targetId);
        return;
    }

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        conn = DriverManager.getConnection("jdbc:mariadb://gwedu.org:3306/6team", "6team", "xodud1234");
        String insertSql = "INSERT INTO chat (sender, receiver, message, sent_at) VALUES (?, ?, ?, NOW())";
        pstmt = conn.prepareStatement(insertSql);
        pstmt.setString(1, userId);
        pstmt.setString(2, targetId);
        pstmt.setString(3, message);
        pstmt.executeUpdate();

        response.sendRedirect("chat.jsp?targetId=" + targetId);
    } catch (SQLException e) {
        out.println("<p>SQL 오류: " + e.getMessage() + "</p>");
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>
