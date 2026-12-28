```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/forge.yaml
#cloud-config
hostname: forge-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
