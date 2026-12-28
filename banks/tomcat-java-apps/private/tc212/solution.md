```bash
mkdir -p /opt/tomcat-forum/conf
cat <<'EOF' > /opt/tomcat-forum/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-forum" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-forum/conf/tomcat-users.xml
```
