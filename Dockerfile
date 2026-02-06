# ---------- Tomcat ----------
FROM tomcat:8.5-jdk8

# Remove default apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Install Ant
RUN apt-get update && apt-get install -y ant

# Copy project
COPY . /app
WORKDIR /app

# Build WAR
RUN ant clean dist

# Copy generated WAR to Tomcat
RUN cp dist/*.war /usr/local/tomcat/webapps/ROOT.war

# Expose port
EXPOSE 8080

CMD ["catalina.sh", "run"]
