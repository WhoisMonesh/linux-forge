```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/jade.yaml
#cloud-config
hostname: jade-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
