FROM ubuntu:22.04

ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8
ENV DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-eo", "pipefail", "-c"]

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    chrpath \
    cmake \
    cpio \
    curl \
    diffstat \
    dosfstools \
    file \
    gawk \
    git \
    git-lfs \
    gperf \
    liblz4-tool \
    locales \
    locales-all \
    mtools \
    ninja-build \
    python3 \
    python3-pip \
    unzip \
    wget \
    xz-utils \
    zstd

RUN locale-gen en_US.UTF-8 && \
    update-locale LANG=en_US.UTF-8

# Install moulin

RUN pip3 install git+https://github.com/xen-troops/moulin@v0.32 --no-cache-dir

# Install protoc

RUN pip3 install google google-api-core pyelftools --no-cache-dir
RUN wget https://github.com/protocolbuffers/protobuf/releases/download/v25.6/protoc-25.6-linux-x86_64.zip -q
RUN unzip protoc-25.6-linux-x86_64.zip -d /usr/local
RUN rm -f protoc3 protoc-25.6-linux-x86_64.zip

# Install python packages
RUN pip3 install pydantic

# Define name for user and uid/gid
ENV USER_NAME=yocto
ARG USER_ID=1000
ARG USER_GID=1000

# Creating the user
RUN groupadd --gid "${USER_GID}" "${USER_NAME}" && \
    useradd \
    --uid ${USER_ID} \
    --gid ${USER_GID} \
    --create-home \
    --shell /bin/bash \
    ${USER_NAME}

USER ${USER_NAME}

WORKDIR /home/yocto/workspace
