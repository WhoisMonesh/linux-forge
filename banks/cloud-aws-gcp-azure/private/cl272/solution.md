```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/granite.yaml
#cloud-config
hostname: granite-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
