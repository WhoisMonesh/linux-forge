```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/flare.yaml
#cloud-config
hostname: flare-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
