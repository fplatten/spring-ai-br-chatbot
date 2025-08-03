Basic implementation of a Chatbot using Spring AI to connect to AWS Bedrock and supports markdown display, streaming API, and session based chat history.

Set these 3 values.

```
spring.ai.bedrock.aws.access-key=${AWS_ACCESS_KEY_ID}
spring.ai.bedrock.aws.secret-key=${AWS_SECRET_ACCESS_KEY}
spring.ai.bedrock.aws.session-token=${AWS_SESSION_TOKEN}
```

To get these values run the aws CLI command ```sts get-session-token``` 

There is a helper PowerShell script refresh-aws-env.ps1 which runs this command and parses the JSON into a .env file
