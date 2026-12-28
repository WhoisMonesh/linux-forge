```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/fusion.yaml
#cloud-config
hostname: fusion-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
