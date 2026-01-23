# Service: gateway
# Owner: team-platform
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM eclipse-temurin:21.0.2_13-jdk-jammy AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:21.0.2_13-jre-jammy
WORKDIR /opt/app
COPY --from=build /src/target/gateway.jar /opt/app/gateway.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/gateway.jar"]
