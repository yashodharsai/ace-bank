package com.acebank.lite.controllers;

import com.acebank.lite.dao.BankUserDao;
import com.acebank.lite.dao.BankUserDaoImpl;
import com.acebank.lite.util.MailUtil;
import com.acebank.lite.util.PasswordUtil;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lombok.extern.java.Log;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Optional;
import java.util.concurrent.ThreadLocalRandom;

@Log
@WebServlet("/forgot-password")
public class ForgotPassword extends HttpServlet {

    private final BankUserDao userDao = new BankUserDaoImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        response.sendRedirect("ForgotPassword.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();

        String action = request.getParameter("action");

        try {
            switch (action) {
                case "sendOtp" -> handleSendOtp(request, out);
                case "verifyOtp" -> handleVerifyOtp(request, out);
                case "resetPassword" -> handleResetPassword(request, out);
                default -> out.print("{\"success\":false,\"message\":\"Invalid action.\"}");
            }
        } catch (Exception e) {
            log.severe("ForgotPassword error: " + e.getMessage());
            out.print("{\"success\":false,\"message\":\"Server error. Please try again.\"}");
        }
    }

    private void handleSendOtp(HttpServletRequest request, PrintWriter out) {
        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            out.print("{\"success\":false,\"message\":\"Please enter an email address.\"}");
            return;
        }

        try {
            // Check if email exists in the database
            Optional<Integer> accOpt = userDao.getAccountByEmail(email.trim());

            if (accOpt.isEmpty()) {
                out.print("{\"success\":false,\"message\":\"EMAIL_NOT_FOUND\"}");
                return;
            }

            // Generate 6-digit OTP
            String otp = String.format("%06d", ThreadLocalRandom.current().nextInt(100000, 999999));
            long expiry = System.currentTimeMillis() + (5 * 60 * 1000); // 5 minutes

            // Store OTP in session
            HttpSession session = request.getSession(true);
            session.setAttribute("reset_otp", otp);
            session.setAttribute("reset_otp_expiry", expiry);
            session.setAttribute("reset_email", email.trim());
            session.setAttribute("reset_otp_verified", false);
            session.removeAttribute("otp_retry_count"); // Reset retry counter for new OTP

            log.info("OTP generated for " + email + ": " + otp);

            // Send OTP via email
            String subject = "AceBank - Password Reset Verification Code";
            String body = String.format("""
                    Dear Customer,

                    Your verification code for password reset is:

                        %s

                    This code is valid for 5 minutes. Do NOT share this code with anyone.

                    If you did not request a password reset, please ignore this email
                    and secure your account immediately.

                    Regards,
                    AceBank Security Team""", otp);

            boolean mailSent = MailUtil.sendMail(email.trim(), subject, body);

            if (mailSent) {
                out.print("{\"success\":true,\"message\":\"OTP sent successfully.\"}");
            } else {
                out.print("{\"success\":false,\"message\":\"Failed to send email. Please try again.\"}");
            }

        } catch (Exception e) {
            log.severe("Error sending OTP: " + e.getMessage());
            out.print("{\"success\":false,\"message\":\"Server error.\"}");
        }
    }

    private void handleVerifyOtp(HttpServletRequest request, PrintWriter out) {
        String enteredOtp = request.getParameter("otp");
        HttpSession session = request.getSession(false);

        if (session == null) {
            out.print("{\"success\":false,\"message\":\"Session expired. Please start over.\"}");
            return;
        }

        String storedOtp = (String) session.getAttribute("reset_otp");
        Long expiry = (Long) session.getAttribute("reset_otp_expiry");

        if (storedOtp == null || expiry == null) {
            out.print("{\"success\":false,\"message\":\"No OTP found. Please request a new one.\"}");
            return;
        }

        // Check expiry
        if (System.currentTimeMillis() > expiry) {
            session.removeAttribute("reset_otp");
            session.removeAttribute("reset_otp_expiry");
            session.removeAttribute("otp_retry_count");
            out.print("{\"success\":false,\"message\":\"OTP has expired. Please request a new one.\"}");
            return;
        }

        // Check retry limit (max 5 attempts)
        Integer retryCount = (Integer) session.getAttribute("otp_retry_count");
        if (retryCount == null)
            retryCount = 0;

        if (retryCount >= 5) {
            // Exceeded max retries — invalidate the OTP
            session.removeAttribute("reset_otp");
            session.removeAttribute("reset_otp_expiry");
            session.removeAttribute("otp_retry_count");
            out.print("{\"success\":false,\"message\":\"Too many failed attempts. Please request a new OTP.\"}");
            return;
        }

        // Verify OTP
        if (storedOtp.equals(enteredOtp)) {
            session.setAttribute("reset_otp_verified", true);
            session.removeAttribute("reset_otp"); // Consume the OTP
            session.removeAttribute("otp_retry_count"); // Reset counter
            out.print("{\"success\":true,\"message\":\"OTP verified.\"}");
        } else {
            retryCount++;
            session.setAttribute("otp_retry_count", retryCount);
            int remaining = 5 - retryCount;
            if (remaining > 0) {
                out.print("{\"success\":false,\"message\":\"Invalid OTP. " + remaining + " attempt(s) remaining.\"}");
            } else {
                session.removeAttribute("reset_otp");
                session.removeAttribute("reset_otp_expiry");
                session.removeAttribute("otp_retry_count");
                out.print("{\"success\":false,\"message\":\"Too many failed attempts. Please request a new OTP.\"}");
            }
        }
    }

    private void handleResetPassword(HttpServletRequest request, PrintWriter out) {
        HttpSession session = request.getSession(false);

        if (session == null) {
            out.print("{\"success\":false,\"message\":\"Session expired. Please start over.\"}");
            return;
        }

        Boolean verified = (Boolean) session.getAttribute("reset_otp_verified");
        String email = (String) session.getAttribute("reset_email");

        if (verified == null || !verified || email == null) {
            out.print("{\"success\":false,\"message\":\"OTP not verified. Please verify first.\"}");
            return;
        }

        String newPassword = request.getParameter("newPassword");

        if (newPassword == null || newPassword.length() < 6) {
            out.print("{\"success\":false,\"message\":\"Password must be at least 6 characters.\"}");
            return;
        }

        try {
            // Get account number by email
            Optional<Integer> accOpt = userDao.getAccountByEmail(email);

            if (accOpt.isEmpty()) {
                out.print("{\"success\":false,\"message\":\"Account not found.\"}");
                return;
            }

            // Hash the new password and update in DB
            String hashedPw = PasswordUtil.hashPassword(newPassword);
            boolean updated = userDao.resetPassword(accOpt.get(), hashedPw);

            if (updated) {
                // Clean up session reset attributes
                session.removeAttribute("reset_otp");
                session.removeAttribute("reset_otp_expiry");
                session.removeAttribute("reset_email");
                session.removeAttribute("reset_otp_verified");

                log.info("Password reset successful for email: " + email);
                out.print("{\"success\":true,\"message\":\"Password reset successful.\"}");
            } else {
                out.print("{\"success\":false,\"message\":\"Failed to reset password.\"}");
            }

        } catch (Exception e) {
            log.severe("Password reset error: " + e.getMessage());
            out.print("{\"success\":false,\"message\":\"Server error.\"}");
        }
    }
}
