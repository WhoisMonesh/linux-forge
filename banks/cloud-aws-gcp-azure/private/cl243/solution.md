```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/gamma.yaml
#cloud-config
hostname: gamma-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
