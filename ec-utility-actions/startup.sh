
#!/bin/bash

# Create repository copying path directory if not existing
if [ ! -d "/root/echanneling_ua" ]; then
    mkdir -p /echanneling_ua
fi

USERNAME="Shashika1992"
APP_PASSWORD="DaFF5WP7vCuKbN9evNeZ"

# Set your Bitbucket repository URL and the directory to clone it into
REPO_URL="https://$USERNAME:$APP_PASSWORD@bitbucket.org/charithprsg/echanelling-utility-actions.git"
DEST_DIR="/root/echanneling_ua"

# Clone the repository with the SSH key
git clone $REPO_URL $DEST_DIR

# Pull any changes from the remote repository
cd $DEST_DIR
git pull

## Go to jar file location & run it
#
cd $DEST_DIR/

# Install node modules for the project
#npm install
#npm run dev &


