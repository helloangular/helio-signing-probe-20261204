FROM busybox:1.36
COPY README.md /README.md
CMD ["cat", "/README.md"]
