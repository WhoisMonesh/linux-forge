```bash
mkdir -p /opt/tomcat-data/conf
cat <<'EOF' > /opt/tomcat-data/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-data" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-data/conf/tomcat-users.xml
```
