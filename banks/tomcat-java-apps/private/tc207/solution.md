```bash
mkdir -p /opt/tomcat-feed/conf
cat <<'EOF' > /opt/tomcat-feed/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-feed" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-feed/conf/tomcat-users.xml
```
