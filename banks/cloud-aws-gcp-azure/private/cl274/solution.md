```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/helix.yaml
#cloud-config
hostname: helix-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
