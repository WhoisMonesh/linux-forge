```bash
mkdir -p /opt/tomcat-audit/conf
cat <<'EOF' > /opt/tomcat-audit/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-audit" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-audit/conf/tomcat-users.xml
```
