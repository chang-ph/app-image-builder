FROM ubuntu:20.04

WORKDIR /app

RUN apt update 
RUN apt install -y git
RUN apt install -y xz-utils
RUN apt install -y wget
RUN apt install -y file
RUN cd /app && wget -q "https://github.com/AppImageCrafters/appimage-builder/releases/download/v1.0.3/appimage-builder-1.0.3-x86_64.AppImage" -O appimage-builder \
    && chmod +x appimage-builder && ./appimage-builder --appimage-extract && rm appimage-builder \
    && wget -q https://github.com/pkgforge-dev/appimagetool-uruntime/releases/download/continuous/appimagetool-x86_64.AppImage -O /usr/local/bin/appimagetool \
    && chmod +x /usr/local/bin/appimagetool

COPY ./entry.sh ./entry.sh
ENTRYPOINT ["bash", "/app/entry.sh"]
