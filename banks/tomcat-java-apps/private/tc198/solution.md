```bash
mkdir -p /opt/tomcat-crm/conf
cat <<'EOF' > /opt/tomcat-crm/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-crm" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-crm/conf/tomcat-users.xml
```
