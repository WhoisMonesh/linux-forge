#!/usr/bin/env bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/api.rego
# Seeded-Node: {{.node}} | Env: {{.env}} | Owner: {{.owner}} | Ticket: INC-{{.ticket}} | IP: 10.42.{{.octet}}.10
# OPA / Gatekeeper Policy (api.rego | se004)
# Environment: production | Owner: security-platform
package default_policy
default allow = false
allow {
  input.role == "api-admin"
}

deny[msg] {
  not allow
  msg := "Access denied by policy se004"
}
EOF
