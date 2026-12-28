```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/mesh.yaml
#cloud-config
hostname: mesh-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
