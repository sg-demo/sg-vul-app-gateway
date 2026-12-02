# Service: gateway
# Owner: team-platform
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:21.0.13.1_2-jdk-noble AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:21.0.13.1_2-jre-noble
WORKDIR /opt/app
COPY --from=build /src/target/gateway.jar /opt/app/gateway.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/gateway.jar"]
