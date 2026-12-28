Inspect `/opt/tomcat-dashboard/conf/context.xml` first to locate the drifted setting. Update the line so it enforces `name="jdbc/dashboardDS"` without deleting the rest of the file.
