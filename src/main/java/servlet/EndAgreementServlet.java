package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/EndAgreementServlet")
public class EndAgreementServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            int property_id = Integer.parseInt(request.getParameter("property_id"));

            Connection con = DBConnection.getConnection();

            //UPDATE PROPERTY AVAILABLE AGAIN
            PreparedStatement ps = con.prepareStatement(
                "UPDATE properties SET available='Yes' WHERE id=?"
            );

            ps.setInt(1, property_id);
            ps.executeUpdate();

            //OPTIONAL: UPDATE BOOKING STATUS
            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE bookings SET status='Completed' WHERE property_id=? AND status='Active'"
            );

            ps2.setInt(1, property_id);
            ps2.executeUpdate();

            response.sendRedirect("booking_history.jsp?msg=Agreement Ended Successfully");

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("booking_history.jsp?msg=Error");
        }
    }
}