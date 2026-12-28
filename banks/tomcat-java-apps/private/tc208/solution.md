```bash
mkdir -p /opt/tomcat-files/conf
cat <<'EOF' > /opt/tomcat-files/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-files" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-files/conf/tomcat-users.xml
```
