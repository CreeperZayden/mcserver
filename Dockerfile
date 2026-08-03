FROM eclipse-temurin:25-jre

WORKDIR /minecraft

RUN apt update && apt install -y wget

RUN wget -O paper.jar https://api.papermc.io/v2/projects/paper/versions/26.2/builds/92/downloads/paper-26.2-92.jar

COPY eula.txt .
COPY server.properties .

EXPOSE 25565

CMD ["java", "-Xms2G", "-Xmx2G", "-jar", "paper.jar", "nogui"]
