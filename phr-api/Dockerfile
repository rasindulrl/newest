FROM ubuntu:22.04

# Update the package manager and install necessary tools
RUN apt-get update && \
    apt-get install -y openjdk-17-jdk git maven

# Set environment variables
ENV JAVA_HOME /usr/lib/jvm/java-17-openjdk-amd64
ENV M2_HOME /usr/share/maven

# Add Maven and Git binaries to the PATH
ENV PATH=$PATH:$JAVA_HOME/bin:$M2_HOME/bin

# Expose the application port of java application to external
EXPOSE 6070


# Copy the startup script into the container
COPY startup.sh /usr/local/bin/startup.sh

# Make the startup script executable
RUN chmod +x /usr/local/bin/startup.sh

# Run the startup script on container startup
RUN /usr/local/bin/startup.sh




