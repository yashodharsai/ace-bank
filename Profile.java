package com.acebank.lite.controllers;

import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lombok.extern.java.Log;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@Log
@WebServlet("/profile")
public class Profile extends HttpServlet {
    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/Profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int accountNo = (int) session.getAttribute("accountNumber");
        String action = request.getParameter("action");
        String redirectUrl = request.getContextPath() + "/profile";

        try {
            if ("updateProfile".equals(action)) {
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String email = request.getParameter("email");

                boolean updated = bankService.updateProfile(accountNo, firstName, lastName, email);

                if (updated) {
                    // Update session attributes
                    session.setAttribute("firstName", firstName);
                    session.setAttribute("lastName", lastName);
                    session.setAttribute("email", email);
                    redirectUrl += "?success="
                            + URLEncoder.encode("Profile updated successfully!", StandardCharsets.UTF_8);
                } else {
                    redirectUrl += "?error=" + URLEncoder.encode("Failed to update profile.", StandardCharsets.UTF_8);
                }

            } else if ("changePassword".equals(action)) {
                String currentPassword = request.getParameter("currentPassword");
                String newPassword = request.getParameter("newPassword");

                boolean changed = bankService.changePassword(accountNo, currentPassword, newPassword);

                if (changed) {
                    redirectUrl += "?success="
                            + URLEncoder.encode("Password changed successfully!", StandardCharsets.UTF_8);
                } else {
                    redirectUrl += "?error="
                            + URLEncoder.encode("Current password is incorrect.", StandardCharsets.UTF_8);
                }
            }
        } catch (Exception e) {
            log.severe("Profile update error: " + e.getMessage());
            redirectUrl += "?error="
                    + URLEncoder.encode("An error occurred. Please try again.", StandardCharsets.UTF_8);
        }

        response.sendRedirect(redirectUrl);
    }
}
