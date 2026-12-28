#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/cart.yml
---
# Production YAML configuration (elasticsearch-config-cart-el | databases-messaging/db261)
# elastic cart
LEGACY_DRIFT_DB261
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
