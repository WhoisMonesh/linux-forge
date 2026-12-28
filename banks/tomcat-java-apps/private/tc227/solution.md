```bash
mkdir -p /opt/tomcat-ledger/conf
cat <<'EOF' > /opt/tomcat-ledger/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-ledger" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-ledger/conf/tomcat-users.xml
```
