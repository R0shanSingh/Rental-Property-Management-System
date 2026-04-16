
package servlet;

import model.User;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;
import util.PasswordUtil;

@WebServlet("/UserRegisterServlet")
public class UserRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            
            User user = new User();

            user.setName(request.getParameter("name"));
            user.setEmail(request.getParameter("email"));
            user.setPassword(request.getParameter("password"));
            user.setPhone(request.getParameter("phone"));

            // VALIDATION
            if(user.getName() == null || user.getName().isEmpty() ||
               user.getEmail() == null || user.getEmail().isEmpty() ||
               user.getPassword() == null || user.getPassword().isEmpty() ||
               user.getPhone() == null || user.getPhone().isEmpty()) {

                response.sendRedirect("user_register.jsp?error=All fields required");
                return;
            }
                        // EMAIL VALIDATION
            if(!user.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")){
                response.sendRedirect("user_register.jsp?error=Invalid Email Format");
                return;
            }

            // PASSWORD VALIDATION
            if(user.getPassword().length() < 8){
                response.sendRedirect("user_register.jsp?error=Password must be at least 8 characters");
                return;
            }

            // PHONE VALIDATION
            if(!user.getPhone().matches("[0-9]{10}")){
                response.sendRedirect("user_register.jsp?error=Phone must be 10 digits");
                return;
            }

            // HASH PASSWORD
            String hashedPassword = PasswordUtil.hashPassword(user.getPassword());
            user.setPassword(hashedPassword);

            Connection con = DBConnection.getConnection();

            // DUPLICATE EMAIL CHECK
            PreparedStatement check = con.prepareStatement(
                "SELECT * FROM users WHERE email=?"
            );
            check.setString(1, user.getEmail());
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                response.sendRedirect("user_register.jsp?error=Email already exists");
                return;
            }

            //INSERT USING BEAN
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(name,email,password,phone) VALUES(?,?,?,?)"
            );

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getPhone());

            ps.executeUpdate();

            //REDIRECT
            response.sendRedirect("index.jsp?msg=Registered Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("user_register.jsp?error=Something went wrong");
        }
    }
}