FROM eclipse-temurin:25-jre

WORKDIR /minecraft

RUN apt update && apt install -y python3 python3-pip wget

RUN pip3 install flask --break-system-packages

RUN wget -O paper.jar https://fill-data.papermc.io/v1/objects/059d00bbce0fa1707739618b3276f5c80b9655dc0f964306fa799a9c7cb01cc2/paper-26.2-92.jar

COPY . .

EXPOSE 25565 10000

CMD ["bash", "start.sh"]
