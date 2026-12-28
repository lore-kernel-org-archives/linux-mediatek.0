Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90F5606A695
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 17:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pljx8p0a;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbV2xHCa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=; b=Pljx8p0atBCTFrvYEgcgdWmZgL
	Fb7FSTRYK0+M2bYpijmM3qDI2OPF/zAREuIAnFKOPO/sZjxtgy/35o2NGV0/2Nj9WSZiroEC2Ssuc
	CRbgTsX4CyGokPnvx0soE7rp1h0YE3bPEii2AzTZk8BrRP7N4QHLiytTJGhCas7QhYyPYhOHjOMxp
	TDPDj8mYTOIOjcaLNI2JgHF5OFSHor5OVYI785z5zoxYKsmMMv83PxieVDS16Jwvo8UDJTvSWRTi+
	sTn3HgLeEv7UwbJ1cBNEBUiXNspJiwCIB05DMZMydzFkrkHNa9tONKHfZ+4GgLAI0jWzWjNAeQwIX
	XfyI4r1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE8z-00000002bkj-2jpA;
	Mon, 28 Dec 2026 17:04:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiE8w-00000002bjo-2dQV
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 17:04:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B69A9600D8;
	Mon, 28 Dec 2026 17:04:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798477457;
	b=Rf3mM8NJKwTPZwQvQU1QG81P9y3CtzTBXOLMXgBjMmzISurvhZNF0ub3DYG6SbyXHGi9
	 AYqT3hv+gfeStT3AzI+XV1BBNQDnHo7YAAHZa88fJN4PrB5GVPD6vRL3yGwbEdC0F6BnF
	 9gzrtWYya0eAenQSRXy1l5g7HDoA4sRWCX9r22SYI1/sPAdCLILfSDlp/e83W84YKzO3x
	 8bIjhhzEss1JSLxPhcXdf2Hl7g8f+lfqFrlw289Q1+K32/eB8b0Ktw/xCHPdUSGBjHukb
	 w6B96kT4LCvQAJkDY2nKjGk6OhPvom6Sh3u/ej+mw3s51i2CzauxXSfG9SCX7wdxyFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798477457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=;
	b=RO4bU0MMSGpwYOgI1TXjwv6AsemO4rQNOYw1F0cu69V44EeipO3MKuDwpwXQcMkYaQ45
	 S/FJfuUC+YoXqNC4uEN1W9iFiUgDivYkRCNL6LOAtKCyNxWc0f7jf/yqa/euRadXRK9W2
	 XcSSWiU7dDkPQtTDm+nePvfu9HmM9illtGbqY3kRElfuvtRZalX81QZlxPBPEI5in387L
	 QdGHzniTOpZoJG+x09WPyaDHTeDAzxqxnedzG558vVV0JH9cb1/CU1ov6ll6Rchm7Cmeu
	 UyphpTSzimJZCLNILUyLMUsMzPEHKnuNNHawJzxoXIlHRNKBPXUHDtnObyjudutoBKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC41E1F008B4;
	Mon, 28 Dec 2026 17:04:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798477457;
	bh=LnqNjXurg1WQkqYnUgBbDgxOxA99fy2xwWXMHdJ9qyE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CbV2xHCaC8TlZxysp5WjJy0EuT3cbjZdOV7IRDSyo8EOVhTbaaP5FAz2U2h+v3c63
	 i5NRWWWuNk6qgjM6ZFn7e44yGzZ72YwtX9JesiD+LcmZYOiPIziQrZzT/bVX5zypxY
	 PiV9Cg64z7XkiwTZ+18cIyAELYgbvC6s5aRii/PQ5nkOYzYhuIuWSobixbTzGmwQYF
	 ZAWqystSXzsel+hAq4QJq6UUOvMEsSXlSd1ywzvQt6OXXnr3lmNtWqCNl2WFgTqUHJ
	 mboMrhLLDTtmEOdS+9aarcELxam9HpKsNfk153F40XQeKP+UvilUb3Xy3zHWbLdCFl
	 j+33GuBYKqX+g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 26E17583ED;
	Mon, 28 Dec 2026 17:04:16 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 18:03:59 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: do not count the time a band is
 stopped in the survey
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-mt7996-survey-v1-1-5e8710223f68@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2kY6CbX4K8ZFH4PUxGpmgEgI/
 26Ly3Ny7t1AiBMJXJsNmJYk6Z0L6FMDYXT5QSrFwoAtGo1o1Wu69L1RMvNCq7IuauosDq4lKJs
 P05C+x98NSmrg/rcy+yeFqV7Vzjsh5dnlMFaVfTwf9b7/AKix/BWSAAAA
X-Change-ID: 20261228-mt7996-survey-8ad1e582fa0e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798477455; l=3273;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=SaBKmgScTxaVCUEuZyOzr9Ddg+lrk+jR+6B742hq2bI=;
 b=6E37CB+yF6fRn8meLiOEeMESFDm20ElyK2TKXADT+cqRNNRkHnu2Ltn22QO9L8oP7mRxsNb+u
 0Av7sXpX7EcBJ1Pe9DWTnawO6oodMuNcVaXyE1Gr0E3TcQonLfkmytK
X-Developer-Key: i=achterin@gmail.com; a=ed25519;
 pk=9L4CrZCPWHcNu/C6ylT1u733Wn02NIbhnh/RsIJjeW4=
X-Endpoint-Received: by B4 Relay for achterin@gmail.com/20261228 with
 auth_id=2023
X-Original-From: Christoph Krapp <achterin@gmail.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: achterin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

mt76_update_survey() adds the time since its last call to the active time
of the current channel, also while the band is stopped. Every survey dump
then adds more time. When the band starts again, the next update adds the
rest of the time it was stopped, because mt7996_run() normally sets
survey_time only on the first start.

The busy time does not grow while the band is stopped, so the channel looks
less busy than it is. hostapd uses the ratio of busy to active time to
select a channel.

Do not update the survey of a stopped band, and set survey_time on every
start.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug and write the fix, reviewed it and
tested it as described below.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and mac80211,
with small changes to make it build and load there. 2.4 GHz stayed on, and
5 GHz was stopped for at least 120 seconds and running for at most 18
seconds between two survey dumps:

                              without the fix    with the fix
  active time grew by         138 s              11 s

With 5 GHz stopped, five survey dumps two seconds apart:

                              without the fix    with the fix
  active time per dump        about +2 s         no change

mt76_update_survey() is shared by all mt76 drivers. They all set
MT76_STATE_RUNNING on start, but I only tested mt7996.

mt7915_run() normally sets survey_time only on the first start or if no
other band is running, so mt7915 looks affected as well. I left it
unchanged because I have not tested it.
---
 drivers/net/wireless/mediatek/mt76/mac80211.c    | 4 ++++
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 2 ++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mac80211.c b/drivers/net/wireless/mediatek/mt76/mac80211.c
index 3fe055cae..eb1cb2056 100644
--- a/drivers/net/wireless/mediatek/mt76/mac80211.c
+++ b/drivers/net/wireless/mediatek/mt76/mac80211.c
@@ -1116,6 +1116,10 @@ void mt76_update_survey(struct mt76_phy *phy)
 	struct mt76_dev *dev = phy->dev;
 	ktime_t cur_time;
 
+	/* a stopped band does not listen to its channel */
+	if (!test_bit(MT76_STATE_RUNNING, &phy->state))
+		return;
+
 	if (dev->drv->update_survey)
 		dev->drv->update_survey(phy);
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..c1add3913 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -52,6 +52,8 @@ int mt7996_run(struct mt7996_phy *phy)
 	if (ret)
 		goto disable_radio;
 
+	/* leave out the time the band was stopped */
+	phy->mt76->survey_time = ktime_get_boottime();
 	set_bit(MT76_STATE_RUNNING, &phy->mt76->state);
 
 	ieee80211_queue_delayed_work(dev->mphy.hw, &phy->mt76->mac_work,

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261228-mt7996-survey-8ad1e582fa0e

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



