```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/jet.yaml
#cloud-config
hostname: jet-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
