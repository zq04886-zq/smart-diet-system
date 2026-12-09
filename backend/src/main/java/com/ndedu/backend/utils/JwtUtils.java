package com.ndedu.backend.utils;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import javax.crypto.SecretKey;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;

@Component
public class JwtUtils {
    @Value("${jwt.secret}")
    private String secret;

    @Value("${jwt.expiration}")
    private long expiration;

    public String generateToken(Long userId, String username) {
        Map<String, Object> claims = new HashMap<>();
        claims.put("id", userId);
        claims.put("username", username);
        //创建JWT令牌
        return Jwts.builder()
                .claims(claims) //设置自定义荷载
                .subject(username) //设置主题（用户名）
                .issuedAt(new Date()) //设置签发时间
                .expiration(new Date(System.currentTimeMillis() + expiration)) //设置过期时间（当前时间 + 过期时间）
                .signWith(getKey()) //签名算法
                .compact(); //压缩为字符串
    }

    //生成签名密钥
    private SecretKey getKey() {
        //将密钥转换为字节数组
        byte[] keyBytes = secret.getBytes(StandardCharsets.UTF_8);
        return Keys.hmacShaKeyFor(keyBytes);
    }

    //token的验证
    public boolean validateToken(String token) {
        //解析token
        try {
            parseToken(token);
            //判断token是否过期
            return !isTokenExpired(token);
        } catch (Exception e) {
            return false;
        }
    }

    //从token中获取用户ID
    public Claims parseToken(String token) {
        return Jwts.parser()//创建JWT解析器
                .verifyWith(getKey())//设置签名密钥
                .build()
                .parseSignedClaims(token)//解析token
                .getPayload();//返回Claims对象
    }
    //判断token是否过期
    private boolean isTokenExpired(String token) {
        try {
            Claims claims = parseToken(token);
            return claims.getExpiration().before(new Date());
        } catch (Exception e) {
            return true;
        }
    }
    //获取用户ID
    public Long getUserId(String token) {
              Claims claims = parseToken(token);
              return Long.valueOf(claims.get("id").toString());
    }
    //获取用户名
    public String getUsername(String token) {
              return parseToken(token).getSubject();
    }
}