FROM ubuntu:26.04 
RUN apt-get update
RUN apt-get install -y openjdk-26-jdk
ENV JAVA_HOME /usr
ADD apache-tomcat-10.1.63.tar /root
COPY target/gamutkart.war /root/apache-tomcat-10.1.63/webapps
ENTRYPOINT /root/apache-tomcat-10.1.63/bin/startup.sh && bash
