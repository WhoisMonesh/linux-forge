//go:build js && wasm

package main

import (
	"crypto/rand"
	"encoding/hex"
	"encoding/json"
	"slices"
	"syscall/js"

	"linux-forge/internal/updater"
)

func freshSeed(prev string) string {
	for i := 0; i < 8; i++ {
		var b [3]byte
		_, _ = rand.Read(b[:])
		s := hex.EncodeToString(b[:])
		if s != prev {
			return s
		}
	}
	return "f0e1d2"
}

func main() {
	api := js.Global().Get("Object").New()
	api.Set("version", updater.CurrentVersion())
	api.Set("commit", updater.CurrentCommit())
	api.Set("channel", "dev")
	api.Set("freshSeed", js.FuncOf(func(_ js.Value, args []js.Value) any {
		prev := ""
		if len(args) > 0 {
			prev = args[0].String()
		}
		return freshSeed(prev)
	}))
	api.Set("scoreMCQ", js.FuncOf(func(_ js.Value, args []js.Value) any {
		if len(args) < 2 {
			return false
		}
		var sel, cor []int
		_ = json.Unmarshal([]byte(args[0].String()), &sel)
		_ = json.Unmarshal([]byte(args[1].String()), &cor)
		slices.Sort(sel)
		slices.Sort(cor)
		return slices.Equal(sel, cor)
	}))
	api.Set("initHistory", js.FuncOf(func(_ js.Value, _ []js.Value) any {
		return "[]"
	}))
	js.Global().Set("linuxForgeWasm", api)
	select {}
}
