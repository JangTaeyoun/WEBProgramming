<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>매칭 취소</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #000;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .message-box {
            background-color: #333;
            padding: 20px;
            border-radius: 10px;
            text-align: center;
        }

        .message-box h2 {
            color: #4CAF50;
        }

        .home-button {
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
        }

        .home-button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="message-box">
        <%
            // 로그인한 사용자 확인
            if (session == null || session.getAttribute("userId") == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String userId = (String) session.getAttribute("userId");
            String target = request.getParameter("target"); // 취소할 대상

            if (target == null || target.isEmpty()) {
                out.println("<p>잘못된 요청입니다.</p>");
                return;
            }

            String driverName = "org.mariadb.jdbc.Driver";
            String url = "jdbc:mariadb://gwedu.org:3306/6team";
            String dbUsername = "6team";
            String dbPassword = "xodud1234";

            Connection conn = null;
            PreparedStatement pstmt = null;

            try {
                // 데이터베이스 연결
                Class.forName(driverName);
                conn = DriverManager.getConnection(url, dbUsername, dbPassword);

                // applicant 또는 target 기준으로 매칭 취소
                String cancelSql = "DELETE FROM application WHERE (applicant = ? AND target = ?) OR (applicant = ? AND target = ?)";
                pstmt = conn.prepareStatement(cancelSql);
                pstmt.setString(1, userId); // 현재 사용자가 applicant인 경우
                pstmt.setString(2, target); // 상대방
                pstmt.setString(3, target); // 현재 사용자가 target인 경우
                pstmt.setString(4, userId); // 상대방

                int result = pstmt.executeUpdate();
                if (result > 0) {
        %>
                    <h2>매칭 취소가 정상적으로 완료되었습니다.</h2>
                    <a href="login_main.jsp" class="home-button">홈으로 돌아가기</a>
        <%
                } else {
        %>
                    <p>매칭 취소에 실패했습니다. 다시 시도해 주세요.</p>
        <%
                }
            } catch (Exception e) {
                out.println("<p>오류가 발생했습니다. 나중에 다시 시도해 주세요.</p>");
                e.printStackTrace();
            } finally {
                if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
                if (conn != null) try { conn.close(); } catch (Exception e) {}
            }
        %>
    </div>
</body>
</html>
