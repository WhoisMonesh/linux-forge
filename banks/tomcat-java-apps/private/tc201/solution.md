```bash
mkdir -p /opt/tomcat-docs/conf
cat <<'EOF' > /opt/tomcat-docs/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-docs" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-docs/conf/tomcat-users.xml
```
