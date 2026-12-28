```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/legacy.yaml
#cloud-config
hostname: legacy-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
