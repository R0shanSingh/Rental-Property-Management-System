package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/ProcessPaymentServlet")
public class ProcessPaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            int property_id = Integer.parseInt(request.getParameter("property_id"));
            double amount = Double.parseDouble(request.getParameter("amount"));
            String duration = request.getParameter("duration");

            HttpSession session = request.getSession();
            int user_id = (int) session.getAttribute("user_id");

            Connection con = DBConnection.getConnection();

            //INSERT PAYMENT
            PreparedStatement pay = con.prepareStatement(
                "INSERT INTO payments(user_id, property_id, amount, status) VALUES(?,?,?,?)"
            );

            pay.setInt(1, user_id);
            pay.setInt(2, property_id);
            pay.setDouble(3, amount);
            pay.setString(4, "Paid");

            pay.executeUpdate();

            //INSERT BOOKING
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO bookings(user_id, property_id, duration, status, booking_date) VALUES(?,?,?,?,NOW())"
            );

            ps.setInt(1, user_id);
            ps.setInt(2, property_id);
            ps.setString(3, duration);
            ps.setString(4, "Active");

            ps.executeUpdate();

            //UPDATE PROPERTY
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE properties SET available='No' WHERE id=?"
            );

            ps2.setInt(1, property_id);
            ps2.executeUpdate();

            response.sendRedirect("booking_history.jsp?msg=Payment Successful & Property Booked");

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("user_dashboard.jsp?error=Payment Failed");
        }
    }
}