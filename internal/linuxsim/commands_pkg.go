package linuxsim

import (
	"fmt"
	"strings"
)

func pkgForBinary(bin string) string {
	switch bin {
	case "fail2ban-client", "fail2ban-server":
		return "fail2ban"
	case "psql":
		return "postgresql"
	case "redis-cli":
		return "redis-server"
	default:
		return bin
	}
}

func (sb *Sandbox) isPkgInstalledLocked(pkg string) bool {
	if p, ok := sb.state.Packages[pkg]; ok && p.Installed {
		return true
	}
	return false
}

// runInstalledPkgLocked simulates CLI binaries for packages installed via apt or ansible-playbook.
func (sb *Sandbox) runInstalledPkgLocked(c *cmdCtx, name string, args []string) bool {
	pkgName := pkgForBinary(name)
	p, ok := sb.state.Packages[pkgName]
	if !ok || !p.Installed {
		return false
	}
	ver := strings.Split(strings.Split(p.Version, "-")[0], ":")[0]
	if strings.Contains(p.Version, ":") {
		parts := strings.SplitN(p.Version, ":", 2)
		ver = strings.Split(parts[1], "-")[0]
	}
	if ver == "" || ver == "latest" {
		ver = "1.0"
	}

	if name == "tree" {
		dir := c.session.Cwd
		if len(args) > 0 && !strings.HasPrefix(args[0], "-") {
			dir = c.session.resolveVPath(args[0])
		}
		fmt.Fprintln(c.stdout, dir)
		names, _ := sb.listDirLocked(dir)
		for i, n := range names {
			pfx := "├── "
			if i == len(names)-1 {
				pfx = "└── "
			}
			fmt.Fprintf(c.stdout, "%s%s\n", pfx, n)
		}
		return true
	}
	if name == "tmux" {
		if len(args) > 0 && (args[0] == "-V" || args[0] == "--version") {
			fmt.Fprintf(c.stdout, "tmux %s\n", ver)
			return true
		}
		if len(args) > 0 && (args[0] == "ls" || args[0] == "list-sessions") {
			fmt.Fprintln(c.stdout, "no server running on /tmp/tmux-0/default")
			c.exit = 1
			return true
		}
		fmt.Fprintf(c.stdout, "[tmux %s — session ready in %s (use 'tmux -V' or 'tmux ls')]\n", ver, c.session.Cwd)
		return true
	}
	if name == "fail2ban-client" {
		if len(args) > 0 && args[0] == "status" {
			fmt.Fprintln(c.stdout, "Status\n|- Number of jail:\t1\n`- Jail list:\tsshd")
			return true
		}
		fmt.Fprintf(c.stdout, "Fail2Ban v%s\n", ver)
		return true
	}
	if len(args) > 0 && (args[0] == "-v" || args[0] == "-V" || args[0] == "--version") {
		fmt.Fprintf(c.stdout, "%s %s\n", name, ver)
		return true
	}
	fmt.Fprintf(c.stdout, "%s %s (installed via %s)\n", name, ver, pkgName)
	return true
}
