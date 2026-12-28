Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A64606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 01:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m/DEbC3V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keLCIoEa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FsLK2etuNc393GE9xlcOtErzpZg4ivBZr+1arqPPuyw=; b=m/DEbC3VbQPyddGzBF8R+4XQg6
	t0tH26Qj2ai+lzaqdBE5vvqlf0qos+Citfa3ACV/laBk856dkXybBpWNR9L2NfRucOQCV0CNnru7o
	OZYTFclkYdFEC2zsmkUfzt83Fb8lwNeeVSfyG4bdNf1ujbZ5PBezG8tq60kYMqJf8q2z5OziQvhnv
	IKFn1+kMBH4T9yX1LGXG+b4t1zvVYHmq/+NAf2YpITVX0s37Fo4lqYjDcE2GO9buv9CIQzbLvYSCI
	DhXjVLfgsaI2EWBDAdz12ipNOlobrayDw3RlMU3PESugBwRWHkkgZR1Vq509KfOm+Ke+ZtonErOhB
	xgHznkRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzlG-00000001RQs-0UGh;
	Mon, 28 Dec 2026 01:42:54 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhzlF-00000001RQl-17yz
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 01:42:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6DDB160CDF;
	Mon, 28 Dec 2026 01:42:52 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798422172;
	b=w1X1IM+xpCmQM8feVaNR0Aqj7wI3Pe7MM1Zl9VLI9T1j5nWdWkvW2uZI8i5Vk6kXgPRp
	 Nq1G7My9XdW9Ez7MWeeZweuoEZnXcYzJoutxVnMqsXjhMwnOQldjNtZgXAirFFCcqTlj2
	 Tf1lsJvZj2l4rvGrGIi81uDeJnZAd3/cV1KAZwejIMhGB7pS6YDtu62uBY3IMPPYon7Jr
	 k7mg/DOBaYXCbnC2NEIO53ElpZnIdN7nmUDecdX3QT/fSuXjajAMShhXTRJObZcOynj58
	 vD3ESUxJ/AtNKPa1tltcIiYwuOnmcc4uw9CaHupEZvj9B4Q4GCEvSmC4F2uIsloTZ+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798422172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FsLK2etuNc393GE9xlcOtErzpZg4ivBZr+1arqPPuyw=;
	b=m5lGCuaUgUDIE8zJYIsVFaTHiePPT4y6zw0B7EpLbHverJexrTYa1DmE4CQNj8R+Gth1
	 OR7GDiYMP7JU9jVAWU42XcqJS4mD6iayeoSAG7pqkyWiiCImQZDPRyWGlQWKBsvEFtnIH
	 fWYISGTzUtKzlqC7CtaDQx/bLKE3odHM+eA/zFktN0MldHAKCRGVLlQHT52L0SB2cupuq
	 lYTHmBRQXX4dnBMsNaIQKgl16GhEd1OY/3rzNY3OxqyS3tVQ5VV2rdkY668Qr4bGatGX6
	 2UBAt+57NCVKplxuJsSwD4gjtzZe+gvuFhycM9IXy/Qt1qhEHLMX0n/9rQ4FKWvlZ2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AF6AA1F000D9;
	Mon, 28 Dec 2026 01:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798422172;
	bh=FsLK2etuNc393GE9xlcOtErzpZg4ivBZr+1arqPPuyw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=keLCIoEa5L3e9AVbLvi2ybs9bucz5usnr6dEcStI15uaEJBSXEns8+pWqZqAZ5UWn
	 qMrBOnpUh77grq6uSG5IgQuWZ4ifDv7reO5sZznGp4qvcMRDlixa7pTxoSXgnyvn4U
	 gn2g2B0zWmbhkwNQyzQusIXON1NPCZrdTcMIbmFmyl3m7F9djgALvhc885mDPmTn9A
	 rpl7lAbfPCHaRhtahbmLUtbZS1yJS5NETPNLEzVAuO5fklFUj13PR1NkL8yEGzdIkN
	 htQadCTv+lxM7qnObxM86ZzofJFGW/oSqaPxXjDx0U5kQpyQ6qLRcr2oRTWF1npwQn
	 uzjmHTKHzSCNA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D57B58237;
	Mon, 28 Dec 2026 01:42:51 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 02:42:37 +0100
Subject: [PATCH mt76] wifi: mt76: mt7996: do not queue mac_work on a
 stopped phy
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-b4-mt7996-mac-work-v1-1-7debf1cbb924@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMyw6CMBBFf4XM2omlMcX6K4bFTJlKNRTT4iMh/
 LstLs/JuXeFLClIhkuzQpJ3yGGOBdpDA26keBMMQ2HQSptW6zPyCaels9bgRA4/c3qgV9wpS8T
 sBcrwmcSH7356hRIb6P82v/gubql/tWPKgpwourGqyMNxr7ftB2VNP7+XAAAA
X-Change-ID: 20261228-b4-mt7996-mac-work-f0b709aabbfe
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798422170; l=2989;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=NmzqyY1WqHdna3Mt+om9EsD1yOtB+PkQf8Lnud0J38g=;
 b=3Iz3M4djeNWDZD91Nc5jY02BhzarcTWhRcqIsSCKVDFeoUaEUCN6jdAOmUXa4Z2lXZU2yED+h
 jIYd8pGoL1RB9Q0+vKQFP/ZTZTUUkyp/r/s7HjKU9rbb7JVFQAHCpex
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

mt7996_reconfig_complete() queues mac_work on every phy, including phys
that are not running. Once queued, mac_work queues itself again at the end
of every run until mt7996_stop_phy() cancels it. But mt7996_stop_phy()
does nothing for a phy that is not running, so there the work is never
cancelled.

When the driver is unloaded after a full chip reset with one band
disabled, the timer of mac_work fires after ieee80211_unregister_hw() has
destroyed the workqueue:

  BUG: KASAN: slab-use-after-free in __queue_work+0x74/0x688
  Read of size 4 at addr ffffff8005f82500 by task swapper/0/0
  Call trace:
   __queue_work+0x74/0x688
   delayed_work_timer_fn+0x38/0x50
   call_timer_fn.isra.0+0x34/0xb8
   __run_timers+0x2e4/0x420
  Freed by task 0:
   kfree+0xdc/0x3d8
   rcu_free_wq+0x4c/0xa4
  workqueue: cannot queue mt7996_mac_work [mt7996e] on wq phy0

Queue the work only on running phys.

Fixes: ace5d3b6b49e ("wifi: mt76: mt7996: improve hardware restart reliability")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the cause and write the fix, reviewed it
and tested it as described below.

Tested on an ASUS RT-BE59 (MT7991AV, PCI ID 14c3:7992) with 2.4 GHz
disabled, using the mt76 driver from this tree (238127baf887) on OpenWrt's
6.18 kernel and mac80211, with small changes to make it build and load
there. Without the fix, one full reset followed by an unload gave the
report above, and five full resets followed by an unload gave only the
"cannot queue" warning. With the fix, five full resets followed by an
unload are clean.

The end of the L1 recovery in mt7996_mac_reset_work() also queues mac_work
on every phy, so that path looks broken as well. I left it unchanged
because I could not trigger an L1 recovery on this device: the firmware
answers the request (UNI_CMD_SER_TRIGGER) with status 0, but never starts
the recovery, also after UNI_CMD_SER_ENABLE and with the recovery mask set
to 0x7f. Does anyone know how to trigger one?
---
 drivers/net/wireless/mediatek/mt76/mt7996/main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 27d9c3cea..530607ace 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -3302,9 +3302,13 @@ mt7996_reconfig_complete(struct ieee80211_hw *hw,
 	struct mt7996_phy *phy;
 
 	ieee80211_wake_queues(hw);
-	mt7996_for_each_phy(dev, phy)
+	mt7996_for_each_phy(dev, phy) {
+		if (!test_bit(MT76_STATE_RUNNING, &phy->mt76->state))
+			continue;
+
 		ieee80211_queue_delayed_work(hw, &phy->mt76->mac_work,
 					     MT7996_WATCHDOG_TIME);
+	}
 }
 
 static int

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261228-b4-mt7996-mac-work-f0b709aabbfe

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



