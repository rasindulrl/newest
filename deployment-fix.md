# Keycloak Theme Deployment Fix

## Issue
Your Keycloak theme changes are not showing after deployment due to theme caching.

## Solution Commands

### 1. Deploy with Cache Disabled
When copying your theme and restarting the container, use these commands to disable theme caching:

```bash
# Copy your theme
scp "C:\Users\CodeR\Downloads\keycloak-26.3.1\keycloak-26.3.1\themes\ec1.zip" emr@172.26.243.28:~
unzip ~/ec1.zip
sudo docker cp ~/ec1 keycloak-keycloak_demo-1:/opt/keycloak/themes/

# Restart with theme caching disabled
sudo docker restart keycloak-keycloak_demo-1
```

### 2. Alternative: Clear Theme Cache
If the above doesn't work, you can clear the theme cache manually:

```bash
# Enter the container
sudo docker exec -it keycloak-keycloak_demo-1 bash

# Clear theme cache
rm -rf /opt/keycloak/lib/lib/main/org.keycloak.keycloak-themes-*.jar
rm -rf /tmp/kc-gzip-cache/

# Exit container
exit

# Restart container
sudo docker restart keycloak-keycloak_demo-1
```

### 3. Verify Theme Deployment
After restarting, check if your theme files are properly deployed:

```bash
# Check if theme exists
sudo docker exec keycloak-keycloak_demo-1 ls -la /opt/keycloak/themes/

# Check specific theme files
sudo docker exec keycloak-keycloak_demo-1 ls -la /opt/keycloak/themes/ec/login/
```

### 4. Keycloak Admin Console Steps
1. Log into Keycloak Admin Console
2. Go to your realm
3. Navigate to **Realm Settings** > **Themes**
4. Set **Login Theme** to `ec`
5. Click **Save**
6. Clear your browser cache (Ctrl+F5)
7. Test the registration page

### 5. Docker Compose Modification
Your current docker-compose.yml already has the correct cache-disabling flags:
```yaml
command: start-dev --proxy edge --hostname idp.ezchannelling.com --spi-theme-static-max-age -1 --spi-theme-cache-themes false --spi-theme-cache-templates false
```

This should prevent theme caching issues.

## Local Development Setup

To run this locally for development:

### Option 1: Local Keycloak with Docker
```bash
# Create a local docker-compose.yml
version: '3.8'
services:
  keycloak:
    image: quay.io/keycloak/keycloak:latest
    command: start-dev --spi-theme-static-max-age -1 --spi-theme-cache-themes false --spi-theme-cache-templates false
    environment:
      KEYCLOAK_ADMIN: admin
      KEYCLOAK_ADMIN_PASSWORD: admin
      KC_DB: dev-file
    ports:
      - "8080:8080"
    volumes:
      - ./themes:/opt/keycloak/themes
      - ./providers:/opt/keycloak/providers

# Run locally
docker-compose up
```

### Option 2: Keycloak Development Mode
```bash
# Download Keycloak
wget https://github.com/keycloak/keycloak/releases/download/26.0.7/keycloak-26.0.7.zip
unzip keycloak-26.0.7.zip
cd keycloak-26.0.7

# Copy your themes
cp -r /path/to/your/themes ./themes/

# Start in development mode
./bin/kc.sh start-dev --spi-theme-static-max-age -1 --spi-theme-cache-themes false --spi-theme-cache-templates false
```

## Troubleshooting

### If theme still doesn't show:
1. Check browser developer tools for 404 errors on CSS/JS files
2. Verify file permissions in the container
3. Check Keycloak logs for theme-related errors
4. Try using a different theme name to rule out caching issues

### Common Issues:
- **File permissions**: Ensure theme files have correct permissions
- **Theme name mismatch**: Verify theme folder name matches what you set in admin console
- **Browser cache**: Always hard refresh (Ctrl+F5) after theme changes
- **Container restart**: Always restart the container after copying new theme files

## Testing Your Stepper Implementation

1. Navigate to the registration page
2. You should see 5 steps in the stepper
3. Test the flow:
   - Step 1: Enter nationality and mobile number
   - Step 2: Enter OTP (demo - any 6 digits work)
   - Step 3: Select package (Free/Premium)
   - Step 4: Fill personal information
   - Step 5: Review summary and agree to terms

The implementation now matches your screenshots with proper validation and user experience.