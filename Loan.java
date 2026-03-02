package com.acebank.lite.controllers;

import com.acebank.lite.dao.BankUserDao;
import com.acebank.lite.dao.BankUserDaoImpl;
import com.acebank.lite.util.MailUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lombok.extern.java.Log;

import java.io.IOException;
import java.io.PrintWriter;

@Log
@WebServlet("/loan")
public class Loan extends HttpServlet {

    private final BankUserDao userDao = new BankUserDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        request.getRequestDispatcher("/WEB-INF/views/Loan.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("accountNumber") == null) {
            response.setStatus(401);
            out.print("{\"success\":false,\"message\":\"Unauthorized. Please log in.\"}");
            return;
        }

        int accountNo = (int) session.getAttribute("accountNumber");

        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        String loanType = request.getParameter("loanType");

        if (name == null || phone == null || email == null || loanType == null
                || name.isBlank() || phone.isBlank() || email.isBlank() || loanType.isBlank()) {
            response.setStatus(400);
            out.print("{\"success\":false,\"message\":\"All fields are required.\"}");
            return;
        }

        // Build the email subject and body
        String subject = "🏦 AceBank – Your " + loanType + " Inquiry Received";

        String body = "Dear " + name + ",\n\n"
                + "Thank you for your interest in our " + loanType + " services!\n\n"
                + "We have received your inquiry with the following details:\n\n"
                + "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n"
                + "  Loan Type  : " + loanType + "\n"
                + "  Name       : " + name + "\n"
                + "  Phone      : " + phone + "\n"
                + "  Email      : " + email + "\n"
                + "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n\n"
                + "A dedicated loan specialist will be allocated to assist you\n"
                + "within 24–48 hours.\n\n"
                + "If you have any urgent queries, feel free to reply to this email.\n\n"
                + "Warm Regards,\n"
                + "AceBank Loan Services Team\n"
                + "ace.bank.info@gmail.com";

        try {
            // 1. Save the loan request to the database
            boolean saved = userDao.saveLoanRequest(accountNo, name.trim(), phone.trim(), email.trim(),
                    loanType.trim());
            if (saved) {
                log.info("Loan request saved to DB for account " + accountNo + " (" + loanType + ")");
            } else {
                log.warning("Failed to save loan request to DB for account " + accountNo);
            }

            // 2. Send the email to the address entered in the form
            boolean sent = MailUtil.sendMail(email.trim(), subject, body);

            if (sent) {
                log.info("Loan inquiry email sent successfully to " + email + " for " + name + " (" + loanType + ")");
                out.print(
                        "{\"success\":true,\"message\":\"Your request has been sent to " + email
                                + "! We'll get back to you within 24–48 hours.\"}");
            } else {
                log.warning("Failed to send loan inquiry email for " + name);
                response.setStatus(500);
                out.print("{\"success\":false,\"message\":\"Failed to send email. Please try again later.\"}");
            }
        } catch (Exception e) {
            log.severe("Exception sending loan inquiry email: " + e.getMessage());
            response.setStatus(500);
            out.print("{\"success\":false,\"message\":\"An error occurred. Please try again later.\"}");
        }
    }
}
