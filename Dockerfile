FROM ghcr.io/jqlang/jq:1.8.2 AS jq

FROM quay.io/buildah/stable:v1.46.1 AS buildah

RUN rm -f /usr/share/containers/registries.conf.d/*

COPY --from=jq /jq /usr/local/bin/jq

COPY --chmod=111 build.sh /usr/local/bin/build.sh
COPY ./registries.conf /usr/share/containers/registries.conf

ENTRYPOINT [ "build.sh" ]
