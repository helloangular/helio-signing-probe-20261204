FROM busybox:1.36
LABEL org.opencontainers.image.source=https://github.com/helloangular/helio-signing-probe-20261204
COPY README.md /README.md
CMD ["cat", "/README.md"]
