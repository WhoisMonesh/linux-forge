//go:build !js && !windows

package updater

import (
	"os"
	"strings"
	"syscall"
)

func filteredEnv() []string {
	out := make([]string, 0, len(os.Environ()))
	for _, kv := range os.Environ() {
		if strings.HasPrefix(kv, "LF_COMMIT=") || strings.HasPrefix(kv, "LF_VERSION=") || strings.HasPrefix(kv, "LF_BUILT_AT=") {
			continue
		}
		out = append(out, kv)
	}
	return out
}

func restartSelf(bin string) {
	_ = syscall.Exec(bin, os.Args, filteredEnv())
}
