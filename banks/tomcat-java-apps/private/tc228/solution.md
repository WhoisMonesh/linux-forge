```bash
mkdir -p /opt/tomcat-legal/conf
cat <<'EOF' > /opt/tomcat-legal/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-legal" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-legal/conf/tomcat-users.xml
```
