<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>커뮤니티</title>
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
            text-decoration: none;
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
<%
    // JDBC 연결 정보
    String url = "jdbc:mariadb://gwedu.org:3306/6team";
    String user = "6team";
    String password = "xodud1234";
    Connection con = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    String action = request.getParameter("action"); // action 파라미터로 처리할 작업 결정
    String postId = request.getParameter("postId");
    String title = request.getParameter("title");
    String content = request.getParameter("content");

    try {
        // MariaDB JDBC 드라이버 로드
        Class.forName("org.mariadb.jdbc.Driver");
        con = DriverManager.getConnection(url, user, password);

        // 게시글 목록 조회
        if (action == null || "list".equals(action)) {
            String sql = "SELECT * FROM posts ORDER BY created_at DESC";
            stmt = con.prepareStatement(sql);
            rs = stmt.executeQuery();

            out.println("<div class='content-container'>");
            out.println("<h2>게시글 목록</h2>");
            out.println("<table>");
            out.println("<tr><th>제목</th><th>내용</th><th>작성일</th><th>수정</th><th>삭제</th></tr>");

            while (rs.next()) {
                int id = rs.getInt("id"); // id 컬럼으로 수정
                String postTitle = rs.getString("title");
                String postContent = rs.getString("content");
                java.sql.Date createdAt = rs.getDate("created_at"); // java.sql.Date 사용

                out.println("<tr>");
                out.println("<td>" + postTitle + "</td>");
                out.println("<td>" + postContent + "</td>");
                out.println("<td>" + createdAt + "</td>");
                out.println("<td><a href='community.jsp?action=edit&postId=" + id + "'>수정</a></td>");
                out.println("<td><a href='community.jsp?action=delete&postId=" + id + "'>삭제</a></td>");
                out.println("</tr>");
            }
            out.println("</table>");
            out.println("</div>");
        }

        // 게시글 작성 처리
        if ("create".equals(action)) {
            String sql = "INSERT INTO posts (title, content, created_at) VALUES (?, ?, NOW())";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, title);
            stmt.setString(2, content);
            stmt.executeUpdate();
            out.println("<script>alert('게시글이 작성되었습니다.'); window.location.href='community.jsp';</script>");
        }

        // 게시글 수정 처리
        if ("edit".equals(action)) {
            String sql = "SELECT * FROM posts WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(postId));
            rs = stmt.executeQuery();

            if (rs.next()) {
                String postTitle = rs.getString("title");
                String postContent = rs.getString("content");

                // 수정 폼 출력
                out.println("<div class='content-container'>");
                out.println("<h2>게시글 수정</h2>");
                out.println("<form action='community.jsp?action=update' method='post'>");
                out.println("<input type='hidden' name='postId' value='" + postId + "'>");
                out.println("제목: <input type='text' name='title' value='" + postTitle + "' required><br>");
                out.println("내용: <textarea name='content' required>" + postContent + "</textarea><br>");
                out.println("<input type='submit' value='수정 완료'>");
                out.println("</form>");
                out.println("</div>");
            }
        }

        // 게시글 수정 완료 처리
        if ("update".equals(action)) {
            String sql = "UPDATE posts SET title = ?, content = ? WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, title);
            stmt.setString(2, content);
            stmt.setInt(3, Integer.parseInt(postId));
            stmt.executeUpdate();
            out.println("<script>alert('게시글이 수정되었습니다.'); window.location.href='community.jsp';</script>");
        }

        // 게시글 삭제 처리
        if ("delete".equals(action)) {
            String sql = "DELETE FROM posts WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, Integer.parseInt(postId));
            stmt.executeUpdate();
            out.println("<script>alert('게시글이 삭제되었습니다.'); window.location.href='community.jsp';</script>");
        }
    } catch (Exception e) {
        e.printStackTrace();
        out.println("<h3>에러가 발생했습니다: " + e.getMessage() + "</h3>");
    } finally {
        try {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (con != null) con.close();
        } catch (SQLException se) {
            se.printStackTrace();
        }
    }
%>

<!-- 게시글 작성 폼 -->
<div class="content-container">
    <h2>게시글 작성</h2>
    <form action="community.jsp?action=create" method="post">
        제목: <input type="text" name="title" required><br>
        내용: <textarea name="content" required></textarea><br>
        <input type="submit" value="작성">
    </form>
</div>
</body>
</html>
