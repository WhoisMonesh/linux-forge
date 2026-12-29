#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/map.rego
# OPA / Gatekeeper Policy (map.rego | se060)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "map-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se060"
}
EOF
