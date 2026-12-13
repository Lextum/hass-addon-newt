#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
set -e

bashio::log.info "Starting Pangolin site tunnel (pangolin up site)..."

# Build command arguments
ARGS=(
    "--id" "$(bashio::config 'id')"
    "--secret" "$(bashio::config 'secret')"
    "--endpoint" "$(bashio::config 'endpoint')"
    "--log-level" "$(bashio::config 'log_level')"
)

# Add DNS if configured
if bashio::config.has_value 'dns' && [ -n "$(bashio::config 'dns')" ]; then
    ARGS+=("--dns" "$(bashio::config 'dns')")
fi

if bashio::config.has_value 'tls_client_cert' && [ -n "$(bashio::config 'tls_client_cert')" ]; then
    ARGS+=("--tls-client-cert" "$(bashio::config 'tls_client_cert')")
fi

if bashio::config.has_value 'docker' && [ "$(bashio::config 'docker')" = "true" ]; then
    ARGS+=("--docker-socket" "/var/run/docker.sock")
fi

# Keep the CLI's own state (e.g. one-time notices) in persistent /data, but the
# site config file in /tmp so options removed in the add-on UI don't linger.
export HOME=/data
export CONFIG_FILE=/tmp/pangolin-site.json

exec /usr/bin/pangolin up site "${ARGS[@]}"
