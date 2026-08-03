#!/bin/bash

java -Xms2G -Xmx2G -jar paper.jar nogui &
SERVER_PID=$!

python3 server.py

kill $SERVER_PID
