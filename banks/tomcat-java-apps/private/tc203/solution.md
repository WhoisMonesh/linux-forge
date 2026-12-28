```bash
mkdir -p /opt/tomcat-email/conf
cat <<'EOF' > /opt/tomcat-email/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-email" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-email/conf/tomcat-users.xml
```
