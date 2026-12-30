Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2134B606A31F
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 15:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ko83Zhlq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QUi7Xopj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2HcTnbd0FT5DuaxOZRkMMj8sf6V2nWyKepUXX60U7Mg=; b=ko83Zhlq577WNtrZ0r/Ol9Msa2
	a+WOFImFdW/KA91F1QE/vuOK88oZ8pYDrJFjoJHrTOcBfd8qvGrFkFFKFMxRQTurYt37z36OjUC/c
	PujNqJE6D/FiP0ueM5TmAtTExn1nOU6d8SQz1Z9OUWDAa7Ji9gpYsB4NCEH0kz0dMDDuURLw/h/vM
	ySf803l7PUsQ2Sjufi91jU27FcBNMdggHyOPTpdeDsVKd5f4pofASHsgMtpCvzwDsWEpqg3ARDqoS
	zUC7DYyK8Yk8R3Hsc2HNzec/tX7cjge02oyxn80Ng+BMQi+4Fnqby9PFXfyEaVQJjGkAN1BlvKowS
	ULwvT1MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivNH-00000005wtg-1mDA;
	Wed, 30 Dec 2026 15:13:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivNF-00000005wtX-3vft
	for linux-mediatek@lists.infradead.org;
	Wed, 30 Dec 2026 15:13:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 604B6441FE;
	Wed, 30 Dec 2026 15:13:57 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798643637;
	b=QoZoQJQwDvGcg9+uWbLx15QDgWsQB759USnLIt83Dgey9eVUSbPXNE6s8NN9LbLYJOCR
	 F7pGaNwiYA0xfdxFCLC9AD8k057qIFaV2/p7fe7/1burNnANXsyKoqGYCB2PPqVG9//kz
	 TWlpq3xwoQq1iLwDOAjG3uHKPgWInm973CGLXewBUKt6dy7/Trp9mDWN0oxCNGjAcWUP5
	 HEZOf+j9fcnEc6cbmlCREDo6jxkiLnInSIqYJD3iORf2NAbdfDquUmef67nDcMGxR3f6F
	 UnUNBZrPAKJ+yJ701Go6AcnZ4TyMyAK177LYnclCkCblVvmJHkJMGGluCpMPALIKdrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798643637;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2HcTnbd0FT5DuaxOZRkMMj8sf6V2nWyKepUXX60U7Mg=;
	b=He557DWTcN1Z39bbFeYwuvRpcI9of5ytDd4Z6Z3gr20YqOR/Ap3tNwN2FRevhGAoZ85N
	 0t3QYiSGBFtbilh2Vb62eNzzgMjACLIZ+VnfPcMbmqHzgqCW8x1AQ4S45+BpSK4ptgZhq
	 62btHCxY378UzNaCiPGgiGrIyJdSVfIOUoFjYCyaB8wm2Hg48+5/KQhOfe9snOTUhgURB
	 YajZHSbkFccJ4f08T6Z6V6M4heuNGGihHB4FU8IZ4/7RptGrbZo98zkU69QBw/eEx3Row
	 K9meao2F+4kw2SEajO+WA+A8dR84hb0FOg1Ml1Rp9C9jzanSIiEksz/DEbNLy1e67xg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB3511F000D9;
	Wed, 30 Dec 2026 15:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643637;
	bh=2HcTnbd0FT5DuaxOZRkMMj8sf6V2nWyKepUXX60U7Mg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QUi7XopjS5RrOFyvZQd9GeFNFEHOo6uXsYCPWTM6xHewZU/iTJmyOefNNu8GkHqWu
	 fsL2xXshuXbKXSAEGeJjsjrrOm8xSKVKf/Mz7VKY8zcAMW/xLDz9lVBW9JkCEr9K/L
	 ZlX4mgiNvoWQEYQE4K31tIyRh3+kZK3L/twXMuxH5iyMDNumvVLealIJcQCBbyPQs+
	 0kOn6wnQDhitQuxEsgGdmqHa8PqS0qPhc8yh2aEz8ec1vRZFk0I/S+GPILHVGtecSV
	 FRTPJw1EzeSzspqa6DrFEQCnZ+oR62Ys8CrYRVAXvgCA6gyu8TK0/UTdyWJ0PIOQoD
	 TxgAEO73zCJRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5002C58B9D;
	Wed, 30 Dec 2026 15:13:56 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 16:13:55 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: clean up after a failed hardware
 init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-mt7915-failed-init-v1-1-182c14653184@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LM2omAEVOvYrqAYbBjFA2gMWl6d
 6Eu38v7f4HCWbjAeVgg80eKPFMDvRuAZpeujBIag1HGanNQ+KinUR8xOrlzQElSkRSN1gYVPRO
 04StzlO92eoHWW5j+trz9jan2v955Vxh9donmrpIP+61e1x+u3fDYlwAAAA==
X-Change-ID: 20261230-mt7915-failed-init-c0c966d0fbec
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798643635; l=4906;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=YUISkJQnYnlLKDrlppztLkVNQFowa3fpJMWH/6bADi4=;
 b=GJ1tEae8yZ2NG5axiR0PpCgnl1Ce3frcXXC7EQqL7LPZL6/DM8gDAYiJz9neLAkh4hI+WyXmH
 xXKhwfW62ZzCdXmLW+rub2C1ZGPWH32lrX5RYVxEkcTH4cPOqIHkEp2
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christoph Krapp <achterin@gmail.com>

When loading the firmware, reading the EEPROM, applying the group
calibration or setting up the global station entry fails,
mt7915_init_hardware() returns without undoing mt7915_dma_init(). The
probe fails, but the RX buffers, the dummy netdevs and the NAPI threads
stay allocated until the next reboot. The NAPI instances are part of the
device structure, which is freed.

Call mt7915_stop_hardware() in this case, like mt7996 does. Move the
function above its new caller, without changing it.

Fixes: e57b7901469f ("mt76: add mac80211 driver for MT7915 PCIe-based chipsets")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the bug and to write the fix and the test
script. I reviewed the patch. All tests ran on my router.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there. I made the probe
fail at each of the four steps, several times in a row:

                          failed    free memory  NAPI threads  kmemleak
                          probes    per probe    left behind   reports
  without the fix
    firmware              3         -8.6 MiB     15            11
    EEPROM                2         -9.6 MiB     10            10
    group calibration     2         -9.0 MiB     10            7
    global station entry  2         -10.1 MiB    10            8
  with the fix
    firmware              15        no loss      0             0
    EEPROM                6         no loss      0             0
    group calibration     6         no loss      0             0
    global station entry  6         no loss      0             0

For the firmware, I replaced the WM firmware file with an empty one. For
the other steps, I used a debug change that returns -EIO after the step.
My router has no group calibration data, so there the calibration itself
did not run, only its error path.

Free memory varies by a few MiB between runs, also when the probe works.
"No loss" means that the difference was within that variation. With the
fix, kmemleak no longer reports any leaks. It does not track the pages
used for the RX buffers, so those only show up in the free memory. At
the end of each test run, the driver loaded normally again.

Errors inside mt7915_dma_init() are not handled by this patch.
---
 drivers/net/wireless/mediatek/mt76/mt7915/init.c | 51 ++++++++++++++----------
 1 file changed, 30 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/init.c b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
index 4b3bf2648d3d..a8ac1557d2a8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/init.c
@@ -884,6 +884,23 @@ int mt7915_global_wcid_init(struct mt7915_dev *dev)
 	return 0;
 }
 
+static void mt7915_stop_hardware(struct mt7915_dev *dev)
+{
+	int i;
+
+	mt76_for_each_q_rx(&dev->mt76, i) {
+		if (!mt76_queue_is_wed_rro(&dev->mt76.q_rx[i]))
+			napi_disable(&dev->mt76.napi[i]);
+	}
+	mt7915_mcu_exit(dev);
+	mt76_connac2_tx_token_put(&dev->mt76);
+	mt7915_dma_cleanup(dev);
+	tasklet_disable(&dev->mt76.irq_tasklet);
+
+	if (is_mt798x(&dev->mt76))
+		mt7986_wmac_disable(dev);
+}
+
 static int
 mt7915_init_hardware(struct mt7915_dev *dev, struct mt7915_phy *phy2)
 {
@@ -902,19 +919,28 @@ mt7915_init_hardware(struct mt7915_dev *dev, struct mt7915_phy *phy2)
 
 	ret = mt7915_mcu_init(dev);
 	if (ret)
-		return ret;
+		goto error;
 
 	ret = mt7915_eeprom_init(dev);
 	if (ret < 0)
-		return ret;
+		goto error;
 
 	if (dev->cal) {
 		ret = mt7915_mcu_apply_group_cal(dev);
 		if (ret)
-			return ret;
+			goto error;
 	}
 
-	return mt7915_global_wcid_init(dev);
+	ret = mt7915_global_wcid_init(dev);
+	if (ret)
+		goto error;
+
+	return 0;
+
+error:
+	mt7915_stop_hardware(dev);
+
+	return ret;
 }
 
 void mt7915_set_stream_vht_txbf_caps(struct mt7915_phy *phy)
@@ -1256,23 +1282,6 @@ static void mt7915_unregister_ext_phy(struct mt7915_dev *dev)
 	ieee80211_free_hw(mphy->hw);
 }
 
-static void mt7915_stop_hardware(struct mt7915_dev *dev)
-{
-	int i;
-
-	mt76_for_each_q_rx(&dev->mt76, i) {
-		if (!mt76_queue_is_wed_rro(&dev->mt76.q_rx[i]))
-			napi_disable(&dev->mt76.napi[i]);
-	}
-	mt7915_mcu_exit(dev);
-	mt76_connac2_tx_token_put(&dev->mt76);
-	mt7915_dma_cleanup(dev);
-	tasklet_disable(&dev->mt76.irq_tasklet);
-
-	if (is_mt798x(&dev->mt76))
-		mt7986_wmac_disable(dev);
-}
-
 static void mt7915_set_hw_init_done(struct mt7915_dev *dev, bool done)
 {
 	spin_lock_bh(&dev->mt76.lock);

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261230-mt7915-failed-init-c0c966d0fbec

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



