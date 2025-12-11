<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원 가입</title>
    <style>
        /* 스타일 그대로 유지 */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 110vh;
        }
        .form-container {
            background-color: rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.5);
            width: 400px;
            text-align: center;
        }
        .form-title {
            font-size: 36px;
            font-weight: bold;
            margin-bottom: 20px;
            color: #4CAF50;
        }
        input[type="text"], input[type="password"], select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: none;
            border-radius: 5px;
        }
        .gender-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin: 10px 0;
        }
        .submit-btn {
            background-color: #4CAF50;
            color: #fff;
            border: none;
            padding: 10px 20px;
            font-size: 18px;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
            width: 100%;
            transition: background-color 0.3s;
        }
        .submit-btn:hover {
            background-color: #45a049;
        }
    </style>
    <script type="text/javascript">
        function checkFun() {
            var form = document.signupForm;

            // 이름 유효성 검사 (1~6자)
            if (form.p_name.value.length < 1 || form.p_name.value.length > 6) {
                alert("이름은 1자에서 6자 이내로 입력해야 합니다.");
                form.p_name.focus();
                return false;
            }

            // 나이 유효성 검사 (0~150)
            if (form.p_age.value.trim() === "") {
                alert("나이를 입력해 주세요.");
                form.p_age.focus();
                return false;
            }
            var age = parseInt(form.p_age.value, 10);
            if (isNaN(age) || age < 0 || age > 150) {
                alert("유효한 나이를 입력해 주세요.");
                form.p_age.focus();
                return false;
            }

            // 아이디 유효성 검사 (4~16자)
            if (form.p_id.value.length < 4 || form.p_id.value.length > 16) {
                alert("아이디는 4~16자 이내로 입력해야 합니다.");
                form.p_id.focus();
                return false;
            }

            // 비밀번호 길이 검사 (8자 이상)
            if (form.p_pw.value.length < 8) {
                alert("비밀번호는 8자 이상으로 입력해야 합니다.");
                form.p_pw.focus();
                return false;
            }

            // 닉네임 유효성 검사 (4~16자)
            if (form.p_nickname.value.length < 4 || form.p_nickname.value.length > 16) {
                alert("닉네임은 4~16자 이내로 입력해야 합니다.");
                form.p_nickname.focus();
                return false;
            }

            // 성별 선택 검사
            if (!form.gender.value) {
                alert("성별을 선택해 주세요.");
                return false;
            }

            // 키 입력 검사
            if (form.height.value.trim() === "") {
                alert("키를 입력해 주세요.");
                form.height.focus();
                return false;
            }
            var height = parseInt(form.height.value.trim());
            if (isNaN(height) || height < 100 || height > 250) {
                alert("키는 100~250 사이의 숫자로 입력해 주세요.");
                form.height.focus();
                return false;
            }

            // 몸무게 입력 검사
            if (form.weight.value.trim() === "") {
                alert("몸무게를 입력해 주세요.");
                form.weight.focus();
                return false;
            }
            var weight = parseInt(form.weight.value.trim());
            if (isNaN(weight) || weight < 30 || weight > 200) {
                alert("몸무게는 30~200 사이의 숫자로 입력해 주세요.");
                form.weight.focus();
                return false;
            }

            return true;
        }
    </script>
</head>
<body>

<div class="form-container">
    <div class="form-title">회원 가입</div>
    
    <form name="signupForm" action="signup_process.jsp" method="post" onsubmit="return checkFun()">
        이름:<br>
        <input type="text" name="p_name"><br><br>
        
        나이:<br>
        <input type="text" name="p_age"><br><br>
        
        아이디:<br>
        <input type="text" name="p_id"><br><br>
        
        비밀번호:<br>
        <input type="password" name="p_pw"><br><br>
        
        닉네임:<br>
        <input type="text" name="p_nickname"><br><br>
        
        성별:<br>
        <div class="gender-container">
            <label><input type="radio" name="gender" value="남성"> 남</label>
            <label><input type="radio" name="gender" value="여성"> 여</label>
        </div><br>
        
        키 (cm):<br>
        <input type="text" name="height" placeholder="숫자로 입력 (예: 170)"><br><br>
        
        몸무게 (kg):<br>
        <input type="text" name="weight" placeholder="숫자로 입력 (예: 70)"><br><br>
        
        <input type="submit" class="submit-btn" value="가입하기"><br><br>
        <input type="button" class="submit-btn" value="홈으로 돌아가기" onclick="window.location.href='main.jsp'">
    </form>
</div>

</body>
</html>
