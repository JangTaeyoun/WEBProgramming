<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>기구 정보</title>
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

        .equipment-list {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            margin-top: 50px;
        }

        .equipment-card {
            background-color: #333;
            width: 250px;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            text-align: center;
            color: #fff;
        }

        .equipment-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            border-radius: 8px;
        }

        .equipment-card h3 {
            margin-top: 15px;
            font-size: 20px;
            color: #4CAF50;
        }

        .equipment-card p {
            margin-top: 10px;
            font-size: 14px;
        }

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

        .logo {
            position: absolute;
            bottom: 10px;
            right: 10px;
            width: 100px;
        }

        /* 버튼 스타일 */
        .btn-youtube {
            margin-top: 10px;
            display: inline-block;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .btn-youtube:hover {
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
        	<a href="show_workout.jsp">운동방법</a>
        	<a href="map.jsp">오시는 길</a>
        	</div>
        </div>
        
        <div class="dropdown">
        <a>커뮤니티</a>
        <div class="dropdown-content">
        	<a href="community.jsp">커뮤니티</a>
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

<!-- 기구 정보 섹션 -->
<div class="equipment-list">
    <!-- 기구 카드 1 -->
    <div class="equipment-card" id="latpulldown">
        <img src="images/latpulldown.jpg" alt="랫풀다운">
        <h3>랫풀다운</h3>
        <p>랫풀다운 기구는 등 근육을 강화하는 데 사용됩니다.</p>
        <a href="https://www.youtube.com/watch?v=hHcdb6q9aaE" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 2 -->
    <div class="equipment-card" id="seatedrow">
        <img src="images/seatedrow.jpg" alt="시티드로우">
        <h3>시티드로우</h3>
        <p>시티드로우 기구는 등과 팔의 근육을 강화하는 데 효과적입니다.</p>
        <a href="https://www.youtube.com/watch?v=DfLrilr3HV0" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 3 -->
    <div class="equipment-card" id="chestpress">
        <img src="images/chestpress.jpg" alt="체스트 프레스">
        <h3>체스트 프레스</h3>
        <p>체스트 프레스는 가슴 근육을 강화하는 대표적인 기구입니다.</p>
        <a href="https://www.youtube.com/watch?v=PX2w-4EVfWc" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>
    
        <!-- 기구 카드 4 -->
    <div class="equipment-card">
        <img src="images/pecdecfly.jpg" alt="펙뎃 플라이">
        <h3>펙뎃 플라이</h3>
        <p>펙뎃 플라이 기구는 가슴 근육을 집중적으로 강화하는 데 사용됩니다. 가슴과 어깨를 함께 운동할 수 있습니다.</p>
        <a href="https://www.youtube.com/watch?v=3OFjsL-YZvs" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>
</div>

<div class="equipment-list">
    <!-- 기구 카드 5 -->
    <div class="equipment-card">
        <img src="images/shoulderpress.jpg" alt="숄더 프레스 머신">
        <h3>숄더 프레스 머신</h3>
        <p>숄더 프레스 머신은 어깨 근육을 강화하는 데 사용됩니다. 어깨 부위를 타겟으로 하는 운동 기구입니다.</p>
        <a href="https://www.youtube.com/watch?v=59dLqB02Hj4" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 6 -->
    <div class="equipment-card">
        <img src="images/facepull.jpg" alt="페이스풀">
        <h3>페이스풀</h3>
        <p>페이스풀 기구는 어깨와 등 상부 근육을 강화하는 데 효과적인 운동 기구입니다.</p>
        <a href="https://www.youtube.com/watch?v=IKlO9cfqqgw" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 7 -->
    <div class="equipment-card">
        <img src="images/legpress.jpg" alt="레그 프레스">
        <h3>레그 프레스</h3>
        <p>레그 프레스는 하체 근육, 특히 대퇴사두근을 강화하는 데 효과적인 기구입니다.</p>
        <a href="https://www.youtube.com/watch?v=cS_J9vfOU78" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 8 -->
    <div class="equipment-card">
        <img src="images/legextension.jpg" alt="레그 익스텐션">
        <h3>레그 익스텐션</h3>
        <p>레그 익스텐션 기구는 허벅지 앞쪽 근육을 강화하는 데 사용됩니다. 하체를 집중적으로 운동할 수 있습니다.</p>
        <a href="https://www.youtube.com/watch?v=BnNSjsXARjc" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>
</div>

<div class="equipment-list">
    <!-- 기구 카드 9 -->
    <div class="equipment-card">
        <img src="images/dumbbellcurl.jpg" alt="덤벨컬 머신">
        <h3>덤벨컬 머신</h3>
        <p>덤벨컬 머신은 팔 근육을 강화하는 데 사용되는 기구입니다. 이 기구는 상체를 집중적으로 강화할 수 있습니다.</p>
        <a href="https://www.youtube.com/watch?v=W9HA_Js-cRA" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 10 -->
    <div class="equipment-card">
        <img src="images/cablepushdown.jpg" alt="케이블 푸시 다운">
        <h3>케이블 푸시 다운</h3>
        <p>케이블 푸시 다운은 팔꿈치와 팔꿈치 아래의 근육을 강화하는 기구입니다.</p>
        <a href="https://www.youtube.com/watch?v=sSFMoI9aduA" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 11 -->
    <div class="equipment-card">
        <img src="images/treadmill.jpg" alt="런닝머신">
        <h3>런닝머신</h3>
        <p>러닝머신은 유산소 운동을 위한 대표적인 기구입니다. 달리기나 걷기를 통해 체지방을 감소시키고 심장 건강을 증진할 수 있습니다.</p>
        <a href="https://www.youtube.com/watch?v=dxnS7RgcsCg" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>

    <!-- 기구 카드 12 -->
    <div class="equipment-card">
        <img src="images/stairmaster.jpg" alt="천국의 계단">
        <h3>천국의 계단</h3>
        <p>천국의 계단 기구는 유산소 운동과 하체 근력 강화에 효과적입니다. 체지방을 태우는 데 유용합니다.</p>
        <a href="https://www.youtube.com/watch?v=iRfeov-7KeQ" target="_blank" class="btn-youtube">YouTube에서 보기</a>
    </div>
</div>

</body>
</html>
