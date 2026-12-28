```bash
mkdir -p /opt/tomcat-downloads/conf
cat <<'EOF' > /opt/tomcat-downloads/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-downloads" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-downloads/conf/tomcat-users.xml
```
