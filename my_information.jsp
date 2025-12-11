<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*, java.util.*" %>
<%
    // 세션에서 userId 가져오기
    String userId = (String) session.getAttribute("userId");

    if (userId == null) {
        // 로그인되지 않은 경우, 로그인 페이지로 리디렉션
        out.println("<script type=\"text/javascript\">");
        out.println("alert('로그인 후 이용해 주세요');");
        out.println("window.location.href = 'login.jsp';");
        out.println("</script>");
    } else {
        // 로그인된 사용자 정보를 DB에서 가져오기
        String driverName = "org.mariadb.jdbc.Driver";
        String url = "jdbc:mariadb://gwedu.org:3306/6team";
        String dbUsername = "6team";
        String dbPassword = "xodud1234";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            Class.forName(driverName);
            conn = DriverManager.getConnection(url, dbUsername, dbPassword);
            String query = "SELECT name, nickname, height, weight, age FROM member WHERE id = ?";
            pstmt = conn.prepareStatement(query);
            pstmt.setString(1, userId);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name");
                String nickname = rs.getString("nickname");
                String height = rs.getString("height");
                String weight = rs.getString("weight");
                String age = rs.getString("age");
%>

<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>내 정보</title>
    <style>
        /* 페이지 전체 스타일 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000; /* 전체 배경색을 검정색으로 설정 */
            color: #fff;
        }

        /* 로그인/로그아웃 오른쪽 상단 스타일 */
        .logout {
            position: absolute;
            top: 10px;
            right: 20px;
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
            margin: 0;
            cursor: pointer;
            text-decoration: none; /* 밑줄 제거 */
        }

        /* 내 정보 컨테이너 */
        .container {
            width: 80%;
            max-width: 600px;
            margin: 60px auto;
            background-color: #000; /* 컨테이너 배경색을 검정색으로 설정 */
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(255,255,255,0.1);
            border: 1px solid #333; /* 컨테이너 구분을 위한 테두리 추가 */
        }

        .settings-form {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .settings-form div {
            display: flex;
            flex-direction: column;
        }

        .settings-form label {
            margin-bottom: 5px;
            font-weight: bold;
            color: #fff;
        }

        .settings-form input, .settings-form select {
            padding: 10px;
            border: 1px solid #555;
            border-radius: 5px;
            background-color: #333;
            color: #fff;
        }

        .settings-form input:focus, .settings-form select:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 5px #4CAF50;
        }

        .settings-form input[readonly], .settings-form select[disabled] {
            background-color: #555;
            border: 1px solid #777;
            color: #fff;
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

        /* 버튼 섹션 스타일 */
        .button-section {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
        }

        .button-section button {
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s;
        }

        /* 수정하기 및 저장하기 버튼 동일한 스타일 */
        .edit-save-button {
            background-color: #4CAF50; /* 초록색 */
            color: #fff;
        }

        .edit-save-button:hover {
            background-color: #45a049;
        }


        /* 돌아가기 버튼 스타일 */
        .back-button {
            background-color: #4CAF50; /* 파란색 */
            color: #fff;
        }

        .back-button:hover {
            background-color: #4CAF50;
        }

        /* 반응형 디자인 */
        @media (max-width: 600px) {
            .container {
                width: 90%;
                padding: 20px;
            }

            .title {
                font-size: 30px;
            }

            .settings-form label, .settings-form input, .settings-form select {
                font-size: 14px;
            }

            .button-section button {
                font-size: 14px;
                padding: 8px 16px;
            }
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

    <!-- 내 정보 컨테이너 -->
    <div class="container">
        <!-- 설정 섹션 -->
        <form class="settings-form" action="update_info.jsp" method="post">
            <!-- 아이디 필드 -->
            <div>
                <label for="userId">아이디:</label>
                <input type="text" id="userId" name="userId" value="<%= userId %>" readonly>
            </div>

            <!-- 이름 필드 -->
            <div>
                <label for="name">이름:</label>
                <input type="text" id="name" name="name" value="<%= name %>" readonly>
            </div>

            <!-- 닉네임 필드 -->
            <div>
                <label for="nickname">닉네임:</label>
                <input type="text" id="nickname" name="nickname" value="<%= nickname %>" required>
            </div>

            <!-- 키 필드 -->
            <div>
                <label for="height">키:</label>
                <input type="text" id="height" name="height" value="<%= height %>" required>
            </div>

            <!-- 몸무게 필드 -->
            <div>
                <label for="weight">몸무게:</label>
                <input type="text" id="weight" name="weight" value="<%= weight %>" required>
            </div>

            <!-- 나이 필드 -->
            <div>
                <label for="age">나이:</label>
                <input type="text" id="age" name="age" value="<%= age %>" required>
            </div>

            <!-- 버튼 섹션 -->
            <div class="button-section">
                <button type="submit" class="edit-save-button">수정하기</button>
                <button type="button" class="back-button" onclick="window.location.href='login_main.jsp';">홈으로 돌아가기</button>
            </div>
        </form>
    </div>

</body>
</html>

<%
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch(SQLException ignore) {}
            if (pstmt != null) try { pstmt.close(); } catch(SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch(SQLException ignore) {}
        }
    }
%>

</body>
</html>
