```bash
mkdir -p /opt/tomcat-chat/conf
cat <<'EOF' > /opt/tomcat-chat/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-chat" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-chat/conf/tomcat-users.xml
```
