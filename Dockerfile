# Respira Belleza · imagen para Render (usa el JAR ya compilado en deploy/app.jar)
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY deploy/app.jar /app/app.jar
COPY deploy/start.sh /app/start.sh
RUN chmod +x /app/start.sh && mkdir -p /app/uploads
# Memoria ajustada al plan gratuito (512 MB)
ENV JAVA_TOOL_OPTIONS="-Xmx300m -Xss512k -XX:MaxMetaspaceSize=150m -XX:+UseSerialGC -XX:TieredStopAtLevel=1" \
    TZ=America/Lima
EXPOSE 10000
CMD ["/app/start.sh"]
