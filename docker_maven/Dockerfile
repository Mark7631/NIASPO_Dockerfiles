FROM maven:3.9.6-eclipse-temurin-17
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package
RUN apt-get update && apt-get install -y python3
EXPOSE 8080
CMD java -jar target/docker-maven-demo-1.0-SNAPSHOT.jar && python3 -m http.server 8080
