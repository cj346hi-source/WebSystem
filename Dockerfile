# Use a base image that supports systend, for example, Ubuntu
FROM ubuntu: 20.04
# Install necessary packages
RUN apt-get update && \
apt-get install -y shellinabox && \
apt-get install -y systemd && \
apt-get clean && \
rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*
RUN echo 'root:root' | chpasswd
# Expose the web-based terminal Bort
EXPOSE 4208
# Start Shellinabox
CMD["/usr/bin/shellinaboxd","-t", "-s", “/:LOGIN"]
