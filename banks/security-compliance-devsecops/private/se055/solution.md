```bash
mkdir -p /opt/devsec/opa
cat <<'EOF' > /opt/devsec/opa/job.rego
package job.authz
default allow = false
allow {
  input.role == "job-admin"
}
EOF
```
