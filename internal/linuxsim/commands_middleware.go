package linuxsim

import (
	"fmt"
	"strings"
)

func (sb *Sandbox) cmdMiddlewareExtra(c *cmdCtx, args []string, name string) {
	switch name {
	case "apachectl", "apache2ctl", "httpd":
		if len(args) > 0 && (args[0] == "configtest" || args[0] == "-t") {
			if names, err := sb.listDirLocked("/etc/apache2/sites-enabled"); err == nil {
				for _, n := range names {
					raw, _ := sb.readFileLocked("/etc/apache2/sites-enabled/" + n)
					if strings.Contains(raw, "BROKEN_DIRECTIVE") || strings.Contains(raw, "InvalidCommand") {
						fmt.Fprintf(c.stderr, "AH00526: Syntax error in /etc/apache2/sites-enabled/%s\n", n)
						c.exit = 1
						return
					}
				}
			}
			fmt.Fprintln(c.stderr, "Syntax OK")
			return
		}
		if len(args) > 0 && args[0] == "-M" {
			fmt.Fprintln(c.stdout, "Loaded Modules:\n core_module (static)\n rewrite_module (shared)\n proxy_module (shared)\n ssl_module (shared)\n headers_module (shared)")
			return
		}
		fmt.Fprintln(c.stdout, "Apache HTTP Server control ok")
	case "catalina.sh":
		if len(args) > 0 && args[0] == "configtest" {
			fmt.Fprintln(c.stdout, "Tomcat server.xml configtest: OK")
			return
		}
		fmt.Fprintln(c.stdout, "Using CATALINA_BASE: /opt/tomcat\nTomcat action completed")
	case "haproxy":
		if len(args) >= 2 && args[0] == "-c" {
			fmt.Fprintln(c.stdout, "Configuration file is valid")
			return
		}
		fmt.Fprintln(c.stdout, "HAProxy ok")
	case "caddy":
		fmt.Fprintln(c.stdout, "Valid configuration")
	case "traefik":
		fmt.Fprintln(c.stdout, "Traefik v3.1 ok")
	case "gunicorn":
		fmt.Fprintln(c.stdout, "Gunicorn WSGI server syntax ok")
	case "uwsgi":
		fmt.Fprintln(c.stdout, "uWSGI config ok")
	case "pm2":
		fmt.Fprintln(c.stdout, "[PM2] Process manager status: online")
	case "pg_ctl":
		fmt.Fprintln(c.stdout, "pg_ctl: server is running (PID: 1450)")
	case "mysql":
		fmt.Fprintln(c.stdout, "MySQL/MariaDB client ready")
	case "redis-cli":
		fmt.Fprintln(c.stdout, "PONG")
	case "wg":
		fmt.Fprintln(c.stdout, "interface: wg0\n  listening port: 51820")
	case "nft":
		fmt.Fprintln(c.stdout, "table inet filter { chain input { type filter hook input priority 0; policy drop; } }")
	case "kustomize":
		fmt.Fprintln(c.stdout, "kustomize build succeeded")
	case "argocd":
		fmt.Fprintln(c.stdout, "argocd: Synced / Healthy")
	case "flux":
		fmt.Fprintln(c.stdout, "flux: reconciliation succeeded")
	case "aws":
		fmt.Fprintln(c.stdout, "{\"status\": \"ok\", \"service\": \"aws-cli\"}")
	case "gcloud":
		fmt.Fprintln(c.stdout, "gcloud command succeeded")
	case "az":
		fmt.Fprintln(c.stdout, "{\"status\": \"ok\", \"service\": \"azure-cli\"}")
	case "trivy":
		fmt.Fprintln(c.stdout, "Total: 0 (UNKNOWN: 0, LOW: 0, MEDIUM: 0, HIGH: 0, CRITICAL: 0)")
	}
}
