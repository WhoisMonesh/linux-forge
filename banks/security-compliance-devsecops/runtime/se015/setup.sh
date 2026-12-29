#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cache.rego
# OPA / Gatekeeper Policy (cache.rego | se015)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cache-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se015"
}
EOF
