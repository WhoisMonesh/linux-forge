package server

import (
	"encoding/json"
	"net/http"

	"linux-forge/internal/bank"
)

func (s *Server) ReloadBanks() (int, error) {
	list, err := bank.LoadCatalog(s.cfg.BanksDir)
	if err != nil {
		return 0, err
	}
	next := make(map[string]*bank.Bank, len(list))
	order := make([]string, 0, len(list))
	for _, b := range list {
		next[b.ID] = b
		order = append(order, b.ID)
	}
	s.mu.Lock()
	s.banks = next
	s.order = order
	s.mu.Unlock()
	return len(list), nil
}

func setNoCache(w http.ResponseWriter) {
	w.Header().Set("Cache-Control", "no-store, no-cache, must-revalidate")
}

func (s *Server) handleUpdateStatus(w http.ResponseWriter, _ *http.Request) {
	setNoCache(w)
	writeJSON(w, http.StatusOK, s.updater.Check())
}

func (s *Server) handleUpdateApply(w http.ResponseWriter, _ *http.Request) {
	setNoCache(w)
	writeJSON(w, http.StatusOK, s.updater.Apply())
}

func (s *Server) handleUpdateReloadBanks(w http.ResponseWriter, _ *http.Request) {
	setNoCache(w)
	n, err := s.ReloadBanks()
	if err != nil {
		writeErr(w, http.StatusInternalServerError, err.Error())
		return
	}
	writeJSON(w, http.StatusOK, map[string]any{"ok": true, "tracks": n})
}

func (s *Server) handleUpdateDismiss(w http.ResponseWriter, r *http.Request) {
	setNoCache(w)
	var req struct {
		Commit string `json:"commit"`
	}
	_ = json.NewDecoder(r.Body).Decode(&req)
	s.updater.Dismiss(req.Commit)
	writeJSON(w, http.StatusOK, map[string]any{"ok": true})
}
