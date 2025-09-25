#FROM ubuntu:latest
#LABEL authors="rakhm"
#
#ENTRYPOINT ["top", "-b"]

FROM openjdk:21 as build
WORKDIR /app
COPY . ./
RUN microdnf install findutils
RUN chmod +x gradlew
RUN ./gradlew build -x test

FROM openjdk:21-slim
WORKDIR /app
COPY --from=build /app/build/libs/docker-0.0.1-SHAPSHOT.jar .
CMD ["java", "-jar","docker-0.0.1-SHAPSHOT.jar"]
EXPOSE 2017

