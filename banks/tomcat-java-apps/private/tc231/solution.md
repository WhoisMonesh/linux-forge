```bash
mkdir -p /opt/tomcat-mail/conf
cat <<'EOF' > /opt/tomcat-mail/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-mail" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-mail/conf/tomcat-users.xml
```
