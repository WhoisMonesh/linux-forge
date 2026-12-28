```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/matrix.yaml
#cloud-config
hostname: matrix-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
