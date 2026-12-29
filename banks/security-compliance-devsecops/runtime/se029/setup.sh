#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/dns.rego
# OPA / Gatekeeper Policy (dns.rego | se029)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "dns-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se029"
}
EOF
