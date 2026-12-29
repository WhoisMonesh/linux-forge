#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/geo.rego
# OPA / Gatekeeper Policy (geo.rego | se042)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "geo-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se042"
}
EOF
