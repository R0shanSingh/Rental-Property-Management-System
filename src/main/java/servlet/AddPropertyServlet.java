package servlet;

import model.Property;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.*;
import util.DBConnection;

@WebServlet("/AddPropertyServlet")
@MultipartConfig
public class AddPropertyServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            //CREATE BEAN
            Property p = new Property();

            p.setTitle(request.getParameter("title"));
            p.setLocation(request.getParameter("location"));
            p.setRent_type(request.getParameter("rent_type"));
            p.setAvailable(request.getParameter("available"));
            String rentStr = request.getParameter("rent");

            //VALIDATION
            if(p.getTitle() == null || p.getTitle().isEmpty() ||
   p.getLocation() == null || p.getLocation().isEmpty() ||
   rentStr == null || rentStr.isEmpty() ||
   p.getRent_type() == null || p.getRent_type().isEmpty() ||
   p.getAvailable() == null || p.getAvailable().isEmpty()) {

    response.sendRedirect("owner_dashboard.jsp?error=All fields required");
    return;
}

            p.setRent(Double.parseDouble(rentStr));

            // IMAGE UPLOAD
            Part filePart = request.getPart("image");
            String fileName = filePart.getSubmittedFileName();

            if(fileName == null || fileName.isEmpty()){
                response.sendRedirect("owner_dashboard.jsp?error=Image required");
                return;
            }

            String uploadPath = getServletContext().getRealPath("") + File.separator + "images";
            File uploadDir = new File(uploadPath);

            if (!uploadDir.exists()) {
                uploadDir.mkdir();
            }

            filePart.write(uploadPath + File.separator + fileName);

            p.setImage(fileName);

            // SESSION CHECK
            HttpSession session = request.getSession();
            Integer owner_id = (Integer) session.getAttribute("owner_id");

            if(owner_id == null){
                response.sendRedirect("index.jsp");
                return;
            }

            p.setOwner_id(owner_id);

            // DB INSERT
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO properties(title,location,rent,owner_id,image,rent_type,available) VALUES(?,?,?,?,?,?,?)"
            );
            
            ps.setString(1, p.getTitle());
            ps.setString(2, p.getLocation());
            ps.setDouble(3, p.getRent());
            ps.setInt(4, p.getOwner_id());
            ps.setString(5, p.getImage());
            ps.setString(6, p.getRent_type());
            ps.setString(7, p.getAvailable());

            ps.executeUpdate();

            //SUCCESS
            response.sendRedirect("owner_dashboard.jsp?msg=Property Added Successfully");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("owner_dashboard.jsp?error=Something went wrong");
        }
    }
}