FROM tangramor/slidev

ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG SLIDEV_THEMES

ENV SLIDEV_THEMES=${SLIDEV_THEMES:-"@slidev/theme-default @slidev/theme-seriph"}

LABEL org.opencontainers.image.created=${IMAGE_CREATED}
LABEL org.opencontainers.image.authors="Giorgiolino <https://github.com/giorgiolino>"
LABEL org.opencontainers.image.url="gitlab.com/gknb/slidev-builder"
LABEL org.opencontainers.image.source="gitlab.com/gknb/slidev-builder"
LABEL org.opencontainers.image.revision=${IMAGE_REVISION}

# Copy files
COPY ./rootfs /

# Install slidev
RUN npm install -g @slidev/cli

# Install slidev themes
RUN npm install -g ${SLIDEV_THEMES}