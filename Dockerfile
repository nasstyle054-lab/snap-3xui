FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Colombo

RUN apt-get update && apt-get install -y \
    curl \
    sudo \
    wget \
    tzdata \
    &>/dev/null

RUN ln -fs /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

RUN wget https://raw.githubusercontent.com/FranzKafkaYu/x-ui/master/install.sh && \
    chmod +x install.sh && \
    ./install.sh

EXPOSE 10000

CMD /usr/local/x-ui/x-ui start && \
    sleep 3 && \
    XUI_PORT=${PORT:-10000} && \
    XUI_USER=${XUI_USERNAME:-admin} && \
    XUI_PASS=${XUI_PASSWORD:-admin123} && \
    /usr/local/x-ui/x-ui setting -username "$XUI_USER" -password "$XUI_PASS" && \
    /usr/local/x-ui/x-ui setting -port "$XUI_PORT" && \
    echo "=========================================" && \
    echo "3X-UI Started on Port: $XUI_PORT" && \
    echo "Username: $XUI_USER" && \
    echo "=========================================" && \
    /usr/local/x-ui/x-ui
