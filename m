Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29204606A68D
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 12:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYs0heOz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xc26++pc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=; b=eYs0heOzTJ4NVHlGe2qTdV8qFz
	JRvKCi1/LQQROf9ROY1g2yG1dDUPcMSp81ypT5HR947P9cPf1fj2//9pW1hT2Uix2KP0gyteCWLPD
	GDlDGXztMjh77bsQX46FlCjlToB7lnJfRT5YuLV/eNLsAyGfRVnvnzyI/NbhsXlBOmKT51fQC6ll2
	1kTEzNU1C1UKPF8KmV+QbEcM0ie53K71GVG5vNbES+7azfju2zV/v8DTyHRJAn7Bd2vZUE8l0hSTi
	sDImmu8RlO/P11CO1o5SZfP1eXlCXkirZtzzpH9jJzMQ5+DBjfVALoOCgodGt6wQ11S/L1ekJ4kAv
	BZv5S34Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFR5-000000005zh-30DQ;
	Thu, 31 Dec 2026 12:39:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjFR3-000000005zL-3RdY
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 12:39:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 27BEF40476;
	Thu, 31 Dec 2026 12:39:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798720752;
	b=yvMr/f3o+REQKwcGsbxjSoQymXDmP3rz/hSAke3BKLj4aLuHAVnfK9WIK+Qi3Uq9X/E8
	 KyUhJwSHWg/Erk+MHGcF29lbOwn5DesPjITiBCmzGMQWePSqb6QPiCRGcQJGCrarAaImI
	 0yDLnwuGlJ2aq4LySYJ3rEn0VG0qkqoUefCXWCdzjUS0z7Kdib3MalLWJO4+Ocrs+PgT+
	 /Hf9r+H5FEVbITatTpZl1/xs545Qyj6Dc6kqa/VH+91Lx9iN+bMIrEUmB4OuCzzIajr4a
	 dLJH+Z6C0bXA4pMg5SsRK6V3yWKDEClwsX1Bsq4BnIZrQVrvlR06YJ4Chq40ZuTA4Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720752;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=;
	b=pSHE+vlTi2gVujt6qILVYV9dBy6Cx+h/fB2ZA/sy7/r8nMouLhupdhlv38q/Jj6gEWGR
	 QbH6t9/PfXh8pS4u5Iitr2hJZfAh7o+5JkLxLq5VLKFrA0N7NiozPnlPRAhfxXrm4NGul
	 lPkiNNjeJHINOcQWrZ2Y9jOsQSBLscWN17bviR4Bl5T8ocTWOZIoXDSo/bstFa9JjRAcr
	 x60F6uPexbQSOaTh0WR1eHx9J8SMJUgtAE+qE6J1IOGh66fcCjXPB12Ahu+83yRaHgGxV
	 K5VWi3peujQaKt9rB+IvxS4cBt5iLr2AMCuCOFIAT13YFzVbixd7Rl+964cWkvTknlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 947DF1F000DB;
	Thu, 31 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798720752;
	bh=qzUyuLqd/5UbF3WTh10SdJDSyKzN1ncDiNet4pTwHps=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Xc26++pcAITg+YVAzR0sFuCniCpc/1T1/Em1GAyerCUkHKBGfMZdeFFVKovNs6bac
	 8uR9ocASNviNXnLhUWYOLn0BjJjGQY3ozhJWbnj5y8wbJI3sTscDM8shSOCsnD3eQH
	 znGOi5ohm6y4A58IdMP6uiLIcHorsKizwjx3b0zSOwasvNy9MCYNNRbdHAAMz6IwqG
	 70FrKQ3+a+3gI9/o+7pOeHoqynM0jN7roYnO/8r0LbLezMB7s2vM/h+GcCReTgrCHg
	 2S966M8pnrUmA2BZ4Bz5lnfdMUX/TjkqdkAgSpFGvFooSJEhCGTypRkzYeh1UdkTQd
	 JAI5LX6hJeVxQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2654358E8F;
	Thu, 31 Dec 2026 12:39:11 +0000 (UTC)
From: Christoph Krapp via B4 Relay <devnull+achterin.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 13:39:10 +0100
Subject: [PATCH mt76] wifi: mt76: mt7915: stop the DMA before emptying the
 queues in a full reset
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-mt7915-rx-dma-hang-v1-1-f49f03f7cd9f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBBFr1Jm7WCSYqReRbrIJBMboVEyVQqld
 zepy/d4/28gXBIL3LoNCn+TpFeuoE8d+MnlB2MKlcEoY7XpNc7LddAXLCuG2WFL0HpFqh9UpBi
 gDt+FY1qP0zvU3sL4t/KhJ/ul/bWOnDBScdlPTWUK56Pe9x9XYgszlwAAAA==
X-Change-ID: 20261231-mt7915-rx-dma-hang-6c0b0390fbfd
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, Christoph Krapp <achterin@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720750; l=2563;
 i=achterin@gmail.com; s=20261228; h=from:subject:message-id;
 bh=93mbs2pzx3eGmqin6pcmnkHIUAMGYc/uJ0qOuXJnWhY=;
 b=d7uWz3j+ALp5WmwQocfY7IjvusDasr5tFWFWelvcU4M0dllYgBCIqx0X3fjqe1oH5+MElv9cO
 NOoYKnj/zlDB7wLVm7/OsKw5hyqPGxa5ptI3UpHvlMtaP+ahcskYjVP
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

mt7915_dma_reset() empties the rx queues while the DMA is still running,
and then resets the chip. If the chip receives something in between, the
rx DMA hangs. The reset does not recover it: the DMA is busy again as soon
as it is enabled, and the chip does not fetch the first firmware command.

The command times out after 5 seconds and the restart fails:

  Message 00000010 (seq 1) timeout
  Could not release semaphore
  Failed to get patch semaphore

The next attempt works, but Wi-Fi is off for about 5 seconds longer.

Stop the DMA before the queues are emptied, as mt7996 does.

Fixes: 8a55712d124f ("wifi: mt76: mt7915: enable full system reset support")
Signed-off-by: Christoph Krapp <achterin@gmail.com>
---
I used an LLM (Claude) to find the cause, write the fix and run the tests
below on my router. I reviewed the patch and the results.

Tested on a D-Link DIR-X1550 A1 (MT7621, MT7915DAN), using the mt76
driver from this tree (238127baf887) on OpenWrt's 6.18 kernel and
mac80211, with small changes to make it build there.

I triggered full resets by writing 7 to sys_recovery. This is how many of
them had the timeout:

test                                without the fix   with the fix
no clients                          10 of 20          0 of 14
phone sending about 900 packets/s   5 of 7            0 of 14

For the test without clients, both drivers also recorded the DMA state.
The rx DMA was busy before the chip reset in all 10 resets with the
timeout, and in none of the other 10.
---
 drivers/net/wireless/mediatek/mt76/mt7915/dma.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/dma.c b/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
index aabd37366e86..b3fb863b49ed 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/dma.c
@@ -593,6 +593,12 @@ int mt7915_dma_reset(struct mt7915_dev *dev, bool force)
 	struct mtk_wed_device *wed = &dev->mt76.mmio.wed;
 	int i;
 
+	/* The rx DMA can hang if it receives something after the rx queues
+	 * are emptied, and the wfsys reset does not recover it.
+	 */
+	if (force)
+		mt7915_dma_disable(dev, false);
+
 	/* clean up hw queues */
 	for (i = 0; i < ARRAY_SIZE(dev->mt76.phy.q_tx); i++) {
 		mt76_queue_tx_cleanup(dev, dev->mphy.q_tx[i], true);

---
base-commit: 238127baf88779c7d6c4656baca0882affd8276d
change-id: 20261231-mt7915-rx-dma-hang-6c0b0390fbfd

Best regards,
--  
Christoph Krapp <achterin@gmail.com>



