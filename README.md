# Docker Build GNU  C Library for Alpine

This project is meant to produce GNU  C Library artifacts for public consumption for
their own benevolent/nefarious purposes.

It is an Alpine container that automates building artifacts from
[GNU C Library source] for use in other Alpine containers.


NOTICE: This environment recursively uses GCC that it builds itself. You
see the joke is that `Glibc` is built by `GCC`, which requires `Glibc`. in order
to build newer versions of `Glibc`. :S Funny right!

See `GNU C Library` corresponding version release notes, as some older
deprecated functions may not be available.

WARNING: Testing is critical before taking your app to production.

## Status

[![CircleCI](https://dl.circleci.com/status-badge/img/gh/kohirens/docker-build-gnu-glibc/tree/main.svg?style=svg)](https://dl.circleci.com/status-badge/redirect/gh/kohirens/docker-build-gnu-glibc/tree/main)

## Build Times

| Package | Version | Local Time | CircleCI |
|---------|---------|-------------|----------|
| glibc   | 2.39    | 5.5s        | 620.9s   |

## Backstory

Musl is a replacement for glibc, so why do this?

Sometimes we want to run applications on Alpine that have no Musl support.
These are likely application which only require some `GNU C Library` functions
to be present on the system in order to function fully in an Alpine container,
as long as it can be found on the system.

An additional benefit, is that `GNU C Library` artifacts tend to be only a few
megabytes in size. Given Alpines container images are a standard 5 megabytes,
they will not bloat the size of a container image.

## Usage

You can even copy the glibc files right from the image layer into your own
image.

```Docker
ARG ALPINE_VER="3.24.4"
ARG GLIBC_VER="2.39"

COPY --from=kohirens/gnu-glibc:${ALPINE_VER}-${GLIBC_VER} /usr/glibc-${GLIBC_VER} /whatever-directory-you-want
```

For Docker image tags see [kohirens/gnu-glibc].

## About C Library Files

This container has the glibc files installed with the `--prefix=/usr` which
places the files in the `/usr` as recommended by the GNU C Library
documentation. Which has a wonderful effect. The C Libary can be installed
alongside Musl without causing problems, unless you install the musl-dev
headers. Plush they can belocates in easli by applications that require them.
Also trying to install in `/usr/local` would have meant disabling sanity
checks, even though that is the default location.
In some cases you may still need to set `LD_LIBRARY_PATH` if your application
cannot find them.

This setup has allowed us to run application like AWS CLI v2 and NodeJS 20+.
Our testing of these application is not by any means exhaustive or complete.
Please check that this works before deploying anything to production.

## Resources

* [Glibc Installation HOWTO by Kai Schlachter]

## Build Info

Estimated Build Time: ~300 seconds
New Estimated Build Time: ~250 seconds

### Build System Specs

This is the system I started this project on.

**Container**

| Label     | Description   |
|-----------|---------------|
| Guest OS  | Alpine 3.19.1 |
| Resources | 3 CPUs, 100MB |

**Host System**

| Label         | Description                                       |
|---------------|---------------------------------------------------|
| Device name   | PC                                                |
| Processor     | AMD Ryzen 5 7600 6-Core Processor 3.80 GHz        |
| Installed RAM | 32.0 GB (31.1 GB usable)                          |
| System type   | 64-bit operating system, x64-based processor      |
| Edition       | Windows 11 Pro                                    |
| Version       | 23H2                                              |
| OS build      | 22631.2861                                        |
| Experience    | Windows Feature Experience Pack 1000.22681.1000.0 |
| Docker        | v4.28.9                                           |
| WSL           | 2                                                 |

---

[kohirens/gnu-glibc]: https://hub.docker.com/repository/docker/kohirens/gnu-glibc
[GNU C Library source]: https://github.com/sgerrand/alpine-pkg-glibc
[Glibc Installation HOWTO by Kai Schlachter]: https://tldp.org/HOWTO/html_single/Glibc-Install-HOWTO/
