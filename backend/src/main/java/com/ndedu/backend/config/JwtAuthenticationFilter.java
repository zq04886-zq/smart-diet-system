package com.ndedu.backend.config;

import com.ndedu.backend.utils.JwtUtils;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.filter.OncePerRequestFilter;

import java.io.IOException;
import java.util.Collections;

@Component
public class JwtAuthenticationFilter extends OncePerRequestFilter {

    @Autowired
    private JwtUtils jwtUtils;

    @Override
    protected void doFilterInternal(HttpServletRequest request,
                                    HttpServletResponse response,
                                    FilterChain chain) throws ServletException, IOException {
        //从请求头中获取JWT令牌
        String token = request.getHeader("Authorization");
        try {
            if(StringUtils.hasText(token) && token.startsWith("Bearer ")) {
                String  tokenRes = token.substring(7);
                if(jwtUtils.validateToken(tokenRes)) {
                    //从token中获取用户ID
                    Long userId = jwtUtils.getUserId(tokenRes);
                    //获取用户名
                    String username = jwtUtils.getUsername(tokenRes);
                    System.out.println(userId);
                    System.out.println(username);
                    //构建Spring Security的Authentication对象
                    UsernamePasswordAuthenticationToken Authentication = new UsernamePasswordAuthenticationToken(userId, null, Collections.singletonList(
                            new SimpleGrantedAuthority("ROLE_USER")
                    ));
                    //将认证信息存入Spring Security上下文
                    SecurityContextHolder.getContext().setAuthentication(Authentication);
                }
                else{
                    //token为空或无效，继续处理请求
                    //清除之前的认证信息上下文
                    SecurityContextHolder.clearContext();
                    response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
                    response.setContentType("application/json;charset=UTF-8");
                    response.getWriter().write("{\"code\":401,\"msg\":\"token无效或者过期\"}");
                    return;
                }
            }
        } catch (Exception e) {
            SecurityContextHolder.clearContext();
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write("{\"code\":401,\"msg\":\"token解析失败\"}");
            return;
        }
        //继续处理请求
        chain.doFilter(request, response);
    }
}
