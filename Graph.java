package com.acebank.lite.controllers;

import com.acebank.lite.models.Transaction;
import com.acebank.lite.service.BankService;
import com.acebank.lite.service.BankServiceImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import lombok.extern.java.Log;

import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@Log
@WebServlet("/graph")
public class Graph extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final BankService bankService = new BankServiceImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("accountNumber") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int accountNumber = (int) session.getAttribute("accountNumber");

        try {
            // Refresh balance and transactions for the graph
            BigDecimal balance = bankService.getBalance(accountNumber);
            List<Transaction> transactions = bankService.getTransactionHistory(accountNumber);

            session.setAttribute("balance", balance);
            session.setAttribute("transactionDetailsList", transactions);

            request.getRequestDispatcher("/WEB-INF/views/Graph.jsp").forward(request, response);

        } catch (Exception e) {
            log.severe("Error rendering Graph: " + e.getMessage());
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Graph load failed.");
        }
    }
}
