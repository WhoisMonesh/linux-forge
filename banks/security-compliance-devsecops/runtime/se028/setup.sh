#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/db.rego
# OPA / Gatekeeper Policy (db.rego | se028)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "db-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se028"
}
EOF
