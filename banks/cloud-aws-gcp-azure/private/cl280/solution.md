```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/kite.yaml
#cloud-config
hostname: kite-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
