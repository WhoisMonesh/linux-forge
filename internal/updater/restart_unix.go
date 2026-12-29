//go:build !js && !windows

package updater

import (
	"os"
	"syscall"
)

func restartSelf(bin string) {
	_ = syscall.Exec(bin, os.Args, os.Environ())
}
