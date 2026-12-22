FROM scaleway/cli:v2.69.0 AS upstream

FROM alpine:3.23

COPY --from=upstream /usr/bin/scw /scw

RUN apk add --no-cache curl \
    && mkdir /lib64 \
    && ln -s /lib/libc.musl-x86_64.so.1 /lib64/ld-linux-x86-64.so.2

LABEL "name"="action-scw"
LABEL "version"="2.69.0"
LABEL "maintainer"="Marcus More-Thiesen"
LABEL "repository"="https://github.com/marcust/action-scw"
LABEL "homepage"="https://github.com/marcust/action-scw"

COPY entrypoint.sh /
ENTRYPOINT ["/entrypoint.sh"]
CMD [ "help" ]
