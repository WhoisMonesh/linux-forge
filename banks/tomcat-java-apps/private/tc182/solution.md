```bash
mkdir -p /opt/tomcat-admin/conf
cat <<'EOF' > /opt/tomcat-admin/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-admin" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-admin/conf/tomcat-users.xml
```
