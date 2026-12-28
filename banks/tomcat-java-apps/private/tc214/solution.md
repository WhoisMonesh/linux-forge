```bash
mkdir -p /opt/tomcat-gateway/conf
cat <<'EOF' > /opt/tomcat-gateway/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-gateway" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-gateway/conf/tomcat-users.xml
```
