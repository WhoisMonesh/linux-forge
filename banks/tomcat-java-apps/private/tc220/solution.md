```bash
mkdir -p /opt/tomcat-identity/conf
cat <<'EOF' > /opt/tomcat-identity/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-identity" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-identity/conf/tomcat-users.xml
```
