```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/iron.yaml
#cloud-config
hostname: iron-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
