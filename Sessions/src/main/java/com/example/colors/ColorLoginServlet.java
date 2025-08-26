package com.example.colors;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ColorLoginServlet", urlPatterns = {"/login"})
public class ColorLoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String color = request.getParameter("color");
        if (color != null) {
            color = color.trim().toLowerCase();
        }

        if ("red".equals(color) || "blue".equals(color)) {
            HttpSession session = request.getSession(true);
            session.setAttribute("color", color);
            response.sendRedirect(request.getContextPath() + "/result.jsp");
        } else {
            HttpSession existing = request.getSession(false);
            if (existing != null) {
                existing.invalidate();
            }
            response.sendRedirect(request.getContextPath() + "/error.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}
