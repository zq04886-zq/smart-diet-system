package com.ndedu.backend.config;


import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.method.configuration.EnableGlobalMethodSecurity;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.annotation.web.configurers.AbstractHttpConfigurer;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.SecurityFilterChain;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;

@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {
    @Autowired
    private JwtAuthenticationFilter jwtAuthenticationFilter;
       private static final String[] PUBLIC_PATHS={
                "/api/auth/test",
                "/api/auth/login",
                "/api/common/upload",
               "/uploads/**"
       };
       @Bean
       public SecurityFilterChain filterChain(HttpSecurity http){
            http
                    //禁用csrf(无状态 JWT)
                    //CSRF（跨站请求伪造）是一类利用浏览器自动携带用户凭证的攻击。
                    .csrf(AbstractHttpConfigurer::disable)
                    //配置会话管理策略
                    .sessionManagement(session->
                            //所有认证信息通过jwt进行传递
                            session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
                     //配置请求的权限规则
                     //对PUBLIC_PATHS中的路径放行,允许所有用户访问（包括未登录用户和已登录用户）
                    .authorizeHttpRequests(auth->auth.requestMatchers(PUBLIC_PATHS).permitAll()
                    //对其他请求，要求用户已认证（即已登录）
                           .anyRequest().authenticated()
                    )

           //添加JWT认证过滤器
           .addFilterBefore(jwtAuthenticationFilter, UsernamePasswordAuthenticationFilter.class);


                     //构建返回实例，包含所有配置的安全过滤规则
                     return http.build();

       };
}
