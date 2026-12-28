```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/beacon.yaml
#cloud-config
hostname: beacon-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
