ARG  ALPINE_VER=3.24.4
ARG   GLIBC_VER=2.39
ARG     GCC_VER=14.1.0
ARG   BUILD_DIR=/tmp/build/glibc-"${GLIBC_VER}"
ARG INSTALL_DIR=/tmp/install-glibc-"${GLIBC_VER}"
ARG    LOGS_DIR=/tmp/logs
ARG   GLIBC_TAR="${INSTALL_DIR}"-linux-x86_64.tar.gz
# Baked our cake, now we get to eat it.
FROM kohirens/gnu-gcc:${GCC_VER}-alpine${ALPINE_VER} AS gcc

# Baked our GNU gcc cake into the build environment, and now we get to eat it
# too.
FROM kohirens/gnu-build-env:alpine${ALPINE_VER} AS base

ARG ALPINE_VER
ARG GLIBC_VER
ARG GCC_VER
ARG BUILD_DIR
ARG INSTALL_DIR
ARG LOGS_DIR

ENV BUILD_DIR=${BUILD_DIR}
ENV GLIBC_VER=${GLIBC_VER}
ENV INSTALL_DIR=${INSTALL_DIR}
ENV LOGS_DIR=${LOGS_DIR}

COPY --from=gcc /tmp/install-gcc-"${GCC_VER}"-linux-x86_64.tar.gz /tmp
COPY --from=gcc /usr/local/lib/libintl.so.8  /usr/local/lib

WORKDIR /tmp/src

RUN apk del .build.deps.gpp \
 && tar x -zvf /tmp/install-gcc-${GCC_VER}-linux-x86_64.tar.gz \
    -C / --strip-components 2 \
 && gcc --version \
 && g++ --version \
 && ld --version \
 && make --version \
 && mkdir -p "${INSTALL_DIR}" -p "${LOGS_DIR}"

FROM base AS download

# Its way faster to downlaod the tar over cloning the Git repo.
RUN wget https://ftp.gnu.org/gnu/glibc/glibc-"${GLIBC_VER}".tar.xz \
 && wget https://ftp.gnu.org/gnu/glibc/glibc-"${GLIBC_VER}".tar.xz.sig \
 && tar -xf glibc-"${GLIBC_VER}".tar.xz

COPY --chmod=+x ./start.sh /usr/local/bin

ENTRYPOINT [ "sh" ]

FROM download AS configure

WORKDIR ${BUILD_DIR}

RUN /tmp/src/glibc-"${GLIBC_VER}"/configure --prefix=/usr \
    --enable-stack-protector=strong \
    --disable-werror \
 && cp ./config.log "${LOGS_DIR}"

FROM configure AS build

RUN make -j"$(nproc)" > "${LOGS_DIR}"/make-glibc-"${GLIBC_VER}".log

FROM build AS package

ARG GLIBC_TAR

RUN make install DESTDIR="${INSTALL_DIR}" > ${LOGS_DIR}/make-install-glibc-"${GLIBC_VER}".log \
 && tar -cz -f "${GLIBC_TAR}" "${INSTALL_DIR}"

FROM alpine:${ALPINE_VER} AS install

WORKDIR /tmp

ARG ALPINE_VER
ARG GLIBC_VER
ARG GLIBC_TAR
ARG LOGS_DIR

COPY --from=configure "${LOGS_DIR}"/*.log         "${LOGS_DIR}"/
COPY --from=build     "${LOGS_DIR}"/*.log         "${LOGS_DIR}"/
COPY --from=package   "${LOGS_DIR}"/*.log         "${LOGS_DIR}"/
COPY --from=package   "${GLIBC_TAR}"              /tmp
COPY --from=package   /usr/local/lib64/libstd*    /usr/local/lib64/
COPY --from=gcc       /usr/local/lib64/libgcc_s.* /usr/local/lib64/

RUN tar x -zvf "${GLIBC_TAR}" -C / --strip-components 2 \
 && test -f /usr/lib64/libc.so \
 && test -f /lib64/ld-linux-x86-64.so.2 \
 && ln -s /usr/local/lib64/libstdc++.so.6.0.33 /usr/lib64/libstdc++.so.6 \
 && ln -s /usr/local/lib64/libgcc_s.so.1 /usr/lib64/libgcc_s.so.1 \
 && ln -s /lib/libc.musl-x86_64.so.1 /usr/lib64/libc.musl-x86_64.so.1

COPY --chmod=+x ./start.sh /usr/local/bin
ENTRYPOINT [ "start.sh" ]
