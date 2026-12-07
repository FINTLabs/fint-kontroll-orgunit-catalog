FROM gradle:8.14.8-jdk25 AS builder
USER root
COPY . .
RUN gradle -x test --no-daemon build

FROM gcr.io/distroless/java25@sha256:2b69a4e2c905ec18cdf267f4b3821ac9feaf737dae588a190f918079b380e434
ENV JAVA_TOOL_OPTIONS -XX:+ExitOnOutOfMemoryError
COPY --from=builder /home/gradle/build/libs/fint-kontroll-orgunit-catalog-*.jar /data/app.jar
CMD ["/data/app.jar"]
