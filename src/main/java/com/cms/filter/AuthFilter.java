package com.cms.filter;

import com.cms.model.User;
import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.*;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest  req = (HttpServletRequest)  request;
        HttpServletResponse res = (HttpServletResponse) response;
        String uri  = req.getRequestURI();
        String ctx  = req.getContextPath();
        String path = uri.substring(ctx.length());

        if (path.startsWith("/css/")
         || path.startsWith("/js/")
         || path.startsWith("/images/")
         || "/login".equals(path)
         || "/logout".equals(path)
         || "/register".equals(path)
         || "/login.jsp".equals(path)
         || "/register.jsp".equals(path)
         || "/error.jsp".equals(path)
         || path.isEmpty() || "/".equals(path)) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            res.sendRedirect(ctx + "/login");
            return;
        }
        if (path.startsWith("/admin") && !user.isAdmin()) {
            res.sendRedirect(ctx + "/login");
            return;
        }
        if (path.startsWith("/staff") && !user.isStaff()) {
            res.sendRedirect(ctx + "/login");
            return;
        }
        if (path.startsWith("/student") && !user.isStudent()) {
            res.sendRedirect(ctx + "/login");
            return;
        }
        chain.doFilter(request, response);
    }

    public void init(FilterConfig fc) throws ServletException {}
    public void destroy() {}
}