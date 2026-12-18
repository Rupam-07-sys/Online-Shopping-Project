FROM tomcat:11.0-jdk25-temurin-noble
ENV CATALINA_HOME=/usr/local/tomcat
ENV CATALINA_BASE=/usr/local/tomcat
RUN rm -rf "$CATALINA_HOME/webapps/"*
COPY src/main/webapp/ "$CATALINA_HOME/webapps/ROOT/"
COPY src/main/java/ /tmp/project-java/
RUN mkdir -p "$CATALINA_HOME/webapps/ROOT/WEB-INF/classes" \
    && find /tmp/project-java -type f -name '*.java' > /tmp/java-sources.txt \
    && if [ -s /tmp/java-sources.txt ]; then \
         javac -encoding UTF-8 -cp "$CATALINA_HOME/webapps/ROOT/WEB-INF/lib/*" \
           -d "$CATALINA_HOME/webapps/ROOT/WEB-INF/classes" @/tmp/java-sources.txt; \
       fi \
    && rm -rf /tmp/project-java /tmp/java-sources.txt
COPY deploy/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
