```bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/job.conf
[realms]
  JOB.INTERNAL = {
    kdc = kdc.job.internal
  }
EOF
```
