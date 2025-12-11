<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>식단 추천</title>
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
            position: relative;
            top: 50px;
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

        /* 게시글 작성 폼 및 게시글 목록 중앙 정렬 */
        .content-container {
            width: 80%; /* 컨텐츠 영역을 전체 너비의 80%로 설정 */
            margin: 50px auto; /* 상단 여백 50px, 가운데 정렬 */
            padding: 20px;
            background-color: #222; /* 배경색을 어두운 색으로 설정 */
            border-radius: 10px;
        }

        h2 {
            text-align: center; /* 제목 중앙 정렬 */
        }

        table {
            width: 100%; /* 테이블 너비를 100%로 설정 */
            margin-top: 20px;
            border-collapse: collapse;
        }

        table, th, td {
            border: 1px solid #fff; /* 흰색 테두리 */
        }

        th, td {
            padding: 10px;
            text-align: center; /* 텍스트 중앙 정렬 */
        }

        input[type="text"], textarea {
            width: 100%; /* 입력 필드 너비를 100%로 설정 */
            padding: 10px;
            margin-top: 10px;
            margin-bottom: 20px;
            border: 1px solid #4CAF50;
            border-radius: 5px;
            background-color: #333;
            color: #fff;
        }

        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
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

    <!-- 네비게이션 메뉴 -->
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

<!-- 식단 선택 텍스트와 폼 중앙 정렬 -->
<h2 style="text-align: center; margin-top: 50px;">식단을 선택하세요</h2> <!-- 텍스트 아래로 내리기 위해 margin-top 추가 -->
<form method="POST" action="mealPlans.jsp" style="text-align: center;"> <!-- 폼을 가운데 정렬 -->
    <input type="radio" name="mealType" value="bulk"> 벌크업
    <input type="radio" name="mealType" value="diet"> 다이어트
    <button type="submit">식단 보기</button>
</form>

<%
    String mealType = request.getParameter("mealType");
    
    if (mealType != null) {
        String url = "jdbc:mariadb://gwedu.org:3306/6team";
        String user = "6team";
        String password = "xodud1234";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            // 데이터베이스 연결
            Class.forName("org.mariadb.jdbc.Driver");
            conn = DriverManager.getConnection(url, user, password);

            // 선택된 식단에 맞는 쿼리 실행
            stmt = conn.createStatement();
            String query = "SELECT * FROM meal_plans WHERE meal_type = '" + mealType + "' LIMIT 10";
            rs = stmt.executeQuery(query);

            // 출력할 식단 데이터가 있을 경우
            if (rs.next()) {
%>
                <h3><%= mealType.equals("bulk") ? "벌크업 식단" : "다이어트 식단" %> 추천</h3>
                <table border="1">
                    <tr>
                        <th>식단 이름</th>
                        <th>설명</th>
                    </tr>
<%
                // 데이터 출력
                do {
%>
                    <tr>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("description") %></td>
                    </tr>
<%
                } while (rs.next());
%>
                </table>
<%
            } else {
%>
                <p>선택하신 식단에 맞는 정보가 없습니다.</p>
<%
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
%>

</body>
</html>
