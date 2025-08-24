#!/bin/bash

# Create repository copying path directory if not existing
if [ ! -d "/root/echanneling_phr_api" ]; then
    mkdir -p /echanneling_phr_api
fi

USERNAME="Shashika1992"
APP_PASSWORD="DaFF5WP7vCuKbN9evNeZ"
TOKEN="ATCTT3xFfGN027a8qLEJRiJ0mi0HzJtpS8zfXKM8rNHVyLqhsB7r0BEmAqkwbbu0llqj446ZwP0y3lepi-usmwPlbsEk_Qne23KQEEBLdhW814YN089ddnzxIkRiE32pkT1-_J6Vah-f9lcgcM3VyBRe1PqVfcoqoFlM0ZARiTMujoipmAsHT8E=94864C91"
REPO_NAME="e_channeling_api_builds"

# Set your Bitbucket repository URL and the directory to clone it into
REPO_URL="https://$USERNAME:$APP_PASSWORD@bitbucket.org/$USERNAME/e_channeling_api_builds.git"
#REPO_URL="https://x-token-auth:$TOKEN@bitbucket.org/$USERNAME/$REPO_NAME.git"
DEST_DIR="/root/echanneling_phr_api"
#JAR_FILE_LOCATION="/root/echanneling_phr_api/e_channeling_api_builds/target"


# Clone the repository with the SSH key
git clone $REPO_URL $DEST_DIR
#git clone

# Pull any changes from the remote repository
cd $DEST_DIR
git pull

## Go to jar file location & run it
#
#cd $DEST_DIR/target
#nohup java -jar api-0.0.1-SNAPSHOT.jar &





