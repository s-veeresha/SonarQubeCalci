
FROM eclipse-temurin:25-jre

WORKDIR /app

COPY target/calculator-1.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-cp", "app.jar", "com.example.Calculator"]
