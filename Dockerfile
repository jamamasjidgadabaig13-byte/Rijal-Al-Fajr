# Build stage
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn package -DskipTests -B

# Runtime stage
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/rijal-al-fajr-studio-1.0.0.jar app.jar
RUN mkdir -p /app/data/uploads /app/data/posters /app/data/exports /app/backup-vault

ENV SERVER_PORT=8080
ENV TZ=Asia/Kolkata
EXPOSE 8080

ENTRYPOINT ["sh", "-c", "java -Xmx420m -Dserver.port=${PORT:-8080} -jar /app/app.jar"]
