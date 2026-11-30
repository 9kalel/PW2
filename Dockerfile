FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=America/Sao_Paulo

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        ca-certificates mono-devel mono-fastcgi-server4 python3 tzdata \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --uid 10001 nexo

WORKDIR /var/www/nexo
COPY App_Code/ ./App_Code/
COPY Controls/ ./Controls/
COPY public/ ./public/
COPY *.aspx *.master *.cs Web.config ./
COPY docker/app/prepare.py docker/app/configure.py docker/app/entrypoint.sh /usr/local/lib/nexo/

# Compila as classes compartilhadas durante o build para detectar APIs ausentes.
# A DLL de verificação não vai para Bin: App_Code é compilado pelo ASP.NET.
RUN mcs -sdk:4.7.2 -target:library -out:/tmp/nexo-app-code.dll \
        -r:System.Web -r:System.Configuration -r:System.Data -r:System.Core App_Code/*.cs \
    && rm /tmp/nexo-app-code.dll \
    && python3 /usr/local/lib/nexo/prepare.py /var/www/nexo \
    && chown -R nexo:nexo /var/www/nexo

USER nexo
EXPOSE 9000
ENTRYPOINT ["/bin/sh", "/usr/local/lib/nexo/entrypoint.sh"]
CMD ["fastcgi-mono-server4", "/applications=/:/var/www/nexo/", "/socket=tcp:0.0.0.0:9000", "/stoppable=False"]
