FROM debian:stable
LABEL authors="devopst1"
#use run directive to execute commands with &&
RUN apt-get update && apt-get install -y --force-yes apache2
RUN mkdir /myapp1
WORKDIR /myapp1
COPY date.sh .
ADD https://github.com/Mahesh2763/MavenWebAppOne/blob/2825e71cd20d33d1468f5419aa8114b89d592804/Mahesh-dockertest.txt /myapp1/maheshtest1.txt
RUN chmod 777 date.sh
ENV MYAPP=/myapp1
WORKDIR /myapp1
CMD [ "date.sh" ]
ENTRYPOINT [ "date" ]












# FROM debian:stable
# LABEL authors="devopst1"
# RUN apt-get update && apt-get install -y --force-yes apache2
# RUN mkdir /myapp1
# WORKDIR /myapp1
# COPY date.sh .
# ADD https://github.com/Mahesh2763/MavenWebAppOne/blob/2825e71cd20d33d1468f5419aa8114b89d592804/Mahesh-dockertest.txt /myapp1/maheshtest1.txt
# RUN chmod 777 date.sh
# ENV MYAPP=/myapp1
# CMD [ "./date.sh" ]