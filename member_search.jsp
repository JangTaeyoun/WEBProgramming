<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, org.mindrot.jbcrypt.BCrypt" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>회원 검색 결과</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #000;
            color: #fff;
        }

        .container {
            padding: 20px;
            max-width: 800px;
            margin: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
        }

        table, th, td {
            border: 1px solid #fff;
        }

        th, td {
            padding: 10px;
            text-align: center;
        }

        th {
            background-color: #4CAF50;
            color: white;
        }

        .action-button {
            padding: 5px 10px;
            background-color: #007BFF; /* 기본 버튼 색상 */
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
        }

        .action-button:hover {
            background-color: #0056b3; /* 호버 시 색상 변경 */
        }

        /* 새로운 초록색 버튼 스타일 */
        .green-button {
            padding: 10px 20px;
            background-color: #4CAF50; /* 초록색 배경 */
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            margin: 10px; /* 버튼 간격 조절 */
            font-size: 16px; /* 버튼 글자 크기 */
        }

        .green-button:hover {
            background-color: #45a049; /* 호버 시 색상 변경 */
        }

        /* 네비게이션 버튼 컨테이너 스타일 */
        .navigation-buttons {
            margin-top: 20px;
            text-align: center;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>회원 검색 결과</h2>
    <table>
        <thead>
            <tr>
                <th>이름</th>
                <th>성별</th>
                <th>키 (cm)</th>
                <th>몸무게 (kg)</th>
                <th>나이</th>
                <th>신청하기</th>
            </tr>
        </thead>
        <tbody>
            <%
                String driverName = "org.mariadb.jdbc.Driver";
                String url = "jdbc:mariadb://gwedu.org:3306/6team";
                String dbUsername = "6team";
                String dbPassword = "xodud1234";

                String gender = request.getParameter("gender");
                String ageInput = request.getParameter("age");
                String heightInput = request.getParameter("height");
                String weightInput = request.getParameter("weight");

                Connection conn = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;

                int ageMin = 0, ageMax = 0;
                int heightMin = 0, heightMax = 0;
                int weightMin = 0, weightMax = 0;

                try {
                    if (ageInput != null && !ageInput.isEmpty()) {
                        if (ageInput.matches("\\d+대")) {
                            int ageBase = Integer.parseInt(ageInput.replaceAll("\\D", ""));
                            ageMin = ageBase;
                            ageMax = ageBase + 9;
                        } else if (ageInput.matches("\\d+")) {
                            ageMin = ageMax = Integer.parseInt(ageInput);
                        }
                    }

                    if (heightInput != null && heightInput.contains("~")) {
                        String[] heightRange = heightInput.split("~");
                        heightMin = Integer.parseInt(heightRange[0].trim());
                        heightMax = Integer.parseInt(heightRange[1].trim());
                    }

                    if (weightInput != null && weightInput.contains("~")) {
                        String[] weightRange = weightInput.split("~");
                        weightMin = Integer.parseInt(weightRange[0].trim());
                        weightMax = Integer.parseInt(weightRange[1].trim());
                    }

                    Class.forName(driverName);
                    conn = DriverManager.getConnection(url, dbUsername, dbPassword);

                    String sql = "SELECT id, name, gender, height, weight, age FROM member " +
                                 "WHERE gender = ? AND " +
                                 "age BETWEEN ? AND ? AND " +
                                 "height BETWEEN ? AND ? AND " +
                                 "weight BETWEEN ? AND ?";

                    pstmt = conn.prepareStatement(sql);
                    pstmt.setString(1, gender);
                    pstmt.setInt(2, ageMin);
                    pstmt.setInt(3, ageMax);
                    pstmt.setInt(4, heightMin);
                    pstmt.setInt(5, heightMax);
                    pstmt.setInt(6, weightMin);
                    pstmt.setInt(7, weightMax);

                    rs = pstmt.executeQuery();

                    boolean hasResult = false;
                    while (rs.next()) {
                        hasResult = true;
                        String id = rs.getString("id"); // 대상자의 영문 ID
                        String name = rs.getString("name");
                        String resultGender = rs.getString("gender");
                        int resultHeight = rs.getInt("height");
                        int resultWeight = rs.getInt("weight");
                        int resultAge = rs.getInt("age");
            %>
            <tr>
                <td><%= name %></td>
                <td><%= resultGender %></td>
                <td><%= resultHeight %></td>
                <td><%= resultWeight %></td>
                <td><%= resultAge %></td>
                <td>
                    <form action="application.jsp" method="post" style="margin: 0;">
                        <input type="hidden" name="applicant" value="<%= session.getAttribute("userId") %>"> <!-- 로그인 사용자 ID -->
                        <input type="hidden" name="target_id" value="<%= id %>"> <!-- 신청 대상 영문 ID -->
                        <button type="submit" class="action-button">신청하기</button>
                    </form>
                </td>
            </tr>
            <%
                    }

                    if (!hasResult) {
            %>
            <tr>
                <td colspan="6">검색 조건에 맞는 회원이 없습니다.</td>
            </tr>
            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                } finally {
                    if (rs != null) try { rs.close(); } catch (Exception e) {}
                    if (pstmt != null) try { pstmt.close(); } catch (Exception e) {}
                    if (conn != null) try { conn.close(); } catch (Exception e) {}
                }
            %>
        </tbody>
    </table>
    
    <!-- 추가된 네비게이션 버튼 -->
    <div class="navigation-buttons">
        <button class="green-button" onclick="window.location.href='match.jsp'">뒤로 가기</button>
        <button class="green-button" onclick="window.location.href='login_main.jsp'">홈으로 돌아가기</button>
    </div>
    
</div>
</body>
</html>
