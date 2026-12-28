```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/epsilon.yaml
#cloud-config
hostname: epsilon-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
