package servlet;

import model.User; 
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;
import util.PasswordUtil;

@WebServlet("/OwnerRegisterServlet")
public class OwnerRegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            User owner = new User();

            owner.setName(request.getParameter("name"));
            owner.setEmail(request.getParameter("email"));
            owner.setPassword(request.getParameter("password"));
            owner.setPhone(request.getParameter("phone"));

            if(owner.getName() == null || owner.getName().isEmpty() ||
               owner.getEmail() == null || owner.getEmail().isEmpty() ||
               owner.getPassword() == null || owner.getPassword().isEmpty() ||
               owner.getPhone() == null || owner.getPhone().isEmpty()) {

                response.sendRedirect("owner_register.jsp?error=All fields required");
                return;
            }
             // EMAIL VALIDATION
            if(!owner.getEmail().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")){
                response.sendRedirect("user_register.jsp?error=Invalid Email Format");
                return;
            }

            // PASSWORD VALIDATION
            if(owner.getPassword().length() < 8){
                response.sendRedirect("user_register.jsp?error=Password must be at least 8 characters");
                return;
            }

            // PHONE VALIDATION
            if(!owner.getPhone().matches("[0-9]{10}")){
                response.sendRedirect("user_register.jsp?error=Phone must be 10 digits");
                return;
            }
            // HASH PASSWORD
            String hashedPassword = PasswordUtil.hashPassword(owner.getPassword());
            owner.setPassword(hashedPassword);

            Connection con = DBConnection.getConnection();

            // DUPLICATE EMAIL CHECK
            PreparedStatement check = con.prepareStatement(
                "SELECT * FROM owners WHERE email=?"
            );
            check.setString(1, owner.getEmail());
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                response.sendRedirect("owner_register.jsp?error=Email already exists");
                return;
            }

            // INSERT INTO OWNERS TABLE
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO owners(name,email,password,phone) VALUES(?,?,?,?)"
            );

            ps.setString(1, owner.getName());
            ps.setString(2, owner.getEmail());
            ps.setString(3, owner.getPassword());
            ps.setString(4, owner.getPhone());

            ps.executeUpdate();

            //SUCCESS REDIRECT
            response.sendRedirect("index.jsp?msg=Owner Registered Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("owner_register.jsp?error=Something went wrong");
        }
    }
}