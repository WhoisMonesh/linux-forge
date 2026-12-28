```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/echo.yaml
#cloud-config
hostname: echo-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
