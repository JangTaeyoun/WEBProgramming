<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>로그인</title>
    
    <style>
        /* 페이지 전체 스타일 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000; /* 전체 배경색을 검정색으로 설정 */
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* 화면 전체 높이 사용 */
            flex-direction: column; /* 상단 제목과 폼을 세로로 정렬 */
        }
        
        /* 제목 스타일 */
        .title {
            font-size: 50px; 
            font-weight: bold;
            color: #fff; /* 흰색 */
            margin-bottom: 20px;
            text-decoration: none;
            cursor: pointer;
        }

        /* 폼 컨테이너 스타일 */
        .form-container {
            background-color: #000; /* 컨테이너 배경색을 검정색으로 설정 */
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.1);
            border: 1px solid #333; /* 컨테이너 구분을 위한 테두리 추가 */
            width: 400px;
            text-align: center;
        }
        
        /* 폼 제목 스타일 */
        .form-title {
            font-size: 36px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #fff; /* 색상을 초록색에서 하얀색으로 변경 */
        }
        
        /* 입력 필드 스타일 */
        input[type="text"], input[type="password"], select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #555;
            border-radius: 5px;
            background-color: #333;
            color: #fff;
        }
        
        input[type="text"]:focus, input[type="password"]:focus, select:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 5px #4CAF50;
        }
        
        /* 제출 버튼 스타일 */
        .submit-btn, .signup-btn {
            background-color: #4CAF50; /* 초록색 */
            color: #fff;
            border: none;
            padding: 10px 20px;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
            width: 48%; /* 두 버튼이 나란히 배치되도록 너비 조정 */
            transition: background-color 0.3s;
        }
        
        .submit-btn:hover, .signup-btn:hover {
            background-color: #45a049;
        }
        
        /* 버튼 컨테이너 스타일 */
        .button-container {
            display: flex;
            justify-content: space-between;
        }
        
        /* 반응형 디자인 */
        @media (max-width: 600px) {
            .form-container {
                width: 90%;
                padding: 20px;
            }

            .form-title {
                font-size: 28px;
            }

            input[type="text"], input[type="password"], select, .submit-btn, .signup-btn {
                font-size: 14px;
                padding: 8px;
            }

            .submit-btn, .signup-btn {
                width: 100%;
                margin-top: 10px;
            }

            .button-container {
                flex-direction: column;
                align-items: center;
            }
        }
    </style>

	<script>
        function checkFun() {
            var form = document.loginForm;
            
            // 아이디 유효성 검사 (4~16자)
            if (form.p_id.value.length < 4 || form.p_id.value.length > 16) {
                alert("아이디를 4자 이상 16자 이하로 입력해 주세요.");
                form.p_id.focus();
                return false;
            }

            // 비밀번호 길이 검사 (8자 이상)
            if (form.p_pw.value.length < 8) {
                alert("비밀번호를 8자 이상으로 입력해 주세요.");
                form.p_pw.focus();
                return false;
            }

            return true;
        }
    </script>
</head>
<body>

    <!-- 상단 메인 페이지 이름 -->
    <a href="main.jsp" class="title">헬트너</a>
    
    <div class="form-container">
        <div class="form-title">로그인</div>
        
        <form name="loginForm" action="login_process.jsp" method="post" onsubmit="return checkFun()">
            
            <!-- 아이디 필드 -->
            <label for="p_id">아이디:</label>
            <input type="text" name="p_id" id="p_id" size="16" placeholder="아이디 입력"><br>
            
            <!-- 비밀번호 필드 -->
            <label for="p_pw">비밀번호:</label>
            <input type="password" name="p_pw" id="p_pw" size="16" placeholder="비밀번호 입력"><br>
                 
            <!-- 버튼 컨테이너 -->
            <div class="button-container">
                <input type="submit" class="submit-btn" value="로그인하기">
                <input type="button" class="signup-btn" value="회원가입" onclick="window.location.href='signup.jsp'">
            </div>
        </form>
    </div>
</body>
</html>
