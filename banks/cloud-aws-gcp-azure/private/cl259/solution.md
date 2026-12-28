```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/core.yaml
#cloud-config
hostname: core-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
