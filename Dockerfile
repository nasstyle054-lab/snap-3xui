FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Colombo

RUN apt-get update && apt-get install -y \
    curl \
    sudo \
    wget \
    git \
    net-tools \
    &>/dev/null

RUN wget -O /usr/local/bin/ttyd https://github.com/tsl0922/ttyd/releases/download/1.7.3/ttyd.x86_64 && \
    chmod +x /usr/local/bin/ttyd

EXPOSE 10000

CMD ["/usr/local/bin/ttyd", "-p", "10000", "bash"]
