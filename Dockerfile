## using multistage docker build for speed
## temp container to build
FROM eclipse-temurin:21-alpine AS temp_build_image

ENV APP_HOME=/usr/app/
WORKDIR $APP_HOME

COPY . $APP_HOME

RUN chmod +x ./gradlew
RUN ./gradlew -q build || return 0

## actual container
FROM eclipse-temurin:21-alpine
LABEL author="Dusty Murray <Dusty.Murray@opuscapita.com>"

RUN apk add --no-cache curl

# https://github.com/prometheus/jmx_exporter
ADD https://repo1.maven.org/maven2/io/prometheus/jmx/jmx_prometheus_javaagent/0.14.0/jmx_prometheus_javaagent-0.14.0.jar /opt/jmx_prometheus_javaagent.jar
COPY jmx_exporter_config.yml /opt/
RUN chmod 777 /opt/jmx_prometheus_javaagent.jar

## setting heap size automatically to the container memory limits
ENV JAVA_OPTS="\
 -XX:+UseContainerSupport\
 -XX:MaxRAMPercentage=75.0\
 -XshowSettings:vm\
 -javaagent:/opt/jmx_prometheus_javaagent.jar=3121:/opt/jmx_exporter_config.yml"

ENV APP_HOME=/usr/app/
WORKDIR $APP_HOME

RUN mkdir as4data
RUN mkdir generated

COPY application.properties /usr/app/application.properties
COPY --from=temp_build_image $APP_HOME/build/libs/edelivery-croatia-ap-outbound.jar .

HEALTHCHECK --interval=15s --timeout=30s --start-period=40s --retries=15 \
  CMD curl --silent --fail http://localhost:80/api/health/check || exit 1

EXPOSE 80
EXPOSE 3121
ENTRYPOINT exec java $JAVA_OPTS -jar edelivery-croatia-ap-outbound.jar
