```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/atlas.yaml
#cloud-config
hostname: atlas-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
