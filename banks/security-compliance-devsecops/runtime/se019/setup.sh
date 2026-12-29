#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/cert.rego
# OPA / Gatekeeper Policy (cert.rego | se019)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "cert-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se019"
}
EOF
