package com.mywebapp.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * CalculatorServlet - Servlet for handling basic arithmetic operations
 * Supports: addition, subtraction, multiplication, and division
 */
public class CalculatorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set character encoding for Thai language support
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get parameters from the form
            String num1Str = request.getParameter("num1");
            String num2Str = request.getParameter("num2");
            String operation = request.getParameter("operation");

            // Validate inputs
            if (num1Str == null || num2Str == null || operation == null ||
                num1Str.trim().isEmpty() || num2Str.trim().isEmpty() || operation.trim().isEmpty()) {
                request.setAttribute("error", "กรุณากรอกข้อมูลให้ครบถ้วน");
                request.setAttribute("toolType", "calculator");
                request.getRequestDispatcher("result.jsp").forward(request, response);
                return;
            }

            // Parse numbers
            double num1 = Double.parseDouble(num1Str);
            double num2 = Double.parseDouble(num2Str);
            double result = 0;
            String operationSymbol = "";
            String operationName = "";

            // Perform calculation based on operation type
            switch (operation) {
                case "add":
                    result = num1 + num2;
                    operationSymbol = "+";
                    operationName = "บวก";
                    break;

                case "subtract":
                    result = num1 - num2;
                    operationSymbol = "-";
                    operationName = "ลบ";
                    break;

                case "multiply":
                    result = num1 * num2;
                    operationSymbol = "×";
                    operationName = "คูณ";
                    break;

                case "divide":
                    if (num2 == 0) {
                        request.setAttribute("error", "ไม่สามารถหารด้วยศูนย์ได้!");
                        request.setAttribute("toolType", "calculator");
                        request.getRequestDispatcher("result.jsp").forward(request, response);
                        return;
                    }
                    result = num1 / num2;
                    operationSymbol = "÷";
                    operationName = "หาร";
                    break;

                default:
                    request.setAttribute("error", "การดำเนินการไม่ถูกต้อง");
                    request.setAttribute("toolType", "calculator");
                    request.getRequestDispatcher("result.jsp").forward(request, response);
                    return;
            }

            // Format result for display
            String resultStr = formatNumber(result);
            String detail = String.format("%s %s %s = %s",
                    formatNumber(num1), operationSymbol, formatNumber(num2), resultStr);

            // Set attributes and forward to result page
            request.setAttribute("result", resultStr);
            request.setAttribute("detail", detail);
            request.setAttribute("toolType", "calculator");
            request.getRequestDispatcher("result.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "กรุณากรอกตัวเลขที่ถูกต้อง");
            request.setAttribute("toolType", "calculator");
            request.getRequestDispatcher("result.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "เกิดข้อผิดพลาด: " + e.getMessage());
            request.setAttribute("toolType", "calculator");
            request.getRequestDispatcher("result.jsp").forward(request, response);
        }
    }

    /**
     * Format number for display - removes unnecessary decimal zeros
     */
    private String formatNumber(double number) {
        if (number == (long) number) {
            return String.format("%d", (long) number);
        } else {
            return String.format("%.4f", number).replaceAll("0*$", "").replaceAll("\\.$", "");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to calculator page
        response.sendRedirect("calculator.jsp");
    }
}
