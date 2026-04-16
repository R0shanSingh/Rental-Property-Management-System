package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import util.DBConnection;

@WebServlet("/DeletePropertyServlet")
public class DeletePropertyServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            //Get property id from URL
            int id = Integer.parseInt(request.getParameter("id"));

            //Get owner session
            HttpSession session = request.getSession();
            Integer owner_id = (Integer) session.getAttribute("owner_id");

            //Security check
            if (owner_id == null) {
                response.sendRedirect("index.jsp");
                return;
            }

            //DB connection
            Connection con = DBConnection.getConnection();

            //Delete only owner's property
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM properties WHERE id=? AND owner_id=?"
            );

            ps.setInt(1, id);
            ps.setInt(2, owner_id);

            int rows = ps.executeUpdate();

            //Redirect with message
            if (rows > 0) {
                response.sendRedirect("owner_dashboard.jsp?msg=deleted");
            } else {
                response.sendRedirect("owner_dashboard.jsp?error=notallowed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("owner_dashboard.jsp?error=exception");
        }
    }
}