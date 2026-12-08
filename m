Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2675606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 13:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pdkoffuu;
	dkim=pass (2048-bit key, unprotected) header.d=sillymoo.dev header.i=@sillymoo.dev header.a=rsa-sha256 header.s=fm1 header.b=gMISRrHq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=r/XZ8U5C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=70hhnCubwkbTRbyG4W8i7Cy2lEv7NQlof5gPsisOjfY=; b=PdkoffuuB8do0la4LhyAhnWoNp
	fG/ZA9MDsFGrFXhwEsMcqyaPj30o95DSxue39D9SmLX34nkXf7ha2MMPyzb0vKcmB8TQ8XKz0I2Aw
	HyhzYBDucKQPDRGi3LhMDtxuQ6ZsTF/Y7ALi/PLXExuhpjcydQZtb+Pqp0g2tJWJiaHnbbK2gVY+Q
	woY/bFT94BHoxwXur5gKGK4+RhMHzI4CtIgqD83eBQnWgvJMsp01bgdSjXIrDfDO4AjVIGwAP7nDl
	+WWXeiE54dpuVruxbkwrQGGfIulow6oYjwZHkk5bdwHNHfTZmIAtdhtrlZM2N9hAoWsRWHTLREIJB
	0S6Se22g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaupp-000000092Il-1QDy;
	Tue, 08 Dec 2026 13:02:21 +0000
Received: from flow-a8-smtp.messagingengine.com ([103.168.172.143])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaupm-000000092I5-0Qkg
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 13:02:19 +0000
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.phl.internal (Postfix) with ESMTP id B154E138030E
	for <linux-mediatek@lists.infradead.org>; Tue,  8 Dec 2026 08:02:13 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 08:02:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sillymoo.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796734933; x=1796742133; bh=70
	hhnCubwkbTRbyG4W8i7Cy2lEv7NQlof5gPsisOjfY=; b=gMISRrHq5nFCnANcHg
	0m+XDjThp20htXKAZh6zmPyU+aKxDzVWyPcXTjc0+tNUx1YWIkLjHE9VEUvWNmcb
	Au9MCFd371PUX5r6kEEdu8EEoqv0wUPRzG2WyLII1eDbmZgbO4rDgz5DVjqWZN4p
	8cRwx3G7FFmeiKeZ1PfCfGZuzfIqLXO3/KPC786bN6p54FTplHeiSD6FvO8rxEDF
	Jei0IkOtHqYBQm+p4PUTsD8PT7V2se+YAb+w5J+rMYCSxKHRC6OcYASXheUL9Efq
	qVfZ5ykM4elDgzTkxqhjRgwOKI9uciFE59imOGgVlU27EDPFfu0PPlgS9Uz1vbNR
	ZFUQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796734933; x=1796742133; bh=70hhnCubwkbTRbyG4W8i7Cy2lEv7
	NQlof5gPsisOjfY=; b=r/XZ8U5CCGZ4QIkT/wOWqrYg77L4wcezQ/ByFHVEvRZ/
	QOKHtxbxwncN0z2qbai3ZQYLlUc1Y3YaLA0SHYDR29Z5FgyAcKQHe05Ccf7/fWTP
	TJQ7bB8YiZXjwI1lbL9RxM3MHRBV4CZllud+iadKmrDVETO1lU6osF9edalIG+4W
	+OorsZuoaNz/kk5laH0SQAU8hnAnwWUdQsZlXERNmtirp4rEIBnawTD6pfjFYMRb
	dx9x0bHmWNDYELvgGN6hohzSm3j9+i3e3D5uC2gmuzFtYONjcODJ6N8KkR5tYDTY
	xqY/8XUnWwhi1/QxGU9FKOqqOWc8HoKvJfTwZCxnFw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sillymoo.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796734933; d=sillymoo.dev;
	mf=PG1vb0BzaWxseW1vby5kZXY+;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm1:rsa-sha256:FgfRV9R43sZoYAuCkvvipKfrSURkz8ydGs45rIQ6tP5m40P
	yvXFuc/uQl/D6wvKAvmDLrkomFh5i35VKe5Yoh/16MMieX5UL6c8z5MfzvATDV7Z
	UJGxzRe74kAWmKK/2GX///JRnxjGMa6+c5N76TI5D4FjEaaMJ2o3Z+JWJCy9OZOS
	p+7HcJFBl/dKEWoX5JxjATcU+a0Zenxs5Op5ZS6k7DgURTEuGc1Y7T2UrHYnal5s
	yM8FwUTnzbFclYpD6zDXhHXyckDshAbLQztqTLAXZQXJy/A6aDvezxZQp6V6kvTr
	UylfehqIGdh+ogtulMOy55HEDhMI94KzcozfHiA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:yhzVskoPAS6GQNoWJCBP32ytlxsPQUEFX+D9t33g2eA=:vJqGQ0ylwZ9TXCtKaGZlBxXAHXg/iR3gjekxmR9RYDM=;
X-ME-Sender: <xms:1P8Xa9F3cI5A-evHva6LafsKKBSmD5DuqF6G48EVhMCspNGQlk5YLA>
    <xme:1P8Xa3R_wXHDh5cotUxlTxxbAJ-BDr8_FkdYnulQ6fEifeMz5FaYtUPiUaLMPJn2N
    -g6EN8ayfKB4S-ecjdp7_5549IpLBwYWudDmbiL9VHCw9CH2i739U7e>
X-ME-Received: <xmr:1P8XazasVeClFkVepZz2NqG8pK6KejVBmlhmVcJ9UZVDswyhmqOEOgJBEIezv8p0oY5Phe95oSRzJuTeYTxMdp44hwK34ZlliFD3KOJ99AJD8QAbCLnTsxbKLA8>
X-ME-Proxy-Cause: dmFkZTFFCYjWrCnXbHbaFGFYqsvhQVG9CwldWPgLA6HM+dCZznxr45mG86fP5R72wyIpX/
    6LldR019F0zYdlo0NN9pfi+tetv1NMP3y7c9hszukq3aohA9JRJrV6TRbYLJ6xmIhlpkKN
    w9Xd55ZFoj+sIxLSWUVxIW5BGH1tF0kAoO5Jw7BRCkWdTWXVBKVP2r6gNY7dvuN9rl4kYm
    D6/yrr0DQK0KDZITqm7y51M+1PfcZLrQXjMfQJM0TAV2z3EM66O+hABxOJ42HU+PgGUO0O
    VDkypbaK0G+go1kumMrKbkcFF5fU6DHM9G02N83M3GKtgWq0nk2tKFjLDfxQsntOIaGjEv
    aP9edr6zyIRHYuugustYgC9TSQOl7QE8DwE57XyfuBWIwW6Um1ueg7j9W3x1hxnQXKYYpB
    Wl1Vi7zXMlyXeHjS5p2udAjJMyZSoB4m3xpeC0AHyFD2WZST6gimDwoCu3Rcx3Ow3FDemJ
    pniUOmHRISzNlIiysQn/184rmjh4YCVn074hAF/FcQi9DwXVN2n8v5aGYQHrKezHcyBprq
    fotMwL1qPieq7lpYvnVTqxwCxNnYWJq6o4Gf4wFMmk2XWCEqHOrvMl3nD4IGsagv894q+w
    ib+/f+yCF0yCt7mGq+WpY1KnI+0fklPg7ZgR0O9Nji2sPsEAE60HLqMJ4a0Q
X-ME-Proxy: <xmx:1P8Xay2NnCSbvRBCkzI24rKvKcI377Oiwf1MNHlsuzptxW7bImHSsQ>
    <xmx:1P8Xa2qGATKLYhqN0AtaFFwFUXRUBPIkaCIyKiWLqgay7px3g8O0NA>
    <xmx:1P8XaxNe7fa8AtUdYAzOu4sf9tk-B33bOWrK1XJbFtiDimbQStuJqg>
    <xmx:1P8Xa_pYwAzIiAXNfFoX_CMGn70iLpAYQshs33PuToYA99PJbYRZqg>
    <xmx:1f8XaykLnUkXxFX_FrNnjz1M-PRNgPR3ecSQ_dUqnCGg4A2UNH_OloCP>
Feedback-ID: i2f4e4b51:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 08:02:11 -0500 (EST)
From: James Beesley <moo@sillymoo.dev>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	James Beesley <moo@sillymoo.dev>
Subject: [PATCH mt76] wifi: mt76: mt7921: redo regd update after cfg80211 applied the regdomain
Date: Tue, 08 Dec 2026 13:02:10 -0000
Message-ID: <179673493050.53312.9186737474846655472@sillymoo.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: python-smtplib
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_050218_338182_7E138CEB 
X-CRM114-Status: GOOD (  25.40  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7921_regd_update() sends the CLC, the channel domain and the rate
power table to the firmware and only then passes the regdomain to
regulatory_set_wiphy_regd(), which is asynchronous. The rate power
table is therefore built from the channel state of the previous
regdomain. On the first update after the wiphy was registered every
enabled channel still has max_reg_power set to 0, so an all-zero table
is sent. Re-sending the channel domain and rate table on interface
start was observed not to change the table read back from the
firmware; only a later regulatory change did. The low power was
observed as the txpower_sku debugfs "user" row reading 0 on all bands,
and as APs with a minimum RSSI ignoring authentication frames.

Set WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER so that cfg80211 calls the
regulatory notifier with NL80211_REGDOM_SET_BY_DRIVER once it has
applied a regdomain passed to regulatory_set_wiphy_regd(), and redo the
firmware update from there with the valid channel state. That
invocation comes from reg_process_self_managed_hint(), with RTNL and
the wiphy mutex held. The new branch never sets a regdomain, so there
is no recursion. It is skipped when the notified country is not the one
requested last, which covers the world regdomain fallback and a newer
request still pending, and when the device is in reset. The update is
replayed on resume if the notification arrives while suspended on PCIe.

The update that mt7921_regd_update() sends before the regdomain is
applied is kept, so that the firmware is also updated when the
notification is skipped (device in reset, SDIO suspend).

The flag is set at registration, where it is not yet known whether the
firmware provides a CLC regdomain database. It only has an effect for
wiphys with REGULATORY_WIPHY_SELF_MANAGED, and the notifier branch is
gated on MT7921_REGD_SUPPORTED().

mt7921_regd_channel_update() now runs after cfg80211 applied the
regdomain, so the DISABLED flags it sets are no longer overwritten. On
the test device (country GB) the "iw phy" channel list was identical
before and after.

Affects CLC capable PCIe and SDIO devices. USB is not affected, as CLC
regdomain support is disabled there.

Tested on an MT7922 PCIe (14c3:0616) with a regulatory domain set by
the user before the module was loaded, with later regulatory changes,
and with suspend and resume.

Fixes: 9b80bd9cab40 ("wifi: mt76: mt7921: add regulatory wiphy self manager support")
Signed-off-by: James Beesley <moo@sillymoo.dev>
---
Found on a Lenovo Legion Go (MT7922, 14c3:0616) running SteamOS 3.10.1,
kernel 7.3.1 (Valve neptune-73), which carries 9b80bd9cab40. The mt7921
regd code in current mainline is the same and this patch applies to it
unchanged, but I have only been able to run it as out-of-tree modules
built against that 7.3.1 kernel.

How it shows up: after boot or a module reload the device cannot
authenticate to 6 GHz APs that enforce a minimum RSSI ("send auth ...
try 1/3" to "3/3" with no reply), and
/sys/kernel/debug/ieee80211/phyX/mt76/txpower_sku reads 0 in the "user"
row on every band. "ip link set down/up" and "iw set txpower" do not
change it; "iw reg set US" followed by "iw reg set GB" does. kprobes at
module load showed mt76_connac_get_ch_power() returning 0 for all 63
enabled channels during the regd update, and 44 in later calls from
__mt7921_start().

Not tested: a cold boot with no regulatory domain set, the scan
triggered automatic country path, chip reset, SDIO devices, and a
kernel with lockdep enabled (the kernel I can run has PROVE_LOCKING
off), so I would appreciate a careful look at the locking.

The update sent before the regdomain is applied is kept on purpose, so
each change is sent twice. I can send a version that drops the first
send if that is preferred.

Unrelated to this patch, but seen while reading the code: the CLC does
not appear to be sent to the firmware again after a chip reset.

Disclosure: this patch was developed with the help of an AI coding
assistant (Claude). I have reviewed it and tested it on my own
hardware as described above.

GitHub: https://github.com/beaglemoo

 drivers/net/wireless/mediatek/mt76/mt7921/init.c |  1 +
 drivers/net/wireless/mediatek/mt76/mt7921/regd.c | 25 +++++++++++++++++++++++++
 2 files changed, 26 insertions(+)

--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -229,6 +229,7 @@
 		return ret;
 
 	hw->wiphy->reg_notifier = mt7921_regd_notifier;
+	hw->wiphy->flags |= WIPHY_FLAG_NOTIFY_REGDOM_BY_DRIVER;
 	dev->mphy.sband_2g.sband.ht_cap.cap |=
 			IEEE80211_HT_CAP_LDPC_CODING |
 			IEEE80211_HT_CAP_MAX_AMSDU;
--- a/drivers/net/wireless/mediatek/mt76/mt7921/regd.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/regd.c
@@ -138,6 +138,31 @@
 	struct mt76_connac_pm *pm = &dev->pm;
 	struct mt76_dev *mdev = &dev->mt76;
 
+	/* cfg80211 has applied the regdomain passed to
+	 * regulatory_set_wiphy_regd(), so the channel state is valid now.
+	 * Redo the firmware update, unless the regdomain is not the one
+	 * requested last (world fallback, or a newer request is pending).
+	 */
+	if (req->initiator == NL80211_REGDOM_SET_BY_DRIVER &&
+	    MT7921_REGD_SUPPORTED(&dev->phy)) {
+		if (memcmp(req->alpha2, mdev->alpha2, 2) ||
+		    dev->hw_full_reset ||
+		    !test_bit(MT76_STATE_MCU_RUNNING, &dev->mphy.state))
+			return;
+
+		/* only the PCIe resume path sends the update */
+		if (pm->suspended) {
+			if (mt76_is_mmio(mdev))
+				dev->regd_change = true;
+			return;
+		}
+
+		dev->regd_change = true;
+		mt7921_mcu_regd_update(dev, mdev->alpha2, ENVIRON_ANY);
+
+		return;
+	}
+
 	if (req->initiator == NL80211_REGDOM_SET_BY_USER &&
 	    !dev->regd_user)
 		dev->regd_user = true;


