Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F92C606A332
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 18:51:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hYj+roms;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRbAZljF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FV4r2z3s5nBfUvUNZv/R9925qEtYOhHKBR71MKCCaTg=; b=hYj+romssZz0KNcFpWUo5lEpnO
	OonvIRi3PBzrQd8mftcrZlOIw0h+KODhdMI1IOsEeW1pstqfOmXEetw77b/JzXvgppPH4nI/5YxyP
	SQJnl/lxMRrhUiKlrRsuwzYL9l5VFzrWd3smTdh4o9gVu6HyWgCl4Lw8eg7b7sHsI2daqPVi9CduG
	VK+CABpknsRGOGQJ2P6L248q7FHO9mwB/NUofNuSF2iC8tymzFDRQOC3ea3iPBXbM2tc/yJRr/Lcs
	3o6IhudONFlU/o24GYS+fC4VhvJ2MpairdfSScGSD6+cwgY/b0LPcoliaIVKB/r9CnSepPsIm2l1/
	fF87JsQA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xed3V-00000003RRD-2pK8;
	Fri, 18 Dec 2026 18:51:49 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xed3T-00000003RQ4-1M65;
	Fri, 18 Dec 2026 18:51:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C380D44270;
	Fri, 18 Dec 2026 18:51:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797619906;
	b=B3iihXCbR4YgZFt++QG3azQnc8VcjOVwnT7bexDnQ0DHFkE9rgcDG238AP36GwwI5iKy
	 uwysp17z7Gp24IeU7H1gfofb3F7y6koGOeYZH4CBaXcvCPEp7MXkz/p2CVPB/7vVMPIGX
	 yOdNZ17i3bLkqyNmwFWZcxTFH3D2XpPyEdCx7Cw/LRjye3KXJAKJLDq0Nl2ufx8Jr+243
	 G0NDKPbyJHc4Rtuc7c5m2HuFyR6skJHXMBOsQrglJbl8LijzywbQXE8A8/ADAhlo2LmCb
	 KdovxJBTaw4lkyyW/HF0j8D40EO7GTh01w77+ghehoDtU4sR+37ojd8jd87Ao/WKUSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797619906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FV4r2z3s5nBfUvUNZv/R9925qEtYOhHKBR71MKCCaTg=;
	b=q+NpTij0gcwFXznGsQh7vllQ/ngGH86helkxRmm9vOSdJbd8+LsrZokq2qgUcFWYmGPB
	 /xx5dgyL/wyxjZc/+irWdYBKPX/t/7M1p9Yg4gjor0MSEcn6JE1pqBupkuAf5C8SKzPU3
	 Jp6i4+B1gIUr1tGUWktQJa1n3qmZ+U8QN1tBeCDwJuzpUNth7dw8XqSfhhBYVnCfMcBzO
	 QU5vTapHgiFgq4rFhTVM7Y6GhkGU6wW9ECtpUpu3NcYqu9XEUKZZ9El963fa08cGa0FUp
	 EDPqs/7Pj7fPxd1YryLksWgTotaTpNzwlDJ7RIbwmxxqwbZxONrDTtJfAs8Y9KxB5gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DE8D91F000DA;
	Fri, 18 Dec 2026 18:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619906;
	bh=FV4r2z3s5nBfUvUNZv/R9925qEtYOhHKBR71MKCCaTg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KRbAZljFI4rZXSuA+HWiS4Z3anyaKguOxQHPUKlichwCeC8sXz/Qogl0NQVhrfK48
	 qRX9UJ8MpnuzE0BESnFCHkc2mW4RtWvPnINXBs9wDTS345W6m8EomrKzGfXV47W+tu
	 d6nXTBiNZK+WNCzV1LDNmjIH0qIWefKcXMLrZ++ETXkS524jywsjEr3H4wMtKe6am1
	 aHraGGcjdDD0M+M6uYWksG+CXHG0sXH1e2oAtLt4vQ3oyrpHV59ikCv2wfwhcZhVFo
	 qxOpL9mIcl2xxlWbM5+70TyjAZpovBocAuHLVVBOmWehaGp9vvWpZ3ITyddDl8leVo
	 D3w5IHc0Z/ycA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB4655473;
	Fri, 18 Dec 2026 18:51:45 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 13:51:44 -0500
Subject: [PATCH mt76 v2 1/2] wifi: mt76: mt7921, mt7925: do not fail a
 scheduled scan stop
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-disp-2d130fbf-v2-1-a7e077da80eb@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797619904; l=9912;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=6BkXyl1XzVf8IZlVe7O3pAlP+8jBRzDFaz/M4axjq20=;
 b=fXbcpYlgSSDN6Kag9LGhjDMEzcKYIXxmVGjR7X1inpndY3xXmPIdY0Bb02TKqu5xJc+RmelkM
 jIn5m2ZCk3QBYmE7MOY9nbqtbtGxo25F8YA5Ctn0PIqW9Ix5cnfxZZw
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

mt7921_stop_sched_scan() and mt7925_stop_sched_scan() return the error
from their MCU command. cfg80211 then keeps the scheduled scan request,
and mac80211 keeps its pointer to the interface, until a later stop
works: mt76 never reports the stop itself. cfg80211 refuses a new
scheduled scan. If the stop fails when the interface is closed, the
WARN_ON in cfg80211_netdev_notifier_call() fires. Once that interface
is deleted, a later stop reads freed memory (KASAN: use-after-free in
ieee80211_request_sched_scan_stop()).

Send the command and return 0 whatever it returns, as wlcore, brcmfmac
and wil6210 do. A device that still works and missed the command may
go on scanning; cfg80211 ignores its results. On mt7925, also clear
MT76_HW_SCHED_SCANNING: it stays set when the command cannot be allocated,
and while it is set the driver does not put the device to sleep.

Fixes: 29f9d8b08b8c ("mt76: mt7921: introduce schedule scan support")
Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
The stop command fails when the device is unplugged, when a transfer
fails or the bus is hung, when the command cannot be allocated, and
on mt7925 when the firmware does not answer.

Run on software models of the MT7921U and the MT7925U (lab copies of
raw_gadget and dummy_hcd) under KASAN and lockdep. I built
drivers/net/wireless/mediatek/mt76 from the mt76 tree at 5b05cc15b1f4
as modules, with and without the patch, for a 7.4-rc5 kernel made
from wireless-next at cf8d283d5db6. "Before" is the tree as it is;
"after" is the tree with v1 of this patch. The last two mt7925u cases
were also run on v2. A scheduled scan is started with "iw dev <if>
scan sched_start interval 5000". The first value in each result is
what the stop op returned.

mt7921u:

  Unplug, 5 s after the start.
    before:  -19. Two WARNINGs after the "USB disconnect" line:
               net/wireless/core.c:1905 at
               cfg80211_netdev_notifier_call
               net/mac80211/driver-ops.h:333 at
               ieee80211_request_sched_scan_stop
             The second comes when cfg80211 tries the stop again,
             for an interface that the driver no longer has
    after:   0. No kernel report

  Hung bus. The model stops answering vendor requests. The control
  timeout marks the bus hung, and the driver resets the USB device.
  The reset closes the interface.
    before:  -5. The same two WARNINGs
    after:   0. The reset runs, a new interface comes up, no kernel
             report

  One failed transfer. A modified dummy_hcd fails one transfer on
  the command endpoint with -EPROTO. Then
  "iw dev <if> scan sched_stop" and the same sched_start again.
    before:  -71, and sched_stop fails with it. The second
             sched_start fails with -EINPROGRESS, and the driver's
             start op is not called
    after:   0, and sched_stop returns 0. The second sched_start
             returns 0, and the model gets the request and the
             enable command again

  The read of freed memory. A monitor interface is added and brought
  up alongside the station interface, and the scheduled scan runs on
  the station interface. dummy_hcd fails every transfer on the
  command endpoint with -EPROTO. Then "ip link set <if> down",
  "iw dev <if> del" and "iw dev <mon> scan sched_stop".
    before:  -71 on link down, and the two WARNINGs. At the
             sched_stop, 5 ms after free_netdev() for the station
             interface:
               BUG: KASAN: use-after-free in
               ieee80211_request_sched_scan_stop+0x6e7/0x7b0
               Read of size 8 at addr ffff8881138e15a8 by task iw/2917
                ieee80211_request_sched_scan_stop
                cfg80211_stop_sched_scan_req
                nl80211_stop_sched_scan
             The address is in the freed net_device, 2024 bytes
             into mac80211's data for that interface
    after:   0 on link down. No kernel report. The sched_stop fails
             with -ENOENT: no request is left

  A device that answers. sched_stop, the same sched_start again,
  then rmmod with the scan running.
    before and after:  every command returns 0, no kernel report

mt7925u:

  Unplug, 5 s after the start.
    before:  -19. The same two WARNINGs
    after:   0. No kernel report

  No answer. The model is set not to answer the command that stops
  the scheduled scan. Then "ip link set <if> down", which sends it.
    before:  "Message 00020016 (seq 5) timeout", and -110 after
             3.0 s. The same two WARNINGs
    after:   the same line, and 0 after 3.0 s. No kernel report
  In both runs, the timeout queues a chip reset, and the reset loads
  the firmware again.

  A device that answers, with the patch only: sched_stop, the same
  sched_start again and rmmod return 0, no kernel report.

  The runs above are v1's. v2 adds a clear_bit() on mt7925. Of the
  modules built, only mt7925-common.ko differs between v1 and v2. In
  the mt7925u runs above, the command was allocated, so the bit was
  already clear (by inspection). These two cases were run on v2:

  A device that answers: sched_stop, the same sched_start again, and
  a second sched_stop.
    v1 and v2:  every command returns 0. MT76_HW_SCHED_SCANNING is
                set after each start and clear after each stop. The
                model gets each stop command. No kernel report

  The stop command cannot be allocated (-ENOMEM). failslab (fail-nth
  on the task that sends the stop) fails the allocation in
  mt7925_mcu_sched_scan_enable(), and a test module reads
  MT76_HW_SCHED_SCANNING.
    before:  -12, and the bit stays set until a second stop, which
             reaches the model and clears it
    v1:      0, and the bit stays set to the end of the run
    v2:      0, and the bit is clear
  In all three, the failed stop sends nothing to the model. No kernel
  report.

By inspection, not run: that the set bit keeps the device awake.
mt7925u does not use runtime power save, so the runs show only the
bit.

The read of freed memory was not run on mt7925u. The read is in
mac80211, the same for both drivers.

By inspection, not run: if a request is still listed when the wiphy
goes away, it is leaked. wiphy_unregister() does not free it.

What the patch gives up. After a failed stop on a device that still
answers (one bad transfer, -ENOMEM), the firmware may go on with its
scheduled scan while cfg80211 has no request. cfg80211 then ignores
the result events: cfg80211_sched_scan_results() finds no request.
In the -ENOMEM run above, with v1 and v2, the model's scheduled scan
stayed on. The model was then made to send one scheduled scan result
event (UNI_EVENT_SCAN_DONE_NLO). It reached
ieee80211_sched_scan_results(), and cfg80211 found no request. No
kernel report. The next sched_start sends a new request and a new
enable command. User space also no longer gets the error from
NL80211_CMD_STOP_SCHED_SCAN, and cannot try the stop again: the
request is gone, so a second stop fails with -ENOENT.

On mt7921, 0 from the stop never meant that the firmware had stopped:
mt76_connac_mcu_sched_scan_enable() does not wait for an answer, and
it clears MT76_HW_SCHED_SCANNING before it allocates and sends the
command. With v2, the mt7925 stop also leaves the bit clear, whatever
the command returns. mt7925 waits for the answer, and when none comes
it queues a chip reset.

Each case was run once, except the two cases added for v2, which were
run twice. Not run: a system sleep with a scheduled scan running. Not
tested: a real adapter, and PCIe and SDIO (mt7921e, mt7921s and
mt7925e use the same two stop ops).
---
 drivers/net/wireless/mediatek/mt76/mt7921/main.c |  8 +++++---
 drivers/net/wireless/mediatek/mt76/mt7925/main.c | 10 +++++++---
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 2cdaeece5b36..0a137685d18e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1182,13 +1182,15 @@ mt7921_stop_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
-	int err;
 
 	mt792x_mutex_acquire(dev);
-	err = mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
+	mt76_connac_mcu_sched_scan_enable(mphy, vif, false);
 	mt792x_mutex_release(dev);
 
-	return err;
+	/* The driver does not report the stop later, so an error here would
+	 * leave the scan active for cfg80211 and mac80211.
+	 */
+	return 0;
 }
 
 static int
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/main.c b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
index d422ec6dd41e..9b3895563a75 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/main.c
@@ -2518,14 +2518,18 @@ mt7925_stop_sched_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif)
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 	struct mt76_phy *mphy = hw->priv;
-	int err;
 
 	mt792x_mutex_acquire(dev);
-	err = mt7925_mcu_sched_scan_enable(mphy, vif, false);
+	mt7925_mcu_sched_scan_enable(mphy, vif, false);
+	/* still set if the command could not be allocated */
+	clear_bit(MT76_HW_SCHED_SCANNING, &mphy->state);
 	mt7925_sched_scan_dev_release(dev, vif);
 	mt792x_mutex_release(dev);
 
-	return err;
+	/* The driver does not report the stop later, so an error here would
+	 * leave the scan active for cfg80211 and mac80211.
+	 */
+	return 0;
 }
 
 static int

-- 
2.56.1



