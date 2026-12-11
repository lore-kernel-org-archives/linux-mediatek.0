Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E9A60A5BE2
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xw3EMcPo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EA2u6Ctr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=; b=xw3EMcPoTmU+i0
	+vOn4w0ORBLzOUkqIOsS9dMZc5+Iaq75YZLLapqqfI5UQvbgcfzffibODMAOHXyTb7jdW6g+Zc7ol
	8xidmpBxfoknof+9sHGoc4Gm+iqI9R4UJUd8bY1IQ7eka876U6CaUpteTiTuKU0imYV21Fp0A65ts
	fnl+V8I6gYZk5EeuZqy1fqrfFXE8nFJl3xUnRTA+6Gzirb11SWvZj/aCY4iWr7AUKCwrxy9iyGpKw
	s3Q9+EQ8dlTZZkfz2KIkINAa6lUJhDXFtA60dMg6owlN380GLK3lBOJdBoENpeOxUr2IOL6/IvVm0
	d8rwMUV6ADee+lFzw6kQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnI-0000000H3WO-0Kk8;
	Fri, 11 Dec 2026 01:51:32 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnG-0000000H3Vh-2wnI
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:31 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38699cf08dfso478034eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953890; x=1797558690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=;
        b=EA2u6Ctr3ThSXG6W75d74JKtot5CiBWv3CC9cJJxBSTAzjbGf0A+lcrOvbyNYxH+6E
         OpTdGVcUlaYL/wg5KvlzIvnUjYObJ+emhALREDQlKAi57Mlhox7YQ3VYk94ZW+yRCe+o
         SiDoNdhET7K4HcISFfGjYCTOd6+at/NIedCWsq7H7dcnENAa6YWI+zmXP4A6q4mptnIu
         ZFbptZ2cXxYYKgq+z1/GE8Dw7R5uiEMRrW8l647izUJFUXUDeEgyDpdPb4/OrEpKmdcc
         X3bxExZ2c3lA/BxC99/LLtCOsYGvvq6NTYYY2NaZKkLSj+T1IcNB/qHGr0jPtcIiON/g
         afog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953890; x=1797558690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j0AmIZa7TfFFngFPdfme3kIB8BsEVS26hCFNdl7vR5A=;
        b=H67jdWkNNyP5kEGj0eqrMOoQXFC+0PQn7unqcNJ7UxQw9X4tlAmOijZ0qc4kKKmYAH
         wwa41C+Y5EdLwDdMvyPLbqgfb8ezrr0V6Ny4R4YeVNJCTnKaZnNE7l/rCAOfmcC4XspW
         e507L/2OmSDCUirDeMFLzhFbNsOJMkb32JGBnND97KVwnHMc8lU1HTpZ7NYmykTxKgJJ
         O6u8Wjo+SB5gz5Q84GXncVPxg6qlTiO0At/Qgj2Tsl5jcJzFKG1aF4Ejs/ze3D2dhyXq
         7A6l3dullQjevCSi5Xk8vmsjFd0HYfdrjbQkxUU8XGSSePO3DXac/Q5vKgQUPBg/OXFK
         fpPA==
X-Forwarded-Encrypted: i=1; AL+hErFQj1ALy/oTYNGtouGRS+60F0+/lLGnkLMA3uRCa9GnXr3UNRizckXnBsL1pllyegeteiM/2owT5q/BmJlL6A==@lists.infradead.org
X-Gm-Message-State: AB4q+uHOYWGScrNQbdbcw4LkCtn5VZf66Rq7+5JhJYBbZfhKy/g2EEJP
	kxgjnPD7dwySdkPpG8BhAC7Y9a9SEb2E0ez6uRJWA3VsWLSLwnPPA5xm
X-Gm-Gg: AZFdTZfCDt9AtOlDROzAZLzV8dVWR655eR24Vzvg4oJeO7OA9Tqu99ITfJdp2V2+MBk
	OkGTq5XYe1yCMqxG3e7WXh7pGiswDHLqFZt/t4kXZ1LL95swhG040dKM//Ao55klqJEKElq0qI2
	vkKdzUM2/G4+zKM4/AGh6IXBj2mDdcAzSym2UYkx23VXAo4LYt00SLjDntbVPqt/VJLvVecedTg
	dgmigf4nf1whF4SWzACur6a5ScYeabPyKEvM62kMUnGxfQzgfKbiNuysazkFDrrZD8YpkKwcC6T
	2jdFfEySRuPrxwT4ZBg05PBYXDxbbB5Ax8KdDRtDq41Ej+GgjGauFXgzrh5JJvpRHoJWSwbczH0
	UhOQiusndb5UmlDbq86ijKf2+at+wL95WkNDCuJb+yPorHm4EAL62caXNGDaCLobq4f2/dIviJC
	HqCQ8QwAVfTeqolq4hNWNVi9w3XcX5teQ7AnMU3K/lZlNrM4+2DqXGzJ/94s0QInznW2Gzt1PAl
	SVz9PsYe888JuoaKEfpXp8w4eN6rgWrBXkjbuOWn14hSCwiOE0hl778EGchzy/ritN2bbVExbM9
	iE+1ioICkAhDHrjuzSdMk20rAkITfaJy/AYO
X-Received: by 2002:a05:7300:3c20:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-389e34c134amr1070401eec.3.1796953889639;
        Thu, 10 Dec 2026 17:51:29 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:29 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 1/2] wifi: mt76: widen TX MPDU and A-MSDU MIB counters to 64-bit and fix PER
Date: Thu, 10 Dec 2026 17:51:19 -0800
Message-ID: <20261211015120.2961638-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015120.2961638-1-yyh94306@gmail.com>
References: <20261211015120.2961638-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175130_750836_6443399A 
X-CRM114-Status: GOOD (  13.50  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tx_mpdu_attempts_cnt, tx_mpdu_success_cnt, tx_amsdu[], and tx_amsdu_cnt
in struct mt76_mib_stats are 32-bit, so multiplying by 100 for percentage
reporting overflows at ~42.95 million MPDUs/TXDs, well before the
accumulators themselves wrap. In mt7996 debugfs tx_stats, Tx PER also
reports 100% when attempts == 0 and truncates success * 100 / attempts
before subtracting from 100, rounding every fractional loss upward.

Widen those four cumulative fields to u64, switch mt7915_mac_update_stats()
to the existing unsigned u32 val for MT_PLE_AMSDU_PACK_MSDU_CNT so bit-31
samples cannot sign-extend into u64, update percentage calculations to
div64_u64() across mt7915, mt792x, and mt7996 debugfs, compute mt7996 Tx
PER from failed MPDUs with DIV64_U64_ROUND_CLOSEST() (clamping success to
attempts), and print "N/A" when attempts == 0.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt76.h           |  8 ++++----
 mt7915/debugfs.c |  8 +++++---
 mt7915/mac.c     |  6 +++---
 mt792x_debugfs.c |  8 +++++---
 mt7996/debugfs.c | 24 ++++++++++++++++--------
 5 files changed, 33 insertions(+), 21 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 8f804a40..dbea4db1 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1122,8 +1122,8 @@ struct mt76_mib_stats {
 
 	u32 tx_ampdu_cnt;
 	u32 tx_stop_q_empty_cnt;
-	u32 tx_mpdu_attempts_cnt;
-	u32 tx_mpdu_success_cnt;
+	u64 tx_mpdu_attempts_cnt;
+	u64 tx_mpdu_success_cnt;
 	u32 tx_pkt_ebf_cnt;
 	u32 tx_pkt_ibf_cnt;
 
@@ -1152,8 +1152,8 @@ struct mt76_mib_stats {
 	u32 rx_vec_queue_overflow_drop_cnt;
 	u32 rx_ba_cnt;
 
-	u32 tx_amsdu[8];
-	u32 tx_amsdu_cnt;
+	u64 tx_amsdu[8];
+	u64 tx_amsdu_cnt;
 
 	/* mcu_muru_stats */
 	u32 dl_cck_cnt;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
index 14a800ba..d9c94116 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/debugfs.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: BSD-3-Clause-Clear
 /* Copyright (C) 2020 MediaTek Inc. */
 
+#include <linux/math64.h>
 #include <linux/relay.h>
 #include "mt7915.h"
 #include "eeprom.h"
@@ -761,11 +762,12 @@ mt7915_tx_stats_show(struct seq_file *file, void *data)
 	/* Tx amsdu info */
 	seq_puts(file, "Tx MSDU statistics:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
index 61c9c8ef..d2e6b199 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mac.c
@@ -1932,9 +1932,9 @@ void mt7915_mac_update_stats(struct mt7915_phy *phy)
 	mib->tx_bf_rx_fb_nr_cnt += FIELD_GET(MT_ETBF_PAR_RPT0_FB_NR, cnt);
 
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		cnt = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
-		mib->tx_amsdu[i] += cnt;
-		mib->tx_amsdu_cnt += cnt;
+		val = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
+		mib->tx_amsdu[i] += val;
+		mib->tx_amsdu_cnt += val;
 	}
 
 	if (is_mt7915(&dev->mt76)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c b/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
index 8eb62fc1..8035c217 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_debugfs.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: BSD-3-Clause-Clear
 /* Copyright (C) 2023 MediaTek Inc. */
 
+#include <linux/math64.h>
 #include "mt792x.h"
 
 static void
@@ -49,11 +50,12 @@ int mt792x_tx_stats_show(struct seq_file *file, void *data)
 
 	seq_puts(file, "Tx MSDU stat:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba9..246009dd 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -3,6 +3,7 @@
  * Copyright (C) 2022 MediaTek Inc.
  */
 
+#include <linux/math64.h>
 #include <linux/relay.h>
 #include "mt7996.h"
 #include "eeprom.h"
@@ -503,7 +504,7 @@ static void
 mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 {
 	struct mt76_mib_stats *mib = &phy->mib;
-	u32 attempts, success, per;
+	u64 attempts, success;
 	int i;
 
 	mt7996_mac_update_stats(phy);
@@ -511,21 +512,28 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 
 	attempts = mib->tx_mpdu_attempts_cnt;
 	success = mib->tx_mpdu_success_cnt;
-	per = attempts ? 100 - success * 100 / attempts : 100;
-	seq_printf(file, "Tx attempts: %8u (MPDUs)\n", attempts);
-	seq_printf(file, "Tx success: %8u (MPDUs)\n", success);
-	seq_printf(file, "Tx PER: %u%%\n", per);
+	seq_printf(file, "Tx attempts: %8llu (MPDUs)\n", attempts);
+	seq_printf(file, "Tx success: %8llu (MPDUs)\n", success);
+	if (attempts) {
+		u64 failed = attempts - min(success, attempts);
+		u64 per = DIV64_U64_ROUND_CLOSEST(failed * 100, attempts);
+
+		seq_printf(file, "Tx PER: %llu%%\n", per);
+	} else {
+		seq_puts(file, "Tx PER: N/A\n");
+	}
 
 	mt7996_txbf_stat_read_phy(phy, file);
 
 	/* Tx amsdu info */
 	seq_puts(file, "Tx MSDU statistics:\n");
 	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8d ",
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
 			   i + 1, mib->tx_amsdu[i]);
 		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3d%%)\n",
-				   mib->tx_amsdu[i] * 100 / mib->tx_amsdu_cnt);
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(mib->tx_amsdu[i] * 100,
+					     mib->tx_amsdu_cnt));
 		else
 			seq_puts(file, "\n");
 	}
-- 
2.43.0


