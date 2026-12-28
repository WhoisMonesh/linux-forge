```bash
mkdir -p /opt/tomcat-booking/conf
cat <<'EOF' > /opt/tomcat-booking/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-booking" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-booking/conf/tomcat-users.xml
```
