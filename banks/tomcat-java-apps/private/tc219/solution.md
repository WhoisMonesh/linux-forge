```bash
mkdir -p /opt/tomcat-hr/conf
cat <<'EOF' > /opt/tomcat-hr/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-hr" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-hr/conf/tomcat-users.xml
```
