# escape=`
ARG WIN_VERSION=2019
ARG WIN_VERSION_SHA=sha256:532df2103034c6a66b9356ea3586b7f4147f7020ac4668a0d7cf1ddd0915556e
FROM mcr.microsoft.com/windows/nanoserver:ltsc${WIN_VERSION}@${WIN_VERSION_SHA}

COPY otelcol-contrib.exe ./otelcol-contrib.exe
COPY config.yaml ./config.yaml

ENTRYPOINT ["otelcol-contrib.exe"]
CMD ["--config", "config.yaml"]
EXPOSE 4317 4318 55679
