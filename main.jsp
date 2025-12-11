<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>헬트너</title>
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
        
        
        /* 로그인/회원가입 오른쪽 상단 스타일 */
        .login-signup {
            position: absolute;
            top: 5px;
            right: 25px;
            display: flex;
            gap: 15px;
            font-size: 18px;
        }

        .login-signup a {
            color: #fff;
            text-decoration: none;
            padding: 8px 15px;
            border-radius: 5px;
            transition: background-color 0.3s, color 0.3s;
        }

        .login-signup a:hover {
            background-color: #4CAF50;
            color: white;
        }
    </style>
    
    <script>
        // 로그인 여부를 가정하여 세션 스토리지에 저장
        function simulateLogin() {
            sessionStorage.setItem("isLoggedIn", "true"); // 로그인 상태 설정
        }

        // 로그아웃 시 로그인 상태 제거
        function simulateLogout() {
            sessionStorage.removeItem("isLoggedIn"); // 로그아웃 상태 설정
        }

        // 로그인 확인 함수
        function checkLogin(event) {
            const isLoggedIn = sessionStorage.getItem("isLoggedIn");
            if (!isLoggedIn) { // 로그인이 되어 있지 않다면
                event.preventDefault(); // 링크 이동 중단
                alert("로그인 후 이용하세요.");
            }
        }
    </script>
</head>

<body>

<!-- 오른쪽 상단 로그인/회원가입 -->
<div class="login-signup">
    <a href="login.jsp">로그인</a>
    <a href="signup.jsp">회원가입</a>
</div>

<!-- 중앙 상단 제목과 메뉴 -->
<div class="header">
     <a href="main.jsp" class="title">헬트너</a>

 <!-- 네비게이션 메뉴 -->
    <div class="nav">     
        <div class="dropdown">
        <a href="match.jsp" onclick="checkLogin(event)">매칭</a>
        </div>
        
        <div class="dropdown">
        <a>헬스장 정보</a>
        <div class="dropdown-content">
        	<a href="mechine_information.jsp" onclick="checkLogin(event)">기구 정보</a>
        	<a href="show_workout.jsp" onclick="checkLogin(event)">운동 방법</a>
        	<a href="map.jsp">오시는 길</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a>커뮤니티</a>
        <div class="dropdown-content">
        	<a href="community.jsp"	onclick="checkLogin(event)">게시판</a>
        	<a href="mealPlans.jsp"	onclick="checkLogin(event)">식단 추천</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a>마이페이지</a>
        <div class="dropdown-content">
        	<a href="my_information.jsp"	onclick="checkLogin(event)">내 정보</a>
        	<a href="matching_history.jsp"	onclick="checkLogin(event)">매칭 내역</a>
        	</div>
        </div>
    </div>
</div>

</body>
</html>
