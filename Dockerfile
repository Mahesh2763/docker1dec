FROM almalinux

RUN yum checkupdate -y
RUN yum install httpd -y

# Put a simple page in the Apache default docroot
RUN mkdir -p /var/www/html && \
	echo "welcome to first container webpage using docker" > /var/www/html/index.html

# Enable GPT-5 mini for all clients by default inside the container.
# Consumers of this image can override these at runtime if desired.
ENV DEFAULT_MODEL="gpt-5-mini" ENABLE_GPT5_MINI="true"

EXPOSE 80

# Start httpd in the foreground so the container stays alive
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]
