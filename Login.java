package com.acebank.lite.controllers;

import java.io.IOException;
import java.io.Serial;
import java.util.List;
import java.util.Optional;

import com.acebank.lite.dao.BankUserDao;
import com.acebank.lite.dao.BankUserDaoImpl;
import com.acebank.lite.models.LoginResult;
import com.acebank.lite.models.Transaction;
import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import lombok.extern.java.Log;

@Log
@WebServlet(name = "Login", urlPatterns = "/Login")
public class Login extends HttpServlet {

    @Serial
    private static final long serialVersionUID = 1L;

    private final BankService bankService = new BankServiceImpl();
    private final BankUserDao userDao = new BankUserDaoImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String credential = request.getParameter("credential");
        String password = request.getParameter("password");

        try {
            // Authenticate using email or account number
            Optional<LoginResult> loginResultOpt = bankService.authenticate(credential.trim(), password);

            if (loginResultOpt.isPresent()) {
                var details = loginResultOpt.get();
                HttpSession session = request.getSession(true);

                // Populate Session Attributes (account number comes from DB result)
                session.setAttribute("accountNumber", details.accountNumber());
                session.setAttribute("firstName", details.firstName());
                session.setAttribute("lastName", details.lastName());
                session.setAttribute("email", details.email());
                session.setAttribute("balance", details.balance());

                // Fetch Transaction History for the Dashboard
                List<Transaction> statement = userDao.getStatement(details.accountNumber());
                session.setAttribute("transactionDetailsList", statement);

                log.info("User " + details.accountNumber() + " logged in successfully.");

                // PRG Pattern — REDIRECT: Tells browser "Go to /home using GET"
                response.sendRedirect(request.getContextPath() + "/home");
            } else {
                log.warning("Authentication failed for credential: " + credential);
                response.sendRedirect("login.jsp?error=invalid");
            }
        } catch (Exception e) {
            log.severe("Login Error: \n" + e.getMessage());
            response.sendRedirect("login.jsp?error=system");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("Login.jsp");
    }
}