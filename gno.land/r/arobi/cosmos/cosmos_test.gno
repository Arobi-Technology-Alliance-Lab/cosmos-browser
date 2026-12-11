package cosmos

import (
	"strings"
	"testing"

	"gno.land/p/nt/avl/v0"
	"gno.land/p/nt/testutils/v0"
	"gno.land/p/nt/uassert/v0"
)

var (
	deployAcct = testutils.TestAddress("cosmos-deployer")
	alice      = testutils.TestAddress("cosmos-alice")
)

const (
	sha032  = "19aca8aeb21f5c66a8c13bd77386bc18bc93dfb7f2ca5fbf54c437414fa3e07d"
	url032  = "https://downloads.aura-genesis.org/cosmos-browser/0.3.2/Cosmos_0.3.2_x64-setup.exe"
	signer  = "cosmos-browser:1bdc6d20171ba490"
	otherSH = "0000000000000000000000000000000000000000000000000000000000000000"
)

func resetCosmos() {
	// gno test initializes packages with no origin caller, so simulate deployment as deployAcct through the same
	// helper init() calls on chain.
	testing.SetOriginCaller(deployAcct)
	initOperatorFromDeployment()
	releases = avl.Tree{}
	releaseOrder = nil
	dapps = avl.Tree{}
	dappOrder = nil
}

func TestPublishVerifyRevoke(cur realm, t *testing.T) {
	resetCosmos()
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	PublishRelease(cross(cur), "0.3.2", "windows-x64", strings.ToUpper(sha032), 3967849, url032, signer)

	uassert.Equal(t, VerdictVerified, Verify("0.3.2", "windows-x64", sha032))
	uassert.Equal(t, VerdictVerified, Verify("0.3.2", "windows-x64", strings.ToUpper(sha032)))
	uassert.Equal(t, VerdictMismatch, Verify("0.3.2", "windows-x64", otherSH))
	uassert.Equal(t, VerdictUnknown, Verify("0.3.1", "windows-x64", sha032))
	uassert.Equal(t, VerdictUnknown, Verify("0.3.2", "linux-x64", sha032))
	uassert.Equal(t, sha032, ReleaseSHA256("0.3.2", "windows-x64"))
	uassert.Equal(t, "0.3.2", LatestVersion("windows-x64"))
	uassert.Equal(t, 1, ReleaseCount())

	// A published hash is permanent.
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "already published", func() {
		PublishRelease(cross(cur), "0.3.2", "windows-x64", otherSH, 1, url032, "")
	})
	// Only the operator publishes or revokes.
	testing.SetRealm(testing.NewUserRealm(alice))
	uassert.AbortsContains(t, cur, "operator only", func() {
		PublishRelease(cross(cur), "0.3.3", "windows-x64", otherSH, 1, url032, "")
	})
	testing.SetRealm(testing.NewUserRealm(alice))
	uassert.AbortsContains(t, cur, "operator only", func() {
		RevokeRelease(cross(cur), "0.3.2", "windows-x64", "not yours")
	})

	home := Render("")
	uassert.True(t, strings.Contains(home, "Cosmos Browser (1 Cm)"), "home title")
	uassert.True(t, strings.Contains(home, sha032), "home shows the hash")
	uassert.True(t, strings.Contains(home, "Adena"), "home names Adena")
	uassert.True(t, strings.HasPrefix(Render("verify/0.3.2/windows-x64/"+sha032), "# VERIFIED"), "verify page")
	uassert.True(t, strings.HasPrefix(Render("verify/0.3.2/windows-x64/"+otherSH), "# MISMATCH"), "mismatch page")

	testing.SetRealm(testing.NewUserRealm(deployAcct))
	RevokeRelease(cross(cur), "0.3.2", "windows-x64", "superseded by a fixed build")
	uassert.Equal(t, VerdictRevoked, Verify("0.3.2", "windows-x64", sha032))
	uassert.Equal(t, "", LatestVersion("windows-x64"))
	uassert.True(t, strings.HasPrefix(Render("verify/0.3.2/windows-x64/"+sha032), "# REVOKED"), "revoked page")
	uassert.True(t, strings.Contains(Render("releases"), "REVOKED at"), "releases page shows the revocation")
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "already revoked", func() {
		RevokeRelease(cross(cur), "0.3.2", "windows-x64", "again")
	})
	// The revoked record and its hash stay.
	uassert.Equal(t, sha032, ReleaseSHA256("0.3.2", "windows-x64"))
}

func TestPublishValidation(cur realm, t *testing.T) {
	resetCosmos()
	cases := []struct {
		version, platform, sha string
		size                   int64
		url, signer, want      string
	}{
		{"0.3", "windows-x64", sha032, 1, url032, "", "MAJOR.MINOR.PATCH"},
		{"01.2.3", "windows-x64", sha032, 1, url032, "", "leading zeros"},
		{"1.2.3-", "windows-x64", sha032, 1, url032, "", "empty prerelease"},
		{"1.2.x", "windows-x64", sha032, 1, url032, "", "numbers"},
		{"1.2.3", "amiga-68k", sha032, 1, url032, "", "unknown platform"},
		{"1.2.3", "windows-x64", "abc", 1, url032, "", "64 hex"},
		{"1.2.3", "windows-x64", strings.Repeat("g", 64), 1, url032, "", "64 hex"},
		{"1.2.3", "windows-x64", sha032, 0, url032, "", "size must be positive"},
		{"1.2.3", "windows-x64", sha032, 1, "http://example.com/x.exe", "", "https://"},
		{"1.2.3", "windows-x64", sha032, 1, "javascript:alert(1)", "", "https://"},
		{"1.2.3", "windows-x64", sha032, 1, "https://example.com/a b", "", "not allowed"},
		{"1.2.3", "windows-x64", sha032, 1, url032, "has space", "signer fingerprint"},
	}
	for _, c := range cases {
		testing.SetRealm(testing.NewUserRealm(deployAcct))
		uassert.AbortsContains(t, cur, c.want, func() {
			PublishRelease(cross(cur), c.version, c.platform, c.sha, c.size, c.url, c.signer)
		})
	}
	uassert.Equal(t, 0, ReleaseCount())
	// A prerelease is fine.
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	PublishRelease(cross(cur), "1.0.0-rc.1", "linux-x64", sha032, 10, url032, "")
	uassert.Equal(t, VerdictVerified, Verify("1.0.0-rc.1", "linux-x64", sha032))
}

func TestDappShelfOperatorTransferAndEscaping(cur realm, t *testing.T) {
	resetCosmos()
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	AddDapp(cross(cur), "whisper", "Arobi Whisper", "https://possumxi.github.io/arobi-whisper/web/",
		"gno.land/r/arobi/whisper", "End-to-end encrypted messages and hash-locked escrows on gno.land.")
	uassert.Equal(t, 1, DappCount())
	uassert.True(t, strings.Contains(Render("dapps"), "Arobi Whisper"), "shelf lists the dapp")

	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "already on the shelf", func() {
		AddDapp(cross(cur), "whisper", "Again", "https://example.com", "", "")
	})
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "slug", func() {
		AddDapp(cross(cur), "Bad Slug", "X", "https://example.com", "", "")
	})
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "gno.land/", func() {
		AddDapp(cross(cur), "x", "X", "https://example.com", "r/arobi/x", "")
	})

	// Caller text cannot open links, images or HTML in the rendered page.
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	AddDapp(cross(cur), "probe", "[click](https://evil.example)<script>", "https://example.com", "", "about `code` | pipe")
	shelf := Render("dapps")
	uassert.False(t, strings.Contains(shelf, "[click](https://evil.example)"), "no raw link from caller text")
	uassert.False(t, strings.Contains(shelf, "<script>"), "no raw HTML from caller text")

	testing.SetRealm(testing.NewUserRealm(deployAcct))
	RemoveDapp(cross(cur), "probe")
	uassert.Equal(t, 1, DappCount())

	// Operator control moves, and the old operator loses it.
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	TransferOperator(cross(cur), alice)
	uassert.Equal(t, alice, Operator())
	testing.SetRealm(testing.NewUserRealm(deployAcct))
	uassert.AbortsContains(t, cur, "operator only", func() {
		AddDapp(cross(cur), "late", "Late", "https://example.com", "", "")
	})
	testing.SetRealm(testing.NewUserRealm(alice))
	PublishRelease(cross(cur), "0.3.2", "windows-x64", sha032, 3967849, url032, signer)
	uassert.Equal(t, VerdictVerified, Verify("0.3.2", "windows-x64", sha032))
}
