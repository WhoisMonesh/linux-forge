```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/lattice.yaml
#cloud-config
hostname: lattice-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
