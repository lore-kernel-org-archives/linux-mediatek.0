Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFD4606A333
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 18:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tayk8YOV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRxnfoZE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=; b=Tayk8YOVE0qqr97fmhE8QZrHDI
	BVbiONVDNfYSbUcEiqQnpimvsMvwRmqVv4+BXMsYvhsxecPvREwE/IRrtGIRak5TBt/lu85F7hjbS
	3TbbXLR93UFKQgpX7BCuafPLN2WTRyhD/07l8Ny9IMa6qabOZDWdfJiLRfEbqGWpdMEP+yZdP2riQ
	Q9AY4onWKOzWVnW2nsqJ+1GDJ+23nXOI37A5FOaOl6B54wP6tJJuMMemHh31Xb+ua7Ngnwfw7ZPUa
	U48xpy6dNAKE0KP/v6yr1KBeL7epxLHOwNrnL6Kr9L7cnJBe+sbPBKf9igZ08ocs/KhSfwVi00pcL
	22CATzwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xed3V-00000003RRp-3ghT;
	Fri, 18 Dec 2026 18:51:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xed3T-00000003RQ6-49m2;
	Fri, 18 Dec 2026 18:51:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1759860EE8;
	Fri, 18 Dec 2026 18:51:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619906;
	b=2PQCHskxh9jZuom/t+cFJMINXpMBrc73juN9QevfO7CLxyMYiyU9rcksjEOggI1DEEW5
	 6uPPdEgl7+GsiOBNGl6JQPT7AQiDPhqhf6/3axW13kHfxxYsEUis1ztkeabLYeeU+VMc0
	 zJKB65+nKe80TIOn2rujnrIaaGJpBRWnzKcKI88glaQirG5o7BVtFXBJK+e58Axwr98q/
	 dCaZTRldOhX8au1IMfkXPDj7YeiQmIEHXZx2k+jcVpR4WnT7mWLCfmRfp8PwPkjs++gjY
	 oCmpPPm5UjNzEobzbnhnEWE9h0EuKNsLAIASMS+VRzgz09RCevEFLpOUJz+7jYgRy+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=;
	b=KWZxO8ZVfKCuCi//9APA6ZKDppRvjmIE9BhKzTR0UbXmUAMvddMRq7o9XxIDjywKjzqc
	 ++VNMfXIb1sykntghrZYnu1VX/2X3viiLfmO3hVzgtrQ+vYUr5dP78YrgCvaIB3GTMjWp
	 M1UwFY6UC71O8AWJHxK+t1N7r3KZXtzoBwIsL3nsu2jpp1vsij1zzgG4ZykzTLW0Srefz
	 551d3tqvOrC6ydjTXISCHJcVSPE/tx199W6jIf/CKM6q7yVpt1+z7ExeimIOd3cm5mgQl
	 17Z0xJhpUrychGwoWw9vhfwzpvufppUcxWqaueJI9WV4a/MHwBK4E6Bs7kzx4Ae5eRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26DA51F000DB;
	Fri, 18 Dec 2026 18:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619906;
	bh=wlLhXoxPYwW6pkFgGVE4IMBBKKWWzPntgJz9Pjst9Vg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HRxnfoZE46ytMKMoVqi70HJCvoKyQJH9RYQSetdzerSnAptKvBtIhiHj/bz/CSbR1
	 ASAj9YBlQveiKR15Cq5CEaiLjemS2TogdSlIZTGWXGGGa9zSUb10Zzzk7IW16XOFZQ
	 75aCLg2+ZMGnloBfkJfuxxu2nrhv1WOMK7CkKaGQu2rQjk+jY2ejXU6B03ae1aLIX3
	 24x7SAK9tDtCcVXPHR0HGyBL6Kj/kRBTE4niLLoJGi2Q/30hv+llGuDJQ3n/6VugSA
	 iCL74jBrJZPFfrOaLTNLqnMvjoYFg/orD1bVt79iPSj0XKt0XNdCa/sl4GnrURo1s9
	 BZ85HTQCx3PWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB95E5547B;
	Fri, 18 Dec 2026 18:51:45 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 13:51:45 -0500
Subject: [PATCH mt76 v2 2/2] wifi: mt76: mt7615: do not fail a scheduled
 scan stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-disp-2d130fbf-v2-2-a7e077da80eb@proton.me>
References: <20261218-b4-disp-2d130fbf-v2-0-a7e077da80eb@proton.me>
In-Reply-To: <20261218-b4-disp-2d130fbf-v2-0-a7e077da80eb@proton.me>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Nelson Yu <nelson.yu@mediatek.com>, 
 Soul Huang <Soul.Huang@mediatek.com>, linux-kernel@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, Quan Zhou <quan.zhou@mediatek.com>, 
 linux-mediatek@lists.infradead.org, Leon Yen <leon.yen@mediatek.com>, 
 linux-wireless@vger.kernel.org, Deren Wu <deren.wu@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, Sean Wang <sean.wang@mediatek.com>, 
 Hao Zhang <hao.zhang@mediatek.com>, Rong Yan <rong.yan@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619904; l=2515;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=nQ5HBmacfvqcygs32JFq6q5tWn56j//FQ0sIvXBDIpc=;
 b=niyQiITdhN5HKPo/AQUV9uBY/Y5WtbthmZ9tkAcUnmQxi4G65X9q8gzZPphxC5FuPLyRframM
 gS4iAV9b3rBATIRFpZkYXZ/G/JOFsxSf1E2n7f5GpJJJHvWADrKp8/y
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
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
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

mt7615_stop_sched_scan() returns the error from its MCU command. As on
mt7921 and mt7925, cfg80211 then keeps the scheduled scan request, and
mac80211 keeps its pointer to the interface. mt76 never reports the
stop itself. By inspection, the results are the same: a WARN_ON when
the interface is closed, no new scheduled scan, and a later read of
freed memory.

Send the command and return 0 whatever it returns.

Fixes: 20305f981774 ("mt76: mt7615: introduce scheduled scan support")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
By inspection. Built with 1/2, not run: I have no software model of an
MT7615 or MT7663 device.

mt7615_stop_sched_scan() has the same shape as mt7921's stop op. It
calls the same helper, mt76_connac_mcu_sched_scan_enable(), and returns
its error. The helper does not wait for an answer. mt76 does not report
the stop later here either, so cfg80211 keeps the request and mac80211
keeps its pointer to the interface, as in 1/2.

The op is used only with the offload firmware, which only the MT7663
has: without it, mt7615_check_offload_capability() removes the
scheduled scan ops, and mt7615_stop_sched_scan() returns -EOPNOTSUPP.
That return is kept, because no request can exist then.

On mt7663u the command goes out with usb_bulk_msg(), as on mt7921u,
so an unplugged device fails it the same way. 1/2's notes on a device
that still works apply here too.
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index f526e86021b2..e12fbaf0c2e6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1178,16 +1178,18 @@ mt7615_stop_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 {
 	struct mt7615_dev *dev = mt7615_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
-	int err;
 
 	if (!mt7615_firmware_offload(dev))
 		return -EOPNOTSUPP;
 
 	mt7615_mutex_acquire(dev);
-	err = mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
+	mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
 	mt7615_mutex_release(dev);
 
-	return err;
+	/* The driver does not report the stop later, so an error here would
+	 * leave the scan active for cfg80211 and mac80211.
+	 */
+	return 0;
 }
 
 static int mt7615_remain_on_channel(struct ieee80211_hw *hw,

-- 
2.56.1



