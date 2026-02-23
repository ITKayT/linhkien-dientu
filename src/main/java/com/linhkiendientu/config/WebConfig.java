package com.linhkiendientu.config;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        // Cấu hình: Đường dẫn /images/** sẽ trỏ tới thư mục trên ổ cứng
        registry.addResourceHandler("/images/**")
                .addResourceLocations("file:D:/JavaNangCao/Images_KayTStore/");
    }
}