# ===== 构建阶段 =====
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app

# 先复制pom.xml，利用Docker缓存层加速构建
COPY pom.xml .
RUN mvn dependency:go-offline -q

# 复制源码并构建
COPY src ./src
RUN mvn clean package -DskipTests -q

# ===== 运行阶段 =====
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# 创建非root用户（安全最佳实践）
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

# 复制构建产物
COPY --from=builder /app/target/*.jar app.jar

# 创建上传目录
RUN mkdir -p /app/uploads && chown -R appuser:appgroup /app

USER appuser

EXPOSE 8080

# JVM优化参数（容器环境）
ENTRYPOINT ["java", \
  "-XX:+UseContainerSupport", \
  "-XX:MaxRAMPercentage=75.0", \
  "-Djava.security.egd=file:/dev/./urandom", \
  "-jar", "app.jar"]
