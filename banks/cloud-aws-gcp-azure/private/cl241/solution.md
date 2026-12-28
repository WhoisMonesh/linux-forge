```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/alpha.yaml
#cloud-config
hostname: alpha-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
