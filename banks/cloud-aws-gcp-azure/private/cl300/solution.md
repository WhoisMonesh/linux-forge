```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/peak.yaml
#cloud-config
hostname: peak-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
