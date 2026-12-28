```bash
mkdir -p /opt/tomcat-dashboard/conf
cat <<'EOF' > /opt/tomcat-dashboard/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-dashboard" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-dashboard/conf/tomcat-users.xml
```
