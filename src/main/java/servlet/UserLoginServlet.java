package servlet;

import model.User;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;
import util.PasswordUtil;

@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            // CREATE BEAN
            User user = new User();

            user.setEmail(request.getParameter("email"));
            user.setPassword(request.getParameter("password"));

            // VALIDATION
            if(user.getEmail() == null || user.getEmail().isEmpty() ||
               user.getPassword() == null || user.getPassword().isEmpty()) {

                response.sendRedirect("index.jsp?error=Fill all fields");
                return;
            }

            // HASH PASSWORD
            String hashedPassword = PasswordUtil.hashPassword(user.getPassword());

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );

            ps.setString(1, user.getEmail());
            ps.setString(2, hashedPassword);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                //SESSION
                HttpSession session = request.getSession();
                session.setAttribute("user_id", rs.getInt("id"));
                session.setAttribute("user_name", rs.getString("name"));

                response.sendRedirect("user_dashboard.jsp?msg=Login Successful");

            } else {
                response.sendRedirect("index.jsp?error=Invalid Credentials");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=Something went wrong");
        }
    }
}