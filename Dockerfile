FROM eclipse-temurin:25-jre

WORKDIR /minecraft

COPY . .

EXPOSE 25565

CMD ["java", "-Xms2G", "-Xmx2G", "-jar", "paper.jar", "nogui"]
