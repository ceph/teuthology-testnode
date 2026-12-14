# teuthology-testnode
[![build_and_push](https://github.com/ceph/teuthology-testnode/actions/workflows/build_and_push.yml/badge.svg)](https://github.com/ceph/teuthology-testnode/actions/workflows/build_and_push.yml)

This repository contains the source for a container image. It is intended to be used with [ceph-devstack](https://github.com/zmc/ceph-devstack).

The image is based on Rocky Linux 10 (`quay.io/rockylinux/rockylinux:10`) and is
built for `linux/amd64` and `linux/arm64`. Note that RHEL-compatible 10.x
distributions require an x86-64-v3 capable CPU on amd64.

On startup, each testnode registers itself with paddles as machine type
`testnode`, using `os_type` and `os_version` derived from `/etc/os-release`:

| Base image    | `os_type` | `os_version`                    |
|---------------|-----------|---------------------------------|
| Rocky Linux   | `rocky`   | major version only, e.g. `10`   |
| AlmaLinux     | `alma`    | major version only, e.g. `10`   |
| CentOS Stream | `centos`  | `<major>.stream`, e.g. `9.stream` |
| anything else | `$ID`     | `$VERSION_ID`                   |

Jobs must therefore be scheduled with a matching distro, e.g.
`--distro rocky --distro-version 10`.
