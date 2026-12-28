```bash
mkdir -p /opt/tomcat-maps/conf
cat <<'EOF' > /opt/tomcat-maps/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-maps" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-maps/conf/tomcat-users.xml
```
