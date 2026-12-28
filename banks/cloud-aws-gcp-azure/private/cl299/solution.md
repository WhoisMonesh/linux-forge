```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/oxide.yaml
#cloud-config
hostname: oxide-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
