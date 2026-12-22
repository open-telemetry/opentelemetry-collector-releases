FROM alpine:3.25@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS certs
RUN apk --update add 'ca-certificates>=20261020-r0'

FROM scratch

ARG USER_UID=10001
ARG USER_GID=10001
USER ${USER_UID}:${USER_GID}

COPY --from=certs /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --chmod=755 otelcol-prometheus /otelcol-prometheus
ENTRYPOINT ["/otelcol-prometheus"]
EXPOSE 4317 4318 8888 8889 13133
