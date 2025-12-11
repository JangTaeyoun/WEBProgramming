<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, org.mindrot.jbcrypt.BCrypt" %>
<%
    // 폼에서 전송된 데이터 가져오기
    String p_id = request.getParameter("p_id");
    String p_pw = request.getParameter("p_pw");

    // 입력값 검증 (서버 측)
    if (p_id == null || p_id.trim().isEmpty() || p_pw == null || p_pw.trim().isEmpty()) {
        out.println("<script type=\"text/javascript\">");
        out.println("alert('아이디와 비밀번호를 확인하세요.');");
        out.println("window.location.href = 'login.jsp';");
        out.println("</script>");
    } else {
        // 데이터베이스 연결 정보
        String driverName = "org.mariadb.jdbc.Driver";
        String url = "jdbc:mariadb://gwedu.org:3306/6team";
        String dbUsername = "6team";
        String dbPassword = "xodud1234";
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            // 드라이버 로드
            Class.forName(driverName);
            // 연결
            conn = DriverManager.getConnection(url, dbUsername, dbPassword);

            // PreparedStatement 사용 (SQL 인젝션 방지)
            String sql = "SELECT passwd FROM member WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, p_id);
            rs = pstmt.executeQuery();

            if (rs.next()) {
                String storedHashedPw = rs.getString("passwd");

                // BCrypt를 사용하여 비밀번호 검증
                boolean passwordMatch = BCrypt.checkpw(p_pw, storedHashedPw);

                if (passwordMatch) {
                    // 로그인 성공, 세션에 userId 저장
                    session.setAttribute("userId", p_id);  // 세션에 ID 설정
                    response.sendRedirect("login_main.jsp");  // 로그인 후 main 페이지로 리디렉션
                    return; // 이후 코드가 실행되지 않도록 종료
                } else {
                    out.println("<script type=\"text/javascript\">");
                    out.println("alert('아이디와 비밀번호를 확인하세요.');");
                    out.println("window.location.href = 'login.jsp';");
                    out.println("</script>");
                }
            } else {
                out.println("<script type=\"text/javascript\">");
                out.println("alert('아이디와 비밀번호를 확인하세요.');");
                out.println("window.location.href = 'login.jsp';");
                out.println("</script>");
            }
        } catch(Exception e){
            // 예외 처리 시 사용자에게 알림
            out.println("<script type=\"text/javascript\">");
            out.println("alert('오류가 발생했습니다. 다시 시도해 주세요.');");
            out.println("window.location.href = 'login.jsp';");
            out.println("</script>");
            
            // 에러 로그는 콘솔에 기록만
            e.printStackTrace();  // 서버 로그에 에러 기록
        } finally {
            // 자원 정리
            if (rs != null) try { rs.close(); } catch(SQLException ignore) {}
            if (pstmt != null) try { pstmt.close(); } catch(SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch(SQLException ignore) {}
        }
    }
%>
