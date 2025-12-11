<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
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

<!-- 오른쪽 상단 로그아웃 -->
<div class="logout">
    <a href="main.jsp">로그아웃</a>
</div>

<!-- 중앙 상단 제목과 메뉴 -->
<div class="header">
    <!-- 제목 클릭 시 login_main.jsp로 이동 -->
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

    <meta charset="UTF-8">
    <title>순천시 중앙로 255 위치</title>
    <style>
        /* 맵을 표시할 div의 크기를 설정 */
        #map {
            height: 400px; /* 원하는 높이로 조정 가능 */
            width: 50%;    /* 가로 폭을 100%로 설정 */
        }
        /* 페이지 중앙 정렬을 위한 스타일 */
        body {
            display: flex;
            flex-direction: column;
            align-items: center;
            font-family: Arial, sans-serif;
        }
        h3 {
            margin-top: 50px; /* 제목을 아래로 내림 */
            font-size: 20px; /* 제목 크기 조정 */
            text-align: center; /* 중앙 정렬 */
        }
    </style>
    <!-- Google Maps JavaScript API 스크립트 로드 -->
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyAsADKtGVOX0P-3-6qyaaQ6zLk3213heto&callback=initMap" 
            async defer></script>
    <script>
        // 맵 초기화 함수
        function initMap() {
            // Geocoder 객체 생성
            var geocoder = new google.maps.Geocoder();
            // 검색할 주소
            var address = '전라남도 순천시 중앙로 255';

            // 주소를 지리적 좌표로 변환
            geocoder.geocode( { 'address': address }, function(results, status) {
                if (status === 'OK') {
                    // 맵 옵션 설정
                    var mapOptions = {
                        zoom: 15, // 줌 레벨
                        center: results[0].geometry.location // 변환된 좌표로 중심 설정
                    };
                    // 맵 생성
                    var map = new google.maps.Map(document.getElementById('map'), mapOptions);

                    // 마커 생성 및 맵에 표시
                    var marker = new google.maps.Marker({
                        map: map,
                        position: results[0].geometry.location
                    });

                    // 인포윈도우(선택 사항)
                    var infowindow = new google.maps.InfoWindow({
                        content: '<strong>순천시 중앙로 255</strong>'
                    });

                    // 마커 클릭 시 인포윈도우 표시
                    marker.addListener('click', function() {
                        infowindow.open(map, marker);
                    });
                } else {
                    // 지오코딩 실패 시 경고 메시지 표시
                    alert('지오코딩 실패: ' + status);
                }
            });
        }
    </script>
</head>
<body>
    <h3>순천시 중앙로 255 </h3>
    <div id="map"></div>
</body>
</html>
