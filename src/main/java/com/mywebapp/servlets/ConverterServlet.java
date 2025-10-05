package com.mywebapp.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * ConverterServlet - Servlet for handling unit conversions
 * Supports: length, temperature, and weight conversions
 */
public class ConverterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set character encoding for Thai language support
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // Get parameters from the form
            String valueStr = request.getParameter("value");
            String conversionType = request.getParameter("conversionType");

            // Validate inputs
            if (valueStr == null || conversionType == null ||
                valueStr.trim().isEmpty() || conversionType.trim().isEmpty()) {
                request.setAttribute("error", "กรุณากรอกข้อมูลให้ครบถ้วน");
                request.setAttribute("toolType", "converter");
                request.getRequestDispatcher("result.jsp").forward(request, response);
                return;
            }

            // Parse value
            double value = Double.parseDouble(valueStr);
            double result = 0;
            String fromUnit = "";
            String toUnit = "";

            // Perform conversion based on type
            switch (conversionType) {
                // Length conversions
                case "km_to_miles":
                    result = value * 0.621371;
                    fromUnit = "กิโลเมตร";
                    toUnit = "ไมล์";
                    break;

                case "miles_to_km":
                    result = value * 1.60934;
                    fromUnit = "ไมล์";
                    toUnit = "กิโลเมตร";
                    break;

                case "m_to_ft":
                    result = value * 3.28084;
                    fromUnit = "เมตร";
                    toUnit = "ฟุต";
                    break;

                case "ft_to_m":
                    result = value * 0.3048;
                    fromUnit = "ฟุต";
                    toUnit = "เมตร";
                    break;

                // Temperature conversions
                case "celsius_to_fahrenheit":
                    result = (value * 9/5) + 32;
                    fromUnit = "°C";
                    toUnit = "°F";
                    break;

                case "fahrenheit_to_celsius":
                    result = (value - 32) * 5/9;
                    fromUnit = "°F";
                    toUnit = "°C";
                    break;

                case "celsius_to_kelvin":
                    result = value + 273.15;
                    fromUnit = "°C";
                    toUnit = "K";
                    break;

                case "kelvin_to_celsius":
                    result = value - 273.15;
                    fromUnit = "K";
                    toUnit = "°C";
                    break;

                // Weight conversions
                case "kg_to_lb":
                    result = value * 2.20462;
                    fromUnit = "กิโลกรัม";
                    toUnit = "ปอนด์";
                    break;

                case "lb_to_kg":
                    result = value * 0.453592;
                    fromUnit = "ปอนด์";
                    toUnit = "กิโลกรัม";
                    break;

                default:
                    request.setAttribute("error", "ประเภทการแปลงไม่ถูกต้อง");
                    request.setAttribute("toolType", "converter");
                    request.getRequestDispatcher("result.jsp").forward(request, response);
                    return;
            }

            // Format result for display
            String resultStr = formatNumber(result);
            String detail = String.format("%s %s = %s %s",
                    formatNumber(value), fromUnit, resultStr, toUnit);

            // Set attributes and forward to result page
            request.setAttribute("result", resultStr);
            request.setAttribute("detail", detail);
            request.setAttribute("toolType", "converter");
            request.getRequestDispatcher("result.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            request.setAttribute("error", "กรุณากรอกตัวเลขที่ถูกต้อง");
            request.setAttribute("toolType", "converter");
            request.getRequestDispatcher("result.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "เกิดข้อผิดพลาด: " + e.getMessage());
            request.setAttribute("toolType", "converter");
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
        // Redirect GET requests to converter page
        response.sendRedirect("converter.jsp");
    }
}
