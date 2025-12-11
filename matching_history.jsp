<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    if (session == null) {
        session = request.getSession(true);
    }
    String userId = (String) session.getAttribute("userId");
    if (userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>헬터디</title>
    <style>
        /* 페이지 전체 스타일 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000;
            color: #fff;
        }

        /* 상단 중앙 제목 및 메뉴 컨테이너 */
        .header {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            top: 50px;
        }

        /* 제목 스타일 */
        .title {
            font-size: 50px;
            font-weight: bold;
            color: #fff;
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
            color: #4CAF50;
        }

        /* 드롭다운 메뉴 */
        .dropdown {
            position: relative;
            display: inline-block;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: rgba(0, 0, 0, 0.8);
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

        /* 컨테이너 스타일 */
        .container {
            max-width: 800px;
            margin: auto;
            padding: 20px;
        }

        h3 {
            font-size: 24px;
            color: #4CAF50;
            margin-top: 30px;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            background-color: #333;
            margin-bottom: 10px;
            padding: 15px;
            border-radius: 5px;
            display: flex;
            flex-direction: column;
            width: 100%;
        }

        li div {
            margin-bottom: 10px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .button-group {
		    display: flex;
		    justify-content: flex-end; /* 오른쪽 정렬 */
		    gap: 10px; /* 버튼 간 간격 */
		}
		
		.button-group button {
		    background-color: #4CAF50; /* 버튼 배경색 */
		    border: none;
		    color: white; /* 글자색 */
		    padding: 8px 15px; /* 버튼 내부 여백 */
		    border-radius: 5px;
		    cursor: pointer;
		    font-size: 14px; /* 글꼴 크기 */
		    transition: background-color 0.3s;
		    min-width: 100px; /* 동일한 너비로 고정 */
		    text-align: center;
		}
		
		.button-group button:hover {
		    background-color: #45a049; /* 호버 시 색상 변경 */
		}


        .empty {
            text-align: center;
            color: #aaa;
        }

        .home-button {
            display: block;
            margin: 30px auto;
            padding: 10px 15px; /* 크기 조정 */
            background-color: #4CAF50;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            width: 150px; /* 버튼 너비 */
        }

        .home-button:hover {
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

<body>
<div class="container">
    <!-- 내가 신청한 매칭 -->
    <h3>내가 신청한 매칭</h3>
    <ul>
        <%
            String url = "jdbc:mariadb://gwedu.org:3306/6team";
            String dbUsername = "6team";
            String dbPassword = "xodud1234";
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            try {
                conn = DriverManager.getConnection(url, dbUsername, dbPassword);

                // 내가 신청한 매칭 쿼리
                String sentSql = "SELECT a.target, a.status, a.created_at, m.name, m.gender, m.age, m.height, m.weight "
                               + "FROM application a "
                               + "JOIN member m ON a.target = m.id "
                               + "WHERE a.applicant = ?";
                pstmt = conn.prepareStatement(sentSql);
                pstmt.setString(1, userId);
                rs = pstmt.executeQuery();

                boolean hasSent = false;
                while (rs.next()) {
                    hasSent = true;
                    String target = rs.getString("target");
                    String status = rs.getString("status");
                    Timestamp createdAt = rs.getTimestamp("created_at");
                    String name = rs.getString("name");
                    String gender = rs.getString("gender");
                    int age = rs.getInt("age");
                    double height = rs.getDouble("height");
                    double weight = rs.getDouble("weight");
        %>
        <li>
            <div>
                이름: <%= name %>, 성별: <%= gender %>, 나이: <%= age %>, 키: <%= height %>, 몸무게: <%= weight %><br>
                신청 날짜: <%= createdAt %>
            </div>
            <div class="button-group">
                <% if ("pending".equals(status)) { %>
                    <!-- 매칭 취소 버튼 -->
                    <form method="post" action="cancel_application.jsp" style="margin: 0;">
                        <input type="hidden" name="target" value="<%= target %>">
                        <button type="submit" class="button">매칭 취소</button>
                    </form>
                <% } else if ("accepted".equals(status)) { %>
                    <!-- 채팅 열기 버튼 -->
                   <form method="post" action="chat.jsp?targetId=<%= target %>" style="margin: 0;">
                       <input type="hidden" name="applicant" value="<%= target %>">
                          <button type="submit" class="button">채팅 열기</button>
                    </form>
                    <!-- 매칭 취소 버튼 -->
                    <form method="post" action="cancel_application.jsp" style="margin: 0;">
                        <input type="hidden" name="target" value="<%= target %>">
                        <button type="submit" class="button">매칭 취소</button>
                    </form>
                <% } %>
            </div>
        </li>
        <%
                }
                if (!hasSent) {
        %>
        <p class="empty">신청한 매칭 내역이 없습니다.</p>
        <%
                }
            } catch (SQLException e) {
                out.println("<p>SQL 오류: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs != null) rs.close(); } catch (SQLException e) {}
                try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
                try { if (conn != null) conn.close(); } catch (SQLException e) {}
            }
        %>
    </ul>

    <!-- 내가 받은 매칭 -->
    <h3>내가 받은 매칭</h3>
    <ul>
        <%
            PreparedStatement pstmt2 = null;
            ResultSet rs2 = null;

            try {
                conn = DriverManager.getConnection(url, dbUsername, dbPassword);

                // 내가 받은 매칭 쿼리
                String receivedSql = "SELECT a.applicant, a.status, a.created_at, m.name, m.gender, m.age, m.height, m.weight "
                                   + "FROM application a "
                                   + "JOIN member m ON a.applicant = m.id "
                                   + "WHERE a.target = ?";
                pstmt2 = conn.prepareStatement(receivedSql);
                pstmt2.setString(1, userId);
                rs2 = pstmt2.executeQuery();

                boolean hasReceived = false;
                while (rs2.next()) {
                    hasReceived = true;
                    String applicant = rs2.getString("applicant");
                    String status = rs2.getString("status");
                    Timestamp createdAt = rs2.getTimestamp("created_at");
                    String name = rs2.getString("name");
                    String gender = rs2.getString("gender");
                    int age = rs2.getInt("age");
                    double height = rs2.getDouble("height");
                    double weight = rs2.getDouble("weight");
        %>
        <li>
            <div>
                신청자: <%= name %>, 성별: <%= gender %>, 나이: <%= age %>, 키: <%= height %>, 몸무게: <%= weight %><br>
                요청 날짜: <%= createdAt %>
            </div>
            <div class="button-group">
                <% if ("pending".equals(status)) { %>
                    <!-- 매칭 수락 버튼 -->
                    <form method="post" action="approve_application.jsp" style="margin: 0;">
                        <input type="hidden" name="applicant" value="<%= applicant %>">
                        <button type="submit" class="button">매칭 수락</button>
                    </form>
                    <!-- 매칭 거절 버튼 -->
                    <form method="post" action="reject_application.jsp" style="margin: 0;">
                        <input type="hidden" name="applicant" value="<%= applicant %>">
                        <button type="submit" class="button">매칭 거절</button>
                    </form>
                <% } else if ("accepted".equals(status)) { %>
                    <!-- 채팅 열기 버튼 -->
                    <form method="post" action="chat.jsp?targetId=<%= applicant %>" style="margin: 0;">
                       <input type="hidden" name="applicant" value="<%= applicant %>">
                          <button type="submit" class="button">채팅 열기</button>
                    </form>
                    <!-- 매칭 취소 버튼 -->
                    <form method="post" action="cancel_application.jsp" style="margin: 0;">
                        <input type="hidden" name="target" value="<%= applicant %>">
                        <button type="submit" class="button">매칭 취소</button>
                    </form>
                <% } %>
            </div>
        </li>
        <%
                }
                if (!hasReceived) {
        %>
        <p class="empty">받은 매칭 내역이 없습니다.</p>
        <%
                }
            } catch (SQLException e) {
                out.println("<p>SQL 오류: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs2 != null) rs2.close(); } catch (SQLException e) {}
                try { if (pstmt2 != null) pstmt2.close(); } catch (SQLException e) {}
                try { if (conn != null) conn.close(); } catch (SQLException e) {}
            }
        %>
    </ul>
    <!-- 홈으로 돌아가기 버튼 -->
    <a href="login_main.jsp" class="home-button">홈으로 돌아가기</a>
</div>
</body>
</html>
