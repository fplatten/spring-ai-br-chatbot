# refresh-aws-env.ps1

# Call AWS STS to get a session token and convert the JSON output to an object
$response = aws sts get-session-token | ConvertFrom-Json

# Extract the Credentials block
$creds = $response.Credentials

# Build the .env file content
$envContent = @"
AWS_ACCESS_KEY_ID=$($creds.AccessKeyId)
AWS_SECRET_ACCESS_KEY=$($creds.SecretAccessKey)
AWS_SESSION_TOKEN=$($creds.SessionToken)
AWS_SESSION_EXPIRATION=$($creds.Expiration)
"@

# Overwrite (or create) the .env file in the script's directory
$envFilePath = Join-Path -Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) -ChildPath ".env"
Set-Content -Path $envFilePath -Value $envContent -Encoding UTF8 -Force

Write-Host "★ .env file updated at $envFilePath"
