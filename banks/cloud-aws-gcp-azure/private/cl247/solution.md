```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/theta.yaml
#cloud-config
hostname: theta-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
