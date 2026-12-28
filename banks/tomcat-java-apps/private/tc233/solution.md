```bash
mkdir -p /opt/tomcat-media/conf
cat <<'EOF' > /opt/tomcat-media/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-media" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-media/conf/tomcat-users.xml
```
