package com.culture.chatbot;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

import java.util.Map;

@SpringBootApplication
public class SpringAiChatbotApplication {

	public static void main(String[] args) {

		Map<String, String> env = System.getenv();

		// Loop through the map’s entry set
		for (Map.Entry<String, String> entry : env.entrySet()) {
			String name  = entry.getKey();
			String value = entry.getValue();
			System.out.printf("%s=%s%n", name, value);
		}

		SpringApplication.run(SpringAiChatbotApplication.class, args);
	}

}
