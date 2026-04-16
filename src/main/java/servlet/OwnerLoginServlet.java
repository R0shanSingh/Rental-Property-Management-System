package servlet;

import model.User;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;
import util.PasswordUtil;

@WebServlet("/OwnerLoginServlet")
public class OwnerLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            //CREATE BEAN
            User owner = new User();

            owner.setEmail(request.getParameter("email"));
            owner.setPassword(request.getParameter("password"));

            //VALIDATION
            if(owner.getEmail() == null || owner.getEmail().isEmpty() ||
               owner.getPassword() == null || owner.getPassword().isEmpty()) {

                response.sendRedirect("index.jsp?error=Fill all fields");
                return;
            }

            //HASH PASSWORD
            String hashedPassword = PasswordUtil.hashPassword(owner.getPassword());

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM owners WHERE email=? AND password=?"
            );

            ps.setString(1, owner.getEmail());
            ps.setString(2, hashedPassword);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                //SESSION
                HttpSession session = request.getSession();
                session.setAttribute("owner_id", rs.getInt("id"));
                session.setAttribute("owner_name", rs.getString("name"));

                response.sendRedirect("owner_dashboard.jsp?msg=Login Successful");

            } else {
                response.sendRedirect("index.jsp?error=Invalid Owner Credentials");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?error=Something went wrong");
        }
    }
}