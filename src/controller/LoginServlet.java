package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;

import dao.UserDAO;
import model.User;

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = UserDAO.validateUser(username, password);

        if (user != null) {
            request.getSession().setAttribute("user", user);

            if ("admin".equals(user.getRole())) {
                response.sendRedirect("jsp/admin.jsp");
            } else if ("student".equals(user.getRole())) {
                response.sendRedirect("jsp/student.jsp");
            } else {
                response.sendRedirect("jsp/login.jsp?error=1");
            }

        } else {
            response.sendRedirect("jsp/login.jsp?error=1");
        }
    }
}
