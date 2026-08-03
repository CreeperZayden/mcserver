FROM eclipse-temurin:25-jre

WORKDIR /minecraft

RUN apt update && apt install -y python3 python3-pip wget

RUN pip3 install flask --break-system-packages

RUN wget -O paper.jar https://api.papermc.io/v2/projects/paper/versions/26.2/builds/92/downloads/paper-26.2-92.jar

COPY . .

EXPOSE 25565 10000

CMD ["bash", "start.sh"]
