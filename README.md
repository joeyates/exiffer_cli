# ExifferCli

A command-line interface to the Exiffer library.

## About

The compiled program is a Linux binary

# Build

## Prerequisites

- [asdf](https://asdf-vm.com/) version manager
- Zig (for cross-compilation)
- XZ compression utility

## Setup

Install required tools:

```sh
asdf install
```

This will install Zig 0.13.0 as specified in `.tool-versions`.

## Building a Standalone Executable

Build a standalone Linux x86_64 executable:

```sh
MIX_ENV=build mix release
```

The standalone `exiffer_linux` executable will be created in `burrito_out/`.
