#Download Nodejs image from docker (lts-hydrogen)
FROM node:lts-hydrogen

# LABEL about the custom image
LABEL maintainer="admin@effecivesolutions.lk"
LABEL version="1.0"
LABEL description="This is a custom Docker Image for node 18.x"

# Disable Prompt During Packages Installation
ARG DEBIAN_FRONTEND=noninteractive

# Update Ubuntu Software repository
RUN apt-get update && apt-get install -y \
curl git
CMD /bin/bash

# Copy the startup script into the container
COPY startup.sh /usr/local/bin/startup.sh

# Make the startup script executable
RUN chmod +x /usr/local/bin/startup.sh

# Run the startup script on container startup
RUN /bin/bash -c "/usr/local/bin/startup.sh"

