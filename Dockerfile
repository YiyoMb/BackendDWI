# Dockerfile corregido
FROM eclipse-temurin:17-jdk-alpine AS builder

WORKDIR /app

# Instalar Maven
RUN apk add --no-cache maven

# Copiar archivos de configuración Maven
COPY BACKEND/pom.xml .

# Descargar dependencias (aprovecha cache de Docker)
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY BACKEND/src/ src/

# Compilar aplicación
RUN mvn clean package -DskipTests -B

# Segunda etapa - Runtime
FROM eclipse-temurin:17-jre-alpine

# Crear usuario no-root para seguridad
RUN addgroup -g 1001 -S spring && \
    adduser -S spring -u 1001 -G spring

WORKDIR /app
USER spring

# Copiar JAR desde la etapa builder
COPY --from=builder --chown=spring:spring /app/target/*.jar app.jar

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=60s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:8080/actuator/health || exit 1

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/app/app.jar"]