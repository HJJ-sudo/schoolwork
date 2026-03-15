package com.Huangjunjie.week1.homework;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * 第1周作业：Servlet开发
 */

@WebServlet("/info")
public class InfoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        String currentTime = LocalDateTime.now().format(DateTimeFormatter.ofPattern("yyyy年MM月dd日 HH:mm:ss"));
        out.println("<html>");
        out.println("<head><title>第1周Servlet作业</title></head>");
        out.println("<body style='font-family: 微软雅黑; margin: 50px; line-height: 2;'>");
        out.println("<h2>Java Web 第1周作业 - Servlet开发</h2>");
        out.println("<hr/>");
        out.println("<p><strong>姓 名：</strong>HuangJunJie</p>");
        out.println("<p><strong>学 号：</strong>2024061010000412</p>");
        out.println("<p><strong>当前日期时间：</strong>" + currentTime + "</p>");
        out.println("</body>");
        out.println("</html>");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
