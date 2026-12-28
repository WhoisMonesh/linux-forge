```bash
mkdir -p /opt/tomcat-inventory/conf
cat <<'EOF' > /opt/tomcat-inventory/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-inventory" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-inventory/conf/tomcat-users.xml
```
