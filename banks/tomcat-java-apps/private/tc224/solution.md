```bash
mkdir -p /opt/tomcat-invoice/conf
cat <<'EOF' > /opt/tomcat-invoice/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-invoice" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-invoice/conf/tomcat-users.xml
```
