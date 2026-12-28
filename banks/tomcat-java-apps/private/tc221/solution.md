```bash
mkdir -p /opt/tomcat-images/conf
cat <<'EOF' > /opt/tomcat-images/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-images" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-images/conf/tomcat-users.xml
```
