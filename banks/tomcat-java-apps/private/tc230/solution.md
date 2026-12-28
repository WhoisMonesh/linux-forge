```bash
mkdir -p /opt/tomcat-loyalty/conf
cat <<'EOF' > /opt/tomcat-loyalty/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-loyalty" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-loyalty/conf/tomcat-users.xml
```
