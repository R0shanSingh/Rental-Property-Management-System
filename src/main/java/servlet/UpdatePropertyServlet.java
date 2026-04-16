package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/UpdatePropertyServlet")
public class UpdatePropertyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            //Get parameters
            int id = Integer.parseInt(request.getParameter("id"));
            String title = request.getParameter("title");
            String location = request.getParameter("location");
            String rentStr = request.getParameter("rent");
            String rent_type = request.getParameter("rent_type");
            String available = request.getParameter("available");

            //Validation
            if(title == null || title.isEmpty() ||
               location == null || location.isEmpty() ||
               rentStr == null || rentStr.isEmpty() ||
               rent_type == null || rent_type.isEmpty() ||
               available == null || available.isEmpty()) {

                response.sendRedirect("edit_property.jsp?id=" + id + "&error=All fields required");
                return;
            }

            double rent = Double.parseDouble(rentStr);

            Connection con = DBConnection.getConnection();

            //UPDATE QUERY
            PreparedStatement ps = con.prepareStatement(
                "UPDATE properties SET title=?, location=?, rent=?, rent_type=?, available=? WHERE id=?"
            );

            ps.setString(1, title);
            ps.setString(2, location);
            ps.setDouble(3, rent);
            ps.setString(4, rent_type);
            ps.setString(5, available);
            ps.setInt(6, id);

            int rows = ps.executeUpdate();

            //SUCCESS CHECK
            if(rows > 0){
                response.sendRedirect("owner_dashboard.jsp?msg=Property Updated Successfully");
            } else {
                response.sendRedirect("owner_dashboard.jsp?error=Update Failed");
            }

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("owner_dashboard.jsp?error=Something went wrong");
        }
    }
}