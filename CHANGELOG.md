# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.39.9000] - 2026-12-04

### Changed

- CI Pipeline

## [2.39.9000] - 2026-12-01

### Changed

- CI Pipeline
- Optimize Image Build
- Rename to docker-build-gnu-glic

### Fixed

- Push Image and Publish Artifacts
- Environment Variables
- Tagged Release
- Tagging Release

<a name="unreleased"></a>
## [Unreleased]


<a name="0.2.4"></a>
## [0.2.4] - 2024-03-27

<a name="0.2.3"></a>
## [0.2.3] - 2024-03-26
### Changed
- Move To Kohirens GLibC Build

### Fixed
- Testing Publish Image


<a name="0.2.2"></a>
## [0.2.2] - 2023-08-27
### Changed
- Default to Alpine 3.18


<a name="0.2.1"></a>
## [0.2.1] - 2023-07-18
### Fixed
- Release


<a name="0.2.0"></a>
## [0.2.0] - 2023-07-18
### Changed
- Cleaned Up Docker Image

### Fixed
- Vanilla GLibC Missing Symlink To LD-Lib64


<a name="0.1.4"></a>
## [0.1.4] - 2023-01-21
### Fixed
- Docker Publish On Tag Release


<a name="0.1.3"></a>
## [0.1.3] - 2023-01-21
### Changed
- Updated Documentation


<a name="0.1.2"></a>
## [0.1.2] - 2023-01-21
### Changed
- Upgraded To Alpine Versuib 3.17
- Push Additional Tag Prefixed with Alping Version
- Reduced Docker Image Layers
- Parameterize Alpine Version

### Fixed
- Building Docker Image
- Building Release Image

### Removed
- Installtions libstdc++ and ca-certificates


<a name="0.1.1"></a>
## [0.1.1] - 2022-10-31
### Changed
- Match Release Semver To GLibC


<a name="0.1.0"></a>
## 0.1.0 - 2022-10-30
### Added
- Docket Target dev

### Fixed
- Addded Mising Script

### Removed
- Setting LD_LIBRARY_PATH Environmemtn Variable


[Unreleased]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.2.4...HEAD
[0.2.4]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.2.3...0.2.4
[0.2.3]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.2.2...0.2.3
[0.2.2]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.2.1...0.2.2
[0.2.1]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.2.0...0.2.1
[0.2.0]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.1.4...0.2.0
[0.1.4]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.1.3...0.1.4
[0.1.3]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.1.2...0.1.3
[0.1.2]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.1.1...0.1.2
[0.1.1]: https://github.com/kohirens/docker-alpine-glib.git/compare/0.1.0...0.1.1
