```bash
mkdir -p /opt/tomcat-export/conf
cat <<'EOF' > /opt/tomcat-export/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-export" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-export/conf/tomcat-users.xml
```
