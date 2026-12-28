```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/zeta.yaml
#cloud-config
hostname: zeta-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
