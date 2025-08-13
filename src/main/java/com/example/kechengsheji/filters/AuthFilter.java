package com.example.kechengsheji.filters;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(filterName = "AuthFilter", urlPatterns = {"/*"})
public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        try {
            HttpServletRequest req = (HttpServletRequest) request;
            HttpServletResponse resp = (HttpServletResponse) response;
            String uri = req.getRequestURI();
            String contextPath = req.getContextPath();

            System.out.println("[AuthFilter] 拦截请求: " + uri);

            // 不拦截登录、注册相关请求和静态资源，以及forgotPassword.jsp（添加对forgotPassword.jsp的放行）
            if (uri.equals(contextPath + "/") || // 根路径（通常是登录页）
                    uri.endsWith("login.jsp") ||
                    uri.endsWith("register.jsp") ||
                    uri.endsWith("forgotPassword.jsp") ||
                    uri.endsWith("updatePassword.jsp") ||
                    uri.equals(contextPath + "/LoginServlet") ||
                    uri.equals(contextPath + "/RegisterServlet") ||
                    uri.startsWith(contextPath + "/css/") ||
                    uri.startsWith(contextPath + "/js/") ||
                    uri.startsWith(contextPath + "/images/")) {

                System.out.println("[AuthFilter] 放行无需认证的路径: " + uri);
                chain.doFilter(request, response);
                return;
            }

            // 检查Session中是否存在已登录用户
            HttpSession session = req.getSession(false);
            boolean isLoggedIn = session != null && session.getAttribute("user") != null;

            if (!isLoggedIn) {
                System.out.println("[AuthFilter] 未登录，重定向到登录页: " + uri);
                resp.sendRedirect(contextPath + "/login.jsp");
            } else {
                System.out.println("[AuthFilter] 用户已登录，放行请求: " + uri);
                chain.doFilter(request, response);
            }
        } catch (Exception e) {
            System.err.println("[AuthFilter] 过滤器执行异常: " + e.getMessage());
            e.printStackTrace();
            // 发生异常时，转发到错误页或继续执行请求
            chain.doFilter(request, response);
        }
    }
}