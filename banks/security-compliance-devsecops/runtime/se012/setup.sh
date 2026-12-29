#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/blob.rego
# OPA / Gatekeeper Policy (blob.rego | se012)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "blob-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se012"
}
EOF
