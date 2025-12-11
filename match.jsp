<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원 매칭</title>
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

        /* 로그인/회원가입 오른쪽 상단 스타일 */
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

        /* 네비게이션 메뉴 스타일 */
        .nav {
            display: flex;
            justify-content: center;
            padding: 10px;
        }

        .nav .dropdown {
            position: relative;
            margin: 0 20px;
        }

        .nav a {
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            display: block;
            font-size: 18px;
        }

        .nav a:hover {
            background-color: #4CAF50;
            color: white;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            min-width: 160px;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
            z-index: 1;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .dropdown-content a {
            color: white;
            padding: 12px 16px;
            text-decoration: none;
        }

        .dropdown-content a:hover {
            background-color: #4CAF50;
        }

        /* 매칭 폼 스타일 */
        .match-form {
            margin-top: 30px;
            text-align: center;
        }

        .match-form div {
            margin: 10px 0;
        }

        .match-form label {
            display: block;
            margin-bottom: 5px;
            color: #fff;
        }

        .match-form select {
            width: 200px; /* 동일한 너비 적용 */
            padding: 10px;
            font-size: 16px;
            margin: 10px 0;
            display: block;
            margin-left: auto;
            margin-right: auto;
            background-color: #333;
            color: #fff;
            border: none;
            border-radius: 5px;
        }

        .match-form button {
            background-color: #4CAF50;
            border: none;
            color: white;
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .match-form button:hover {
            background-color: #45a049;
        }

        /* 각 필드를 수직 정렬 */
        .match-form div {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .match-form label {
            margin-bottom: 5px;
        }
    </style>
</head>
<body>

<!-- 오른쪽 상단 로그아웃 -->
<div class="logout">
    <a href="logout.jsp">로그아웃</a>
</div>

<!-- 중앙 상단 제목 -->
<div class="header">
    <a href="login_main.jsp" class="title">헬트너</a>
</div>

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

<!-- 회원 매칭 폼 -->
<div class="match-form">
    <h2>회원 검색 및 매칭</h2>
    <form action="member_search.jsp" method="GET">
        <!-- 성별 선택 -->
        <div>
            <label for="gender">성별:</label>
            <select name="gender" id="gender" required>
                <option value="">==선택==</option>
                <option value="남성">남성</option>
                <option value="여성">여성</option>
            </select>
        </div>

        <!-- 나이 선택 -->
        <div>
            <label for="age">나이대:</label>
            <select id="age" name="age" required>
                <option value="">==선택==</option>
                <option value="10대">10대</option>
                <option value="20대">20대</option>
                <option value="30대">30대</option>
                <option value="40대">40대</option>
                <option value="50대">50대</option>
                <option value="60대">60대</option>
                <option value="70대">70대</option>
                <option value="80대">80대</option>
            </select>
        </div>

        <!-- 키 선택 -->
        <div>
            <label for="height">키 (cm):</label>
            <select id="height" name="height" required>
                <option value="choice">==선택==</option>
                <option value="130~134">130~134</option>
                <option value="135~140">135~140</option>
                <option value="141~145">141~145</option>
                <option value="146~150">146~150</option>
                <option value="151~155">151~155</option>
                <option value="156~160">156~160</option>
                <option value="161~165">161~165</option>
                <option value="166~170">166~170</option>
                <option value="171~175">171~175</option>
                <option value="176~180">176~180</option>
                <option value="181~185">181~185</option>
                <option value="186~190">186~190</option>
                <option value="191~195">191~195</option>
                <option value="196~200">196~200</option>
            </select>
        </div>

        <!-- 몸무게 선택 -->
        <div>
            <label for="weight">몸무게 (kg):</label>
            <select id="weight" name="weight" required>
                <option value="choice">==선택==</option>
                <option value="40~45">40~45</option>
                <option value="45~50">45~50</option>
                <option value="51~55">51~55</option>
                <option value="56~60">56~60</option>
                <option value="61~65">61~65</option>
                <option value="66~70">66~70</option>
                <option value="71~75">71~75</option>
                <option value="76~80">76~80</option>
                <option value="81~85">81~85</option>
                <option value="86~90">86~90</option>
                <option value="91~95">91~95</option>
                <option value="96~100">96~100</option>
                <option value="101~105">101~105</option>
                <option value="106~110">106~110</option>
                <option value="111~115">111~115</option>
                <option value="116~120">116~120</option>
                <option value="121~125">121~125</option>
                <option value="126~130">126~130</option>
            </select>
        </div>

        <br><br>
        <button type="submit">회원 검색</button>
    </form>
</div>

</body>
</html>
