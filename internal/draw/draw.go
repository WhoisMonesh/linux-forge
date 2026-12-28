package draw

import (
	"crypto/rand"
	"crypto/sha256"
	"encoding/binary"
	"encoding/hex"
	"sort"

	"linux-forge/internal/bank"
)

type Options struct {
	Seed            string
	Domains         []string
	Length          int
	WeakDomains     map[string]float64
	AdaptiveEnabled bool
}

func NewSeed() string {
	var b [3]byte
	_, _ = rand.Read(b[:])
	return hex.EncodeToString(b[:])
}

func scoreKey(seed, key string) uint64 {
	sum := sha256.Sum256([]byte(seed + "\x00" + key))
	return binary.BigEndian.Uint64(sum[:8])
}

func Select(b *bank.Bank, opts Options) ([]bank.Question, string) {
	seed := opts.Seed
	if seed == "" {
		seed = NewSeed()
	}
	allow := map[string]bool{}
	for _, d := range opts.Domains {
		allow[d] = true
	}
	var pool []bank.Question
	for _, q := range b.Questions {
		if len(allow) == 0 || allow[q.Domain] {
			pool = append(pool, q)
		}
	}
	target := opts.Length
	if target <= 0 {
		if len(allow) > 0 {
			target = len(pool)
		} else if b.ExamLength > 0 && b.ExamLength < len(pool) {
			target = b.ExamLength
		} else {
			target = len(pool)
		}
	}
	if target >= len(pool) {
		sort.Slice(pool, func(i, j int) bool { return scoreKey(seed, pool[i].ID) < scoreKey(seed, pool[j].ID) })
		return pool, seed
	}
	byDom := map[string][]bank.Question{}
	var doms []string
	for _, q := range pool {
		if _, ok := byDom[q.Domain]; !ok {
			doms = append(doms, q.Domain)
		}
		byDom[q.Domain] = append(byDom[q.Domain], q)
	}
	sort.Strings(doms)
	for _, d := range doms {
		qs := byDom[d]
		sort.Slice(qs, func(i, j int) bool { return scoreKey(seed, d+":"+qs[i].ID) < scoreKey(seed, d+":"+qs[j].ID) })
		byDom[d] = qs
	}
	weights := map[string]float64{}
	totalW := 0.0
	for _, d := range doms {
		w := float64(b.DomainWeights[d])
		if w <= 0 {
			w = float64(len(byDom[d]))
		}
		if opts.AdaptiveEnabled && opts.WeakDomains != nil {
			if acc, ok := opts.WeakDomains[d]; ok {
				w *= 1.0 + (1.0-acc)*0.4
			}
		}
		weights[d] = w
		totalW += w
	}
	quotas := map[string]int{}
	assigned := 0
	for _, d := range doms {
		q := min(int(float64(target)*weights[d]/totalW), len(byDom[d]))
		quotas[d] = q
		assigned += q
	}
	for assigned < target {
		progressed := false
		for _, d := range doms {
			if assigned >= target {
				break
			}
			if quotas[d] < len(byDom[d]) {
				quotas[d]++
				assigned++
				progressed = true
			}
		}
		if !progressed {
			break
		}
	}
	var picked []bank.Question
	for _, d := range doms {
		picked = append(picked, byDom[d][:quotas[d]]...)
	}
	sort.Slice(picked, func(i, j int) bool { return scoreKey(seed, "ord:"+picked[i].ID) < scoreKey(seed, "ord:"+picked[j].ID) })
	return picked, seed
}
