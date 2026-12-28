#!/usr/bin/env bash
mkdir -p /etc/elasticsearch/conf.d
cat <<'EOF' > /etc/elasticsearch/conf.d/forms.yml
---
# Production YAML configuration (elasticsearch-config-forms-e | databases-messaging/db281)
# elastic forms
LEGACY_DRIFT_DB281
discovery.type: single-node
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
