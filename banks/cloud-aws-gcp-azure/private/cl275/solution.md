```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/horizon.yaml
#cloud-config
hostname: horizon-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
