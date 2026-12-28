```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/lens.yaml
#cloud-config
hostname: lens-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
