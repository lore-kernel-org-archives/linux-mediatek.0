Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F0A606A326
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 16:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0GX4YGCS;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=N6+zQMSC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=o+di2FIR8v552YUrbnlXjFJKw8LMMi57nDzQJR8R5jA=; b=0GX4YGCSjMrNU2c8rXWHFHpPl5
	kU4utLdCeH/XLhHqL2YnRJcORooOStmWkb67A3Tp37TnmXh6IY3WTNZAqvvik8+SOEawPuMQjuEGy
	7AGPpC2sif3aVZeLAUKuDr5NYQDixqah5d+Rtr5iwn1duowysWxCp8r0UULrSvR6jqOKTC8N2iJXo
	Oha6JqBVXBmUx0W3x5NQuaeifLdrZg//jO4b2YRQsczPNv1KBo2x4M4iZIcs4mRJJUUCTmgb8LYeo
	QmGuCCnldvug/Zpew6nc/5oOPns3UFcnBlBQC+fOBQR9XdoK9UEcYz56nJc17n8NG6rYGF33+XH8Y
	1MjKgGOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUxK-0000000B6HV-0s78;
	Tue, 15 Dec 2026 16:00:46 +0000
Received: from mail-m49198.qiye.163.com ([45.254.49.198])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdUwe-0000000B5pO-2yTn;
	Tue, 15 Dec 2026 16:00:31 +0000
Received: from localhost.localdomain (unknown [58.250.109.66])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71076dca3;
	Wed, 16 Dec 2026 00:00:00 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-sound@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH] ASoC: mediatek: btcvsd: bound bt_sram_addr index in mtk_btcvsd_write_to_bt()
Date: Wed, 16 Dec 2026 00:00:00 +0800
Message-ID: <20261215160000.95930-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27a6ea18f03a1kunm9a8f29721f2904
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQklLVkpNGEhLSExLTR1JSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJTktVSktCVU1NWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=N6+zQMSCNkl+ZOLY1yz1B5pInsWRY8m92wzPvtGv1HxUkESRUq5P5Pkkwz1OEe0uRfN8k3LL4AE5F3TuKPULLO/ZfDrTEue3a1pl9FyLvMI0Re5E790gZeWg+4RU2/+JEKkk6Cyx6FyuSjJkGrWz02OtqSv/KEtnytINJfCV/VY=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=o+di2FIR8v552YUrbnlXjFJKw8LMMi57nDzQJR8R5jA=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_080005_166282_9FFA97B0 
X-CRM114-Status: UNSURE (   9.73  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In mtk_btcvsd_write_to_bt(), each unseen SRAM address read from
*bt->bt_reg_pkt_w unconditionally increments
bt->tx->buffer_info.num_valid_addr and stores ap_addr_tx at
bt->tx->buffer_info.bt_sram_addr[next_idx]. Because bt_sram_addr has a
fixed capacity of 20 elements, receiving more than 20 distinct SRAM
addresses from the BT subsystem causes an out-of-bounds write into
adjacent fields of struct mtk_btcvsd_snd_hw_info and slab memory in IRQ
context.

Check next_idx < ARRAY_SIZE(bt->tx->buffer_info.bt_sram_addr) under
bt->tx_lock before recording the address and advancing num_valid_addr.

Fixes: 4bd8597dc36c ("ASoC: mediatek: add btcvsd driver")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 sound/soc/mediatek/common/mtk-btcvsd.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/sound/soc/mediatek/common/mtk-btcvsd.c b/sound/soc/mediatek/common/mtk-btcvsd.c
index 19329dd7c..fa7e95bf9 100644
--- a/sound/soc/mediatek/common/mtk-btcvsd.c
+++ b/sound/soc/mediatek/common/mtk-btcvsd.c
@@ -457,15 +457,24 @@ static int mtk_btcvsd_write_to_bt(struct mtk_btcvsd_snd *bt,
 	}
 	if (new_ap_addr_tx) {
 		unsigned int next_idx;
+		bool recorded = false;
 
 		scoped_guard(spinlock_irqsave, &bt->tx_lock) {
-			bt->tx->buffer_info.num_valid_addr++;
-			next_idx = bt->tx->buffer_info.num_valid_addr - 1;
-			bt->tx->buffer_info.bt_sram_addr[next_idx] = ap_addr_tx;
+			next_idx = bt->tx->buffer_info.num_valid_addr;
+			if (next_idx < ARRAY_SIZE(bt->tx->buffer_info.bt_sram_addr)) {
+				bt->tx->buffer_info.bt_sram_addr[next_idx] = ap_addr_tx;
+				bt->tx->buffer_info.num_valid_addr = next_idx + 1;
+				recorded = true;
+			}
 		}
-		dev_info(bt->dev, "%s(), new ap_addr_tx = 0x%lx, num_valid_addr %d\n",
-			 __func__, ap_addr_tx,
-			 bt->tx->buffer_info.num_valid_addr);
+		if (recorded)
+			dev_info(bt->dev, "%s(), new ap_addr_tx = 0x%lx, num_valid_addr %u\n",
+				 __func__, ap_addr_tx,
+				 bt->tx->buffer_info.num_valid_addr);
+		else
+			dev_warn_ratelimited(bt->dev,
+					     "%s(), bt_sram_addr table full\n",
+					     __func__);
 	}
 
 	if (bt->tx->mute)
-- 
2.34.1


