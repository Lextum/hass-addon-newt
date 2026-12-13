ARG BUILD_FROM
FROM $BUILD_FROM

LABEL org.opencontainers.image.source=https://github.com/Lextum/hass-addon-newt

# Set shell
SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# Pangolin CLI (https://github.com/fosrl/cli). `pangolin up site` runs the
# Newt site tunnel embedded in the CLI and accepts the same flags as newt.
ARG PANGOLIN_CLI_VERSION="0.24.3"
ARG BUILD_ARCH
RUN \
    case "$BUILD_ARCH" in \
      aarch64) asset="pangolin-cli_linux_arm64" ;; \
      amd64)   asset="pangolin-cli_linux_amd64" ;; \
      armv7)   asset="pangolin-cli_linux_arm32" ;; \
      *) echo "Unsupported architecture: $BUILD_ARCH" >&2; exit 1 ;; \
    esac \
    && curl -fsSL -o /usr/bin/pangolin \
      "https://github.com/fosrl/cli/releases/download/${PANGOLIN_CLI_VERSION#v}/${asset}" \
    && chmod a+x /usr/bin/pangolin

# Disable the CLI's built-in self-update: it would overwrite the binary inside
# the container. Updates ship as new add-on versions instead.
ENV NEWT_SYSTEM_SUBSTRATE="CONTAINER"

COPY run.sh /
RUN chmod a+x /run.sh

CMD ["/run.sh"]
