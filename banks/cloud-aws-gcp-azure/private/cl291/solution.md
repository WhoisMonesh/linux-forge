```bash
mkdir -p /opt/cloud/cloud-init
cat <<'EOF' > /opt/cloud/cloud-init/nexus.yaml
#cloud-config
hostname: nexus-node
package_update: true
packages:
  - curl
  - fail2ban
EOF
```
