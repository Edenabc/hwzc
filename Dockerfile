# 使用openjdk基础镜像
FROM openjdk:8
# 设置时区
ENV TZ Asia/Shanghai
# 暴露端口
EXPOSE 8081
# 复制jar包到容器中（jar包与Dockerfile同级）
COPY hm-dianping-0.0.1-SNAPSHOT.jar /app.jar
# 设置启动命令
ENTRYPOINT ["java", "-jar", "/app.jar"]