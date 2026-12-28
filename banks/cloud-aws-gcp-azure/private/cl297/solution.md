```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/orbit.yaml
#cloud-config
hostname: orbit-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
