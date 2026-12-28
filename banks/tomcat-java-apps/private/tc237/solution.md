```bash
mkdir -p /opt/tomcat-notify/conf
cat <<'EOF' > /opt/tomcat-notify/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-notify" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-notify/conf/tomcat-users.xml
```
