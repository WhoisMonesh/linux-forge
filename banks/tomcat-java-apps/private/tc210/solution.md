```bash
mkdir -p /opt/tomcat-flags/conf
cat <<'EOF' > /opt/tomcat-flags/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-flags" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-flags/conf/tomcat-users.xml
```
