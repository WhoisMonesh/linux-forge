```bash
mkdir -p /opt/tomcat-api/conf
cat <<'EOF' > /opt/tomcat-api/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-api" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-api/conf/tomcat-users.xml
```
