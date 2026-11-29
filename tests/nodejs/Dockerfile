FROM gnu-glibc:dev

ARG NODE_VER=v20.2.0
ARG NODE_DISTRO=linux-x64
ARG NODE_HOME=/usr/local/lib/nodejs

ENV SHELL=/bin/sh

# Node requires version information to be present in libstdc++.so.6. Will need
# to build gcc and then that lib in order to get it. A project for another day.

WORKDIR /tmp

RUN wget https://nodejs.org/dist/${NODE_VER}/node-${NODE_VER}-${NODE_DISTRO}.tar.xz \
 && mkdir -p "${NODE_HOME}" \
 && tar -vxf node-${NODE_VER}-${NODE_DISTRO}.tar.xz -C /usr/local/lib/nodejs
 #&& rm -f node-${NODE_VER}-${NODE_DISTRO}.tar.xz

ENV PATH=${NODE_HOME}/node-${NODE_VER}-${NODE_DISTRO}/bin:${PATH}

RUN node --version
