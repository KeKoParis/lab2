FROM ubuntu:22.04
EXPOSE 5000

RUN apt-get update &&\
    apt-get install python3-venv python3 git -y &&\
    apt-get clean &&\
    git clone https://github.com/KeKoParis/mini-server.git &&\
    cd mini-server &&\
    python3 -m venv .venv &&\
    . .venv/bin/activate &&\
    pip3 install -r requirements.txt

WORKDIR /mini-server

CMD . .venv/bin/activate &&\
    flask --app main run --host=0.0.0.0

