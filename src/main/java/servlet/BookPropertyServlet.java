package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/BookPropertyServlet")
public class BookPropertyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            // Get parameters
            int property_id = Integer.parseInt(request.getParameter("property_id"));
            String duration = request.getParameter("duration");

            HttpSession session = request.getSession();
            Integer user_id = (Integer) session.getAttribute("user_id");

            // Session check
            if(user_id == null){
                response.sendRedirect("index.jsp?error=Login Required");
                return;
            }

            //Validation
            if(duration == null || duration.isEmpty()){
                response.sendRedirect("checkout.jsp?id=" + property_id + "&error=Select Duration");
                return;
            }

            Connection con = DBConnection.getConnection();

            //1. CHECK PROPERTY AVAILABILITY
            PreparedStatement check = con.prepareStatement(
                "SELECT available FROM properties WHERE id=?"
            );

            check.setInt(1, property_id);
            ResultSet rs = check.executeQuery();

            if(rs.next()){
                if(rs.getString("available").equalsIgnoreCase("No")){
                    response.sendRedirect("user_dashboard.jsp?error=Property already booked");
                    return;
                }
            }

            //2. PREVENT SAME USER DOUBLE BOOKING
            PreparedStatement check2 = con.prepareStatement(
                "SELECT * FROM bookings WHERE user_id=? AND property_id=? AND status='Active'"
            );

            check2.setInt(1, user_id);
            check2.setInt(2, property_id);

            ResultSet rs2 = check2.executeQuery();

            if(rs2.next()){
                response.sendRedirect("user_dashboard.jsp?error=You already booked this property");
                return;
            }

            //3. INSERT BOOKING
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings(user_id, property_id, duration, status, booking_date) VALUES(?,?,?,?,NOW())"
            );

            ps.setInt(1, user_id);
            ps.setInt(2, property_id);
            ps.setString(3, duration);
            ps.setString(4, "Active");

            ps.executeUpdate();

            //4. UPDATE PROPERTY AVAILABILITY
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE properties SET available='No' WHERE id=?"
            );

            ps2.setInt(1, property_id);
            ps2.executeUpdate();

            //SUCCESS
            response.sendRedirect("booking_history.jsp?msg=Booking Successful");

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("user_dashboard.jsp?error=Something went wrong");
        }
    }
}