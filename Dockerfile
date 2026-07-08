FROM erlang:22.3.4.15

ENV MZBENCH_REV="27fd1910293d12223c60a8b7bb5ef8abe8e918b8"

ARG DEBIAN_FRONTEND=noninteractive

USER root

RUN git config --global url."https://github.com/".insteadOf git://github.com/

# 1. Clean and set sources to Buster Archives
RUN echo "deb http://archive.debian.org/debian buster main" > /etc/apt/sources.list && \
    echo "deb http://archive.debian.org/debian-security buster/updates main" >> /etc/apt/sources.list && \
    echo "Acquire::Check-Valid-Until \"false\";" > /etc/apt/apt.conf.d/99no-check-valid-until

# 2. Update and Install using the correct flags for Debian 10
RUN apt-get update -y -o Acquire::AllowInsecureRepositories=true || true

RUN apt-get install -y --allow-unauthenticated \
    vim \
    rsync \
    net-tools \
    libtinfo5 \
    && apt-get clean

RUN curl https://bootstrap.pypa.io/pip/2.7/get-pip.py -o get-pip.py \
    && python get-pip.py \
    && rm get-pip.py

RUN cd / \
    && mkdir app \
    && cd app \
    && git clone https://github.com/rouvenR/mzbench \
    && cd mzbench \
    && git checkout $MZBENCH_REV \
    && pip install -r requirements.txt

RUN cd / \
    && git clone https://github.com/rouvenR/vmq_mzbench.git

RUN cd /tmp && \
    git clone https://github.com/rouvenR/rebar3.git && \
    cd rebar3 && \
    git checkout 3.15.2 && \
    ./bootstrap && \
    cp rebar3 /vmq_mzbench/ && \
    cd /vmq_mzbench/ && \
    chmod +x rebar3 && \
    ./rebar3 get-deps && \
    ./rebar3 compile

RUN rm -rf /tmp

RUN sed -i '3i make_install(rsync = "/vmq_mzbench/", exclude = ["deps"])' /vmq_mzbench/scenarios/1_to_1.bdl

COPY ./server.config /etc/mzbench/server.config
EXPOSE 4800

CMD ["/bin/sh", "-c", "/app/mzbench/bin/mzbench start_server --config /etc/mzbench/server.config; tail -f /dev/null"]