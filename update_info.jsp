<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>정보 수정 완료</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .message-box {
            text-align: center;
            padding: 20px;
            border: 2px solid #4CAF50;
            border-radius: 10px;
            background-color: #1e1e1e;
        }
    </style>
</head>
<body>
<div class="message-box">
    <%
        // 세션에서 userId 가져오기
        String userId = (String) session.getAttribute("userId");

        // 세션에 userId가 없으면 login.jsp로 리디렉션
        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // 수정된 정보 받기
        String name = request.getParameter("name");
        String nickname = request.getParameter("nickname");
        String height = request.getParameter("height");
        String weight = request.getParameter("weight");
        String age = request.getParameter("age");

        // 데이터베이스 처리
        String driverName = "org.mariadb.jdbc.Driver";
        String url = "jdbc:mariadb://gwedu.org:3306/6team";
        String dbUsername = "6team";
        String dbPassword = "xodud1234";

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            // DB 연결
            Class.forName(driverName);
            conn = DriverManager.getConnection(url, dbUsername, dbPassword);

            // 정보 수정 쿼리
            String sql = "UPDATE member SET name = ?, nickname = ?, height = ?, weight = ?, age = ? WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, name);
            pstmt.setString(2, nickname);
            pstmt.setString(3, height);
            pstmt.setString(4, weight);
            pstmt.setString(5, age);
            pstmt.setString(6, userId);

            int result = pstmt.executeUpdate();
            if (result > 0) {
    %>
                <h1>정보가 성공적으로 수정되었습니다!</h1>
                <a href="my_information.jsp" style="color: #4CAF50; text-decoration: none;">내 정보 페이지로 돌아가기</a>
    <%
            } else {
                throw new Exception("정보 수정에 실패했습니다.");
            }
        } catch (Exception e) {
            e.printStackTrace();
    %>
            <h1>오류가 발생했습니다.</h1>
            <p><%= e.getMessage() %></p>
            <a href="my_information.jsp" style="color: #f44336; text-decoration: none;">돌아가기</a>
    <%
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
            if (conn != null) try { conn.close(); } catch (Exception e) {}
        }
    %>
</div>
</body>
</html>
