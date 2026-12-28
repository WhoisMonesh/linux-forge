```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/nimbus.yaml
#cloud-config
hostname: nimbus-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
