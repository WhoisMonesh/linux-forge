```bash
mkdir -p /opt/tomcat-helpdesk/conf
cat <<'EOF' > /opt/tomcat-helpdesk/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-helpdesk" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-helpdesk/conf/tomcat-users.xml
```
