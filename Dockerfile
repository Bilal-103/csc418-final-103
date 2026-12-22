# Runtime image only: run "mvn package" first to create the jar.
FROM amazoncorretto:17-alpine
WORKDIR /app
COPY target/shopcalc.jar app.jar
EXPOSE 8080
USER nobody
ENTRYPOINT ["java", "-jar", "app.jar"]
