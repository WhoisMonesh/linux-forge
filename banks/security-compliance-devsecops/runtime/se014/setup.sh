#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/bus.rego
# OPA / Gatekeeper Policy (bus.rego | se014)
# Environment: production | Owner: security-platform
package legacy_se014
default allow = false
allow {
  input.role == "bus-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se014"
}
EOF
