FROM eclipse-temurin:21-jre-alpine

COPY app.jar app.jar

# Exponemos el puerto estándar
EXPOSE 8080

# Limitamos la RAM a 350MB para evitar reinicios en el plan gratuito de Render (512MB)
ENTRYPOINT ["sh", "-c", "java -Xmx350m -Xms256m -Dserver.port=${PORT:-8080} -jar app.jar"]