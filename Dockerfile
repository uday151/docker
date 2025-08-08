FROM ubuntu:20.04

# Avoid timezone prompt during build
ENV DEBIAN_FRONTEND=noninteractive

# Update packages and set MOTD
RUN apt-get update && \
    apt-get install -y sudo && \
    echo "Hello from Unnati" > /etc/motd && \
    apt-get clean

CMD ["/bin/bash"]
