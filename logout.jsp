<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>추후에 선정</title>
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
</head>
<body>

<!-- 오른쪽 상단 로그인/회원가입 -->
<div class="login-signup">
    <a href="login.jsp">로그인</a>
    <a href="signup.jsp">회원가입</a>
</div>

<!-- 중앙 상단 제목과 메뉴 -->
<div class="header">
    <div class="title">추후에 선정</div>

 <!-- 네비게이션 메뉴 -->
    <div class="nav">     
        <div class="dropdown">
        <a href="#">매칭</a>
        <div class="dropdown-content">
        	<a href="#">보낸 요청</a>
        	<a href="#">받은 요청</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a href="#">헬스장 정보</a>
        <div class="dropdown-content">
        	<a href="#">기구 정보</a>
        	<a href="#">오시는 길</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a href="#">커뮤니티</a>
        <div class="dropdown-content">
        	<a href="community.jsp">커뮤니티</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a href="#">마이페이지</a>
        <div class="dropdown-content">
        	<a href="#">내 정보</a>
        	<a href="#">정보 수정</a>
        	</div>
        </div>
    </div>
</div>

</body>
</html>
