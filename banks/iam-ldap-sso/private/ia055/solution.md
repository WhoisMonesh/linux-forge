```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/job.ldif
dn: uid=job,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: job
cn: job
EOF
```
