<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String applicant = request.getParameter("applicant");
    String target = (String) session.getAttribute("userId");

    if (applicant == null || target == null) {
        out.println("매칭 정보를 확인할 수 없습니다.");
        return;
    }

    String url = "jdbc:mariadb://gwedu.org:3306/6team";
    String dbUsername = "6team";
    String dbPassword = "xodud1234";

    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        conn = DriverManager.getConnection(url, dbUsername, dbPassword);
        String updateSql = "UPDATE application SET status = 'accepted' WHERE applicant = ? AND target = ?";
        pstmt = conn.prepareStatement(updateSql);
        pstmt.setString(1, applicant);
        pstmt.setString(2, target);
        int rowsUpdated = pstmt.executeUpdate();

        if (rowsUpdated > 0) {
            response.sendRedirect("matching_history.jsp");
        } else {
            out.println("<p>매칭 상태 업데이트 중 오류가 발생했습니다.</p>");
        }
    } catch (SQLException e) {
        out.println("<p>SQL 오류: " + e.getMessage() + "</p>");
    } finally {
        try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
        try { if (conn != null) conn.close(); } catch (Exception e) {}
    }
%>
