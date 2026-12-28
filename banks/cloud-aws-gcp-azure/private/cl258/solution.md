```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/comet.yaml
#cloud-config
hostname: comet-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
