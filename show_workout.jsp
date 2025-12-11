<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>헬트너 - 운동 방법</title>
    <style>
        /* 페이지 전체 스타일 */
        body {
            font-family: Arial, sans-serif;
            background-color: #000; /* 배경색 */
            color: #fff;
            margin: 0;
            padding: 0;
        }

        /* 상단 중앙 제목 및 메뉴 컨테이너 */
        .header {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
            position: relative;
            top: 30px; /* 상단 간격 조정 */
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
            color: #4CAF50; /* 초록색으로 변경 */
        }

        /* 테이블 스타일 */
        table {
            width: 80%;
            margin: 40px auto; /* 간격 조정 */
            border-collapse: collapse;
        }

        th, td {
            padding: 10px;
            border: 1px solid #fff;
            text-align: center;
        }

        th {
            background-color: #444;
            color: #fff;
        }

        td {
            background-color: #333;
            color: #fff;
        }

        /* 페이지네이션 스타일 */
        .pagination {
            text-align: center;
            margin: 20px 0;
        }

        .pagination a {
            color: #fff;
            background-color: #333;
            padding: 8px 15px;
            margin: 0 5px;
            text-decoration: none;
            border: 1px solid #4CAF50;
            border-radius: 5px;
            transition: background-color 0.3s, color 0.3s;
        }

        .pagination a:hover {
            background-color: #4CAF50;
            color: #fff;
        }

        .pagination a.active {
            background-color: #4CAF50;
            color: #fff;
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
    </style>
</head>
<body>
    <!-- 로그인/로그아웃 -->
    <div class="logout">
        <a href="main.jsp">로그아웃</a>
    </div>

    <!-- 중앙 상단 제목 및 메뉴 -->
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

    <%
        String url = "jdbc:mariadb://gwedu.org:3306/6team";
        String user = "6team";
        String password = "xodud1234";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        int recordsPerPage = 10;
        int currentPage = 1;

        if (request.getParameter("page") != null) {
            currentPage = Integer.parseInt(request.getParameter("page"));
        }
        int startRecord = (currentPage - 1) * recordsPerPage;

        try {
            Class.forName("org.mariadb.jdbc.Driver");
            conn = DriverManager.getConnection(url, user, password);

            // 데이터 총 개수
            String countQuery = "SELECT COUNT(*) FROM workout_methods";
            pstmt = conn.prepareStatement(countQuery);
            rs = pstmt.executeQuery();
            rs.next();
            int totalRecords = rs.getInt(1);
            int totalPages = (int) Math.ceil(totalRecords / (double) recordsPerPage);

            // 데이터 가져오기
            String query = "SELECT * FROM workout_methods LIMIT ? OFFSET ?";
            pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, recordsPerPage);
            pstmt.setInt(2, startRecord);
            rs = pstmt.executeQuery();
    %>

    <table>
        <thead>
            <tr>
                <th>운동 이름</th>
                <th>설명</th>
                <th>주의 사항</th>
                <th>사용 기구</th>
            </tr>
        </thead>
        <tbody>
            <%
                while (rs.next()) {
                    String workoutName = rs.getString("workout_name");
                    String description = rs.getString("description");
                    String precautions = rs.getString("precautions");
                    String equipment = rs.getString("equipment_needed");
            %>
            <tr>
                <td><%= workoutName %></td>
                <td><%= description %></td>
                <td><%= precautions %></td>
                <td><%= equipment %></td>
            </tr>
            <% } %>
        </tbody>
    </table>

    <!-- 페이지네이션 -->
    <div class="pagination">
        <%
            for (int i = 1; i <= totalPages; i++) {
                if (i == currentPage) {
        %>
            <a href="?page=<%= i %>" class="active"><%= i %></a>
        <%
                } else {
        %>
            <a href="?page=<%= i %>"><%= i %></a>
        <%
                }
            }
        %>
    </div>

    <%
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) rs.close();
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    %>
</body>
</html>
