package com.aiprompt;

import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

/**
 * AI Prompt Tool Application Entry
 */
@SpringBootApplication
@MapperScan("com.aiprompt.mapper")
public class AiPromptApplication {

    public static void main(String[] args) {
        SpringApplication.run(AiPromptApplication.class, args);
        System.out.println("===========================================");
        System.out.println("AI Prompt Tool started successfully!");
        System.out.println("===========================================");
    }
}
