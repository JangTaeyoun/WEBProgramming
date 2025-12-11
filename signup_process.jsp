<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, org.mindrot.jbcrypt.BCrypt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원 가입 결과</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #000;
            color: #fff;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .result-container {
            background-color: rgba(255, 255, 255, 0.1);
            padding: 40px;
            border-radius: 10px;
            text-align: center;
        }
        .success {
            color: #4CAF50;
            font-size: 24px;
            margin-bottom: 20px;
        }
        .failure {
            color: #f44336;
            font-size: 24px;
            margin-bottom: 20px;
        }
        a {
            color: #4CAF50;
            text-decoration: none;
            font-size: 18px;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
    <script type="text/javascript">
        function showAlert(message) {
            alert(message);
            window.history.back();
        }
    </script>
</head>
<body>

<div class="result-container">
<%
    // 폼에서 전송된 데이터 가져오기
    String p_name = request.getParameter("p_name");
    String p_id = request.getParameter("p_id");
    String p_pw = request.getParameter("p_pw");
    String p_nickname = request.getParameter("p_nickname");
    String gender = request.getParameter("gender");
    String p_age = request.getParameter("p_age");
    String height = request.getParameter("height");
    String weight = request.getParameter("weight");

    // 입력값 검증 (서버 측)
    boolean valid = true;
    String errorMessage = "";

    if (p_name == null || p_name.trim().length() < 1 || p_name.trim().length() > 6) {
        valid = false;
        errorMessage += "이름을 1~6자 이내로 입력해 주세요.\n";
    }
    if (p_id == null || p_id.trim().length() < 4 || p_id.trim().length() > 16) {
        valid = false;
        errorMessage += "아이디는 4~16자 이내로 입력해 주세요.\n";
    }
    if (p_pw == null || p_pw.trim().length() < 8) {
        valid = false;
        errorMessage += "비밀번호는 8자 이상으로 입력해 주세요.\n";
    }
    if (p_nickname == null || p_nickname.trim().length() < 4 || p_nickname.trim().length() > 16) {
        valid = false;
        errorMessage += "닉네임은 4~16자 이내로 입력해 주세요.\n";
    }
    if (gender == null || gender.trim().isEmpty()) {
        valid = false;
        errorMessage += "성별을 선택해 주세요.\n";
    }
    if (p_age == null || p_age.trim().isEmpty()) {
        valid = false;
        errorMessage += "나이를 입력해 주세요.\n";
    } else {
        try {
            int age = Integer.parseInt(p_age.trim());
            if (age < 0 || age > 150) {
                valid = false;
                errorMessage += "유효한 나이를 입력해 주세요.\n";
            }
        } catch (NumberFormatException e) {
            valid = false;
            errorMessage += "나이는 숫자로 입력해 주세요.\n";
        }
    }
    // 키 검증
    if (height == null || height.trim().isEmpty()) {
        valid = false;
        errorMessage += "키를 입력해 주세요.\n";
    } else {
        try {
            int h = Integer.parseInt(height.trim());
            if (h < 100 || h > 250) {
                valid = false;
                errorMessage += "키는 100~250 사이의 숫자로 입력해 주세요.\n";
            }
        } catch (NumberFormatException e) {
            valid = false;
            errorMessage += "키는 숫자로 입력해 주세요.\n";
        }
    }
    // 몸무게 검증
    if (weight == null || weight.trim().isEmpty()) {
        valid = false;
        errorMessage += "몸무게를 입력해 주세요.\n";
    } else {
        try {
            int w = Integer.parseInt(weight.trim());
            if (w < 30 || w > 200) {
                valid = false;
                errorMessage += "몸무게는 30~200 사이의 숫자로 입력해 주세요.\n";
            }
        } catch (NumberFormatException e) {
            valid = false;
            errorMessage += "몸무게는 숫자로 입력해 주세요.\n";
        }
    }

    if (!valid) {
%>
        <script type="text/javascript">
            showAlert("<%= errorMessage.replace("\n", "\\n") %>");
        </script>
<%
        return;
    }

    // 비밀번호 해시 처리 (BCrypt)
    String hashedPw = BCrypt.hashpw(p_pw, BCrypt.gensalt());

    // 데이터베이스 연결 정보
    String driverName = "org.mariadb.jdbc.Driver";
    String url = "jdbc:mariadb://gwedu.org:3306/6team";
    String dbUsername = "6team";
    String dbPassword = "xodud1234";
    Connection conn = null;
    PreparedStatement pstmt = null;

    try {
        // 드라이버 로드
        Class.forName(driverName);
        // 연결
        conn = DriverManager.getConnection(url, dbUsername, dbPassword);

        // 중복 아이디 확인
        String checkSql = "SELECT id FROM member WHERE id = ?";
        pstmt = conn.prepareStatement(checkSql);
        pstmt.setString(1, p_id.trim());
        ResultSet rs = pstmt.executeQuery();
        if (rs.next()) {
            // 아이디 중복
            rs.close();
            pstmt.close();
%>
            <script type="text/javascript">
                showAlert("이미 사용 중인 아이디입니다.");
            </script>
<%
        } else {
            rs.close();
            pstmt.close();

            // 회원 정보 삽입
            String insertSql = "INSERT INTO member (id, passwd, nickname, `name`, gender, height, weight, age) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(insertSql);
            pstmt.setString(1, p_id.trim());
            pstmt.setString(2, hashedPw); // 해시된 비밀번호 저장
            pstmt.setString(3, p_nickname.trim());
            pstmt.setString(4, p_name.trim());
            pstmt.setString(5, gender.trim());
            pstmt.setInt(6, Integer.parseInt(height.trim())); // 키 저장
            pstmt.setInt(7, Integer.parseInt(weight.trim())); // 몸무게 저장
            pstmt.setInt(8, Integer.parseInt(p_age.trim())); // 나이 저장

            int count = pstmt.executeUpdate();

            if (count == 1) {
%>
                <script type="text/javascript">
                    alert("회원 가입에 성공했습니다!");
                    window.location.href = "login.jsp";
                </script>
<%
            } else {
%>
                <script type="text/javascript">
                    showAlert("회원 가입에 실패했습니다. 다시 시도해 주세요.");
                </script>
<%
            }
        }
    } catch (SQLIntegrityConstraintViolationException e) {
%>
        <script type="text/javascript">
            showAlert("이미 사용 중인 아이디입니다. 다른 아이디를 선택해 주세요.");
        </script>
<%
        e.printStackTrace();
    } catch (Exception e) {
%>
        <script type="text/javascript">
            showAlert("오류가 발생했습니다. 다시 시도해 주세요.");
        </script>
<%
        e.printStackTrace();
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
        if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
    }
%>
</div>

</body>
</html>
