Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 058E1606A6B0
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T4AFqJMQ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWEcmnMR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=; b=T4AFqJMQvXY80KJyQVCVK7EoE5
	m1VNXAi2Ni1QY7cOZrCVtwrzb3SZ1xuVBwR75T8EegDNTqJFOOT0dZ/KQQcryaeYZCvA9pNSF3XOq
	uJY2qIvinzhqdMIS3FxEka2i41Pd1PfpJ5EqqPQsuelvpemLLFR0uaxXKdonE1IvnFraxeTjcwaE1
	Yzw5F4rg0dz2rIogtE9NVq/iLU3NNNs6u0w92v8mTw7mDjPqHb2S2vYQZIGiBBlh4PH2zWvz7baQX
	JnWH9CFwW5mUzl+IIVjWWNk51nWz4bN8f/oMFiloEuUaDROpmLWMkTPylxIfKb9kg60AOndWEor10
	vaFytNCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpn9-0000000H3Te-32Wu;
	Fri, 11 Dec 2026 01:51:23 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpn7-0000000H3SO-0ivq
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:22 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386bd881d39so740651eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953880; x=1797558680; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=;
        b=cWEcmnMRrueFwrXNuOzzsPRvV25Eo050Nt05hKZZ9QuEXvzkPsLKsr0+SdtOZw7yeR
         PTD9lmcun8xAB5VYeqLKDUdCnF3Zwja31Ci7H+OO9LENvQPSZPRzoJ606y3JeqkYkRXU
         l27QhgDkxPlIsFZjslPoOryXRqoC7SmcQjQgaWNGgX70uejYAsMvFAp1vpKrebg0crF4
         96xPNs3cy60bTz3cZopJWNMVF7W5CKVcKCMBAttC0MEGGulnFgmTbmU1D/gYqa9OPEcC
         +NH9WxXwvtjbSPCZI1a2WSxdRg/P1EmKzM5vEpeg0ahDGXyZ41vRyvpw5Vs5/qfKv4am
         NdSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953880; x=1797558680;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W0ekig8OBUkY/u9nnsdv0NsJptFkRTQogcMqTBh9PCs=;
        b=Xnj2ibgKkNOE1Zah0wqvuor48IWHxPvhAsb8f+RBkac+ciqAWNHrG4gUgTRMXPBoK5
         odWVE8TW04oFeaWf5YHQ0wrYRW4mydQ5iAo9t2cHXh/BooSfC3LTgXDSDG7Q/hXg6deS
         IYRbxDxqIjPAmbvDxLWIg/KSKF0bJMIQpaQMdJKZ2vY60YP+kMMTYOXuFO5lalu35HfJ
         AR/JAVDIx+V5Br9he82rNWqzjZT7Giab2GzYdsYS9KaiQ+XepFO0LkftJUsdY8OBBsdA
         /n5G0713vzV0fDQ1bWqB+1HIbBpMsXIt4gxrPjJc1uDmWT/Ev5xIW3DnsadWvqLFuM2t
         Yfzg==
X-Forwarded-Encrypted: i=1; AL+hErEuLU88TB4dc0/qBHjqBdz+kBJ71T5RZTe9m0Kx5FwVWT8KGUKESMVn/y5wZXpqBKeOOE/BOkwfO4gXAjrxXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uE/2FbRWUQgXp+qXkcDacCtibY0jUt1sNrg7JuHMaMbQNYAmU0M
	4tAKhThA/mhcdlmwF1tUgaXFsJr7RvPRT3HTDvOkItudHY2gXEn5HXAztaQJdA==
X-Gm-Gg: AZFdTZet78wOdACWZQcmvs8CqwO8ebFHSIHaIAmzHc3CfYBWXUL/2T1q9u8r2IS0KT6
	z+HDxAckWlzFBIpWY0Wq+JbStnks/eY01/rrV11CaM0Jjd2DWCv935uUK/8wXNyfSqALpM29b6z
	v0V7Fb7Stf13su9/2O4mlV5nqvDqoQSXFDxvmiaV9DHeMMTsAxqPZHG++7yBcXocZ9YD8XnGCYE
	JOM0uMCB32p872Bk5eZkinq0R0mUYG3D0fplDFrG4MOsM0kc91sIMOY/cJZdirQQ1mfWUKlKZiT
	o7SsWprV6grD+YTU8V0v5Bs3UW9YdZ8qW+Rf8MZgDTAYsxbJ3YaYh1zMiNRkXRBXORE8fd+Qaba
	EFAnLsAObtdQdDqyP8Lp9EkXSzcDh5AbaYQgBJ/BVST5P7Ulf8sClpO5SFlUQBm1J5O71FY11GM
	oFtKYMGKzH/MjZX+wtZurtBJBTZO3a+cocNh0LFN9zY9NG9t+Ko82/weWqYdlo/pOyIOPslrWw6
	PeFmPX7XkQU85rcx5wVWDj7YBwwMGBkvYXwq3ARIXiZQhYowlNaO1WWEtRbCI1o4vnfToNE/RnX
	CUzbdx1hQaN4Xng3HfFlAlVgjgk1rJn0XnY9mRqFCnYXLx4RLJ7iMmuQjw==
X-Received: by 2002:a05:7300:4306:b0:387:7d6:a91e with SMTP id 5a478bee46e88-389e35a7231mr1082422eec.6.1796953880410;
        Thu, 10 Dec 2026 17:51:20 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm516237eec.5.2026.12.10.17.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:20 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next] wifi: mt76: mt7996: fix TX A-MPDU histogram base and debugfs buckets
Date: Thu, 10 Dec 2026 17:51:15 -0800
Message-ID: <20261211015115.2961456-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175121_217038_71D01781 
X-CRM114-Status: GOOD (  12.99  )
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

MT_TX_AGG_CNT() starts at MIB_TRDR1 instead of MIB_TRDR0 across the
per-chip MIB register maps (MT7996 0xa24 vs 0xa28, MT7992 0xb20 vs 0xb24,
MT7990 0xc10 vs 0xc14), shifting all 16 hardware A-MPDU length buckets by
one word and reading past the end of the 16-register TRDR block on i=15.
In addition, debugfs tx_stats only prints 15 of the 16 hardware buckets,
omitting the top open-ended bucket (above bound[14]).

Base MT_TX_AGG_CNT() on MIB_TRDR0 (0xa24/0xb20/0xc10), define
MT7996_TX_AGG_CNT_NUM (16) for hardware counter reads/resets and debugfs
output, print the 16th debugfs bucket as an open-ended "N+" range, and
format the unsigned u32 histogram counts with %u.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c | 7 ++++---
 drivers/net/wireless/mediatek/mt76/mt7996/mac.c     | 4 ++--
 drivers/net/wireless/mediatek/mt76/mt7996/mmio.c    | 6 +++---
 drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h  | 1 +
 drivers/net/wireless/mediatek/mt76/mt7996/regs.h    | 4 ++--
 5 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index a39ceba..92ad02c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -425,7 +425,7 @@ static void
 mt7996_ampdu_stat_read_phy(struct mt7996_phy *phy, struct seq_file *file)
 {
 	struct mt7996_dev *dev = phy->dev;
-	int bound[15], range[8], i;
+	int bound[MT7996_TX_AGG_CNT_NUM - 1], range[MT7996_TX_AGG_CNT_NUM / 2], i;
 	u8 band_idx = phy->mt76->band_idx;
 
 	/* Tx ampdu stat */
@@ -442,10 +442,11 @@ mt7996_ampdu_stat_read_phy(struct mt7996_phy *phy, struct seq_file *file)
 	for (i = 0; i < ARRAY_SIZE(bound) - 1; i++)
 		seq_printf(file, "%3d -%3d | ",
 			   bound[i] + 1, bound[i + 1]);
+	seq_printf(file, "%7d+ | ", bound[ARRAY_SIZE(bound) - 1] + 1);
 
 	seq_puts(file, "\nCount:  ");
-	for (i = 0; i < ARRAY_SIZE(bound); i++)
-		seq_printf(file, "%8d | ", phy->mt76->aggr_stats[i]);
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++)
+		seq_printf(file, "%8u | ", phy->mt76->aggr_stats[i]);
 	seq_puts(file, "\n");
 
 	seq_printf(file, "BA miss count: %d\n", phy->mib.ba_miss_cnt);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e0..25f253e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -2155,7 +2155,7 @@ void mt7996_mac_reset_counters(struct mt7996_phy *phy)
 	u8 band_idx = phy->mt76->band_idx;
 	int i;
 
-	for (i = 0; i < 16; i++)
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++)
 		mt76_rr(dev, MT_TX_AGG_CNT(band_idx, i));
 
 	phy->mt76->survey_time = ktime_get_boottime();
@@ -3082,7 +3082,7 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	cnt = mt76_rr(dev, MT_MIB_BFTFCR(band_idx));
 	mib->ack_fail_cnt += cnt;
 
-	for (i = 0; i < 16; i++) {
+	for (i = 0; i < MT7996_TX_AGG_CNT_NUM; i++) {
 		cnt = mt76_rr(dev, MT_TX_AGG_CNT(band_idx, i));
 		phy->mt76->aggr_stats[i] += cnt;
 	}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
index a2e1b3f..f634c8e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mmio.c
@@ -55,7 +55,7 @@ static const u32 mt7996_offs[] = {
 	[MIB_BSCR6]		= 0x9e4,
 	[MIB_BSCR7]		= 0x9e8,
 	[MIB_BSCR17]		= 0xa10,
-	[MIB_TRDR1]		= 0xa28,
+	[MIB_TRDR0]		= 0xa24,
 	[MIB_TSCR0]		= 0x6b0,
 	[MIB_TSCR1]		= 0x6b4,
 	[MIB_TSCR2]		= 0x6b8,
@@ -100,7 +100,7 @@ static const u32 mt7992_offs[] = {
 	[MIB_BSCR6]		= 0xae0,
 	[MIB_BSCR7]		= 0xae4,
 	[MIB_BSCR17]		= 0xb0c,
-	[MIB_TRDR1]		= 0xb24,
+	[MIB_TRDR0]		= 0xb20,
 	[MIB_TSCR0]		= 0x6b0,
 	[MIB_TSCR1]		= 0x6b4,
 	[MIB_TSCR2]		= 0x6b8,
@@ -145,7 +145,7 @@ static const u32 mt7990_offs[] = {
 	[MIB_BSCR6]		= 0xbd0,
 	[MIB_BSCR7]		= 0xbd4,
 	[MIB_BSCR17]		= 0xbfc,
-	[MIB_TRDR1]		= 0xc14,
+	[MIB_TRDR0]		= 0xc10,
 	[MIB_TSCR0]		= 0x750,
 	[MIB_TSCR1]		= 0x754,
 	[MIB_TSCR2]		= 0x758,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143f..a4d834f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -115,6 +115,7 @@
 #define MT7996_MAX_STA_TWT_AGRT		8
 #define MT7996_MIN_TWT_DUR		64
 #define MT7996_MAX_QUEUE		(__MT_RXQ_MAX +	__MT_MCUQ_MAX + 3)
+#define MT7996_TX_AGG_CNT_NUM		16
 
 /* NOTE: used to map mt76_rates. idx may change if firmware expands table */
 #define MT7996_BASIC_RATES_TBL		31
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
index b89ac39..32d5795 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
@@ -63,7 +63,7 @@ enum offs_rev {
 	MIB_BSCR6,
 	MIB_BSCR7,
 	MIB_BSCR17,
-	MIB_TRDR1,
+	MIB_TRDR0,
 	MIB_TSCR0,
 	MIB_TSCR1,
 	MIB_TSCR2,
@@ -343,7 +343,7 @@ enum offs_rev {
 
 #define MT_MIB_BFTFCR(_band)			MT_WF_MIB(_band, 0x5d0)
 
-#define MT_TX_AGG_CNT(_band, n)			MT_WF_MIB(_band, __OFFS(MIB_TRDR1) + ((n) << 2))
+#define MT_TX_AGG_CNT(_band, n)			MT_WF_MIB(_band, __OFFS(MIB_TRDR0) + ((n) << 2))
 #define MT_MIB_ARNG(_band, n)			MT_WF_MIB(_band, 0x0b0 + ((n) << 2))
 #define MT_MIB_ARNCR_RANGE(val, n)		(((val) >> ((n) << 4)) & GENMASK(9, 0))
 
-- 
2.43.0


