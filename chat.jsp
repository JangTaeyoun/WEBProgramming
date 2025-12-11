<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String userId = (String) session.getAttribute("userId");
    String targetId = request.getParameter("targetId");

    if (userId == null || targetId == null) {
        out.println("<p>채팅 대상이 설정되지 않았습니다.</p>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>헬트너 - 채팅</title>
    <style>
        /* 페이지 전체 스타일 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000; /* 배경색을 어둡게 */
            color: #fff;
        }

        /* 상단 중앙 제목 및 메뉴 컨테이너 */
        .header {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        /* 제목 스타일 */
        .title {
            font-size: 50px;
            font-weight: bold;
            color: #fff; /* 흰색 */
            margin-bottom: 20px;
            text-decoration: none;
        }

        /* 메뉴 스타일 */
        .nav {
            display: flex;
            gap: 30px;
            font-size: 20px;
        }

        .nav a {
            color: #fff;
            text-decoration: none;
            padding: 10px;
            position: relative;
        }

        .nav a:hover {
            color: #4CAF50; /* 초록색으로 변경 */
        }

        /* 드롭다운 메뉴 */
        .dropdown {
            position: relative;
            display: inline-block;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: rgba(0, 0, 0, 0.8); /* 반투명 검정색 */
            min-width: 106px;
            top: 35px;
            left: 0;
            z-index: 1;
            border-radius: 5px;
        }

        .dropdown-content a {
            color: #fff;
            padding: 10px;
            text-decoration: none;
            display: block;
            text-align: left;
        }

        /* 드롭다운을 보여주는 설정 */
        .dropdown:hover .dropdown-content {
            display: block;
        }

        /* 로그인/로그아웃 오른쪽 상단 스타일 */
        .logout {
            position: absolute;
            top: 5px;
            right: 25px;
            display: flex;
            gap: 15px;
            font-size: 18px;
        }

        .logout a {
            color: #fff;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 5px;
            transition: background-color 0.3s, color 0.3s;
        }

        .logout a:hover {
            background-color: #4CAF50;
            color: white;
        }

        /* 채팅 컨테이너 */
        .container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
        }

        .message {
            background-color: #333;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 10px;
        }

        .message.me {
            text-align: right;
        }

        textarea {
            width: 100%;
            margin-top: 10px;
            padding: 10px;
            border-radius: 5px;
            background-color: #222;
            color: #fff;
            border: none;
        }

        button {
            background-color: #4CAF50;
            color: #fff;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        button:hover {
            background-color: #45a049;
        }

        /* 돌아가기 버튼 스타일 */
        .back-button {
            display: block;
            margin: 30px auto;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            font-size: 18px;
            width: 200px;
        }

        .back-button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <!-- 오른쪽 상단 로그아웃 -->
    <div class="logout">
        <a href="main.jsp">로그아웃</a>
    </div>

    <!-- 중앙 상단 제목과 메뉴 -->
    <div class="header">
        <a href="login_main.jsp" class="title">헬트너</a>
        <div class="nav">
            <div class="dropdown">
                <a href="match.jsp">매칭</a>
            </div>
            <div class="dropdown">
                <a>헬스장 정보</a>
                <div class="dropdown-content">
                    <a href="machine_information.jsp">기구 정보</a>
                    <a href="show_workout.jsp">운동 방법</a>
                    <a href="map.jsp">오시는 길</a>
                </div>
            </div>
            <div class="dropdown">
                <a>커뮤니티</a>
                <div class="dropdown-content">
                    <a href="community.jsp">커뮤니티</a>
                    <a href="mealPlans.jsp">식단 추천</a>
                </div>
            </div>
            <div class="dropdown">
                <a>마이페이지</a>
                <div class="dropdown-content">
                    <a href="my_information.jsp">내 정보</a>
                    <a href="matching_history.jsp">매칭 내역</a>
                </div>
            </div>
        </div>
    </div>

    <!-- 채팅 영역 -->
    <div class="container">
        <h3>채팅 상대: <%= targetId %></h3>
        <div>
            <%
                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;

                try {
                    conn = DriverManager.getConnection("jdbc:mariadb://gwedu.org:3306/6team", "6team", "xodud1234");
                    String chatSql = "SELECT sender, message, sent_at FROM chat WHERE "
                                   + "(sender = ? AND receiver = ?) OR (sender = ? AND receiver = ?) "
                                   + "ORDER BY sent_at ASC";
                    pstmt = conn.prepareStatement(chatSql);
                    pstmt.setString(1, userId);
                    pstmt.setString(2, targetId);
                    pstmt.setString(3, targetId);
                    pstmt.setString(4, userId);
                    rs = pstmt.executeQuery();

                    while (rs.next()) {
                        String sender = rs.getString("sender");
                        String message = rs.getString("message");
                        String cssClass = sender.equals(userId) ? "me" : "other";
            %>
                        <div class="message <%= cssClass %>">
                            <p><%= sender %>: <%= message %></p>
                        </div>
            <%
                    }
                } catch (SQLException e) {
                    out.println("<p>SQL 오류: " + e.getMessage() + "</p>");
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception e) {}
                    try { if (pstmt != null) pstmt.close(); } catch (Exception e) {}
                    try { if (conn != null) conn.close(); } catch (Exception e) {}
                }
            %>
        </div>
        <form method="post" action="send_message.jsp">
            <input type="hidden" name="targetId" value="<%= targetId %>">
            <textarea name="message" rows="3" placeholder="메시지를 입력하세요"></textarea>
            <button type="submit">전송</button>
        </form>
    </div>

    <!-- 홈으로 돌아가기 버튼 -->
    <a href="matching_history.jsp" class="back-button">뒤로가기</a>
    <a href="login_main.jsp" class="back-button">홈으로 돌아가기</a>
</body>
</html>
