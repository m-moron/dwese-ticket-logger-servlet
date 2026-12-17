# Primera etapa: compilar la aplicación
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Segunda etapa: ejecutar la aplicación con Tomcat
FROM tomcat:11.0-jre21-temurin-noble

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=build /app/target/dwese-ticket-logger-servlet.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
