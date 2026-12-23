# Deployment

Meeseeks does not require Rust to be installed. [`meeseeks_html5ever`](https://github.com/mischov/meeseeks_html5ever) provides precompiled NIFs, and the right one for your platform is downloaded when it is compiled, so the environment where you compile needs to be able to download files from GitHub.

### Deploying to Alpine Linux

The precompiled NIFs for Alpine need `libgcc`, which Alpine does not include by default. If your Dockerfile is separated into a build stage and a release stage, make sure `libgcc` is installed in the release stage.

```
RUN apk add --no-cache libgcc
```

### Compiling the NIF yourself

If there is no precompiled NIF for your platform, or you do not want to use one, you can [force compilation](https://github.com/mischov/meeseeks_html5ever#dependencies). The Rust compiler must then be [installed](https://www.rust-lang.org/tools/install) wherever Meeseeks is compiled.

With Docker, that means installing Rust in the build stage before running `mix deps.compile`. Rust is not needed in the release stage.

On Alpine, you will also need to have the following environment variable set during the build stage.

```
RUSTFLAGS='--codegen target-feature=-crt-static'
```
