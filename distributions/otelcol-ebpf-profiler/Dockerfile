FROM alpine:3.25@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc as certs
RUN apk --update add 'ca-certificates>=20261020-r0'


FROM scratch

# By default, requires to run as root or with privileges to see all processes.
ARG USER_UID=0
ARG USER_GID=0
USER ${USER_UID}:${USER_GID}

COPY --from=certs /etc/ssl/certs/ca-certificates.crt /etc/ssl/certs/ca-certificates.crt
COPY --chmod=755 otelcol-ebpf-profiler /otelcol-ebpf-profiler
ENTRYPOINT ["/otelcol-ebpf-profiler"]
EXPOSE 4317 4318 55679
