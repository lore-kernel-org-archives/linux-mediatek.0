Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7FB606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TypH+hHO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xkrRXARe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=; b=TypH+hHOxPScZjDWosOJAPZ9vI
	doW13QMHIwsQ3Q5NhkN2wQ8BNIJVVygEg8zxadrVqctp3WaPcrDX18QiinR2iuakzTshQf3SqaemW
	McgxNACBByMr/9AweXFzTB3aNWzYwCREqzc9gXsZpjIhHYM2ABUyYTxy3D7wPlAICHAYDrgrC2PPL
	K6sdhVCSgm+lLFJHppX7ax1iB8/lZzP/ncZZlAOwsK/ZpV7so0BC9Z1QWs5xHHemF7TxFRywLx8NM
	Ly/o4HcbcOa8IWD22fkfyF6y59tInCM/ApZttJSLPekLtvl/rm9gJ/6KF2+hvxz9cTe7ONAYbs/vA
	6vOJiWKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvU2-0000000FvPV-2kOt;
	Fri, 25 Dec 2026 02:56:42 +0000
Received: from mail-dl1-x1232.google.com ([2607:f8b0:4864:20::1232])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgvU0-0000000FvP7-2a0B
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:56:41 +0000
Received: by mail-dl1-x1232.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso1023352c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167399; x=1798772199; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=;
        b=xkrRXAReWjylAWyZGZm4pzJYiqaVRRPQd6LnCYlSvmQm97Uor6633USiplpDBJ6mkc
         BjIn6BqgYSNLu+0fy1j2XXjDRx7h7av5W4B7rU3THHEWlq52JmqhLLqTYAeYLN9zbHjO
         oP/H+kFjree0A3x5Ey826qXs9X6jnJaonx593zMbMUuue/ATccyKXkFCccWEmSqqNCry
         v2c4I81FVE8VRdaTIptI397+soFGCz04Tg94Z2dpmkXr+O2LnCqyeEZ1gkYxyyO63cBF
         2Q4pDljEscfg1GWT7cihG+WaJ9Mi6eFb9PgzOhmTu6b8U2mRtlRnU/D4uo01sT8VD18N
         491A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167399; x=1798772199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3bo7sA2VN08dMTC6iVjyAU/6n2nBtbJBlTkjaLlbIiU=;
        b=hvocnAnKEC/mclBuNXbg5xjlrk6MDvHMlLX+m0sO1s/Ey+V3bQ4MyUWfmhcA8oxr9V
         oB3ghfbrIFMiirjgN78pgf1b/lAYERgqHNxRK3R335bUgt9a77TmKBP5sKe9qiwBET4D
         tXuiBTVMJZ/FhsXY8NWDOjd3O28r6ABtJNkOf2q3JMtu4+UjJghVM0MexIkFcGHvoNJl
         rcuIddAslwsuETM8YZG9QCMHeau1eDAC+DK7dQnKvtVQ8jmC6SyDHokJo3GdvasfhKO7
         hyFaju3jyb1U9WuqgaWyoo61fOxcSFMtbn3QnOTE8lxqAFnS5bI1XfsDgEAbAAsb7Av+
         MXUA==
X-Forwarded-Encrypted: i=1; AL+hErGgI+X2c06kCgJ3TFmllJyI6YXWEkgaeFrILcgVKOlBdR78MB8+NqiGt5dIhPrymIzGYch7/pG79t1Pu2e7wA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEH4UAk21l6W+UcZbM5wMlGBfK75u0hWbsYCE0tzspIIJwDkPW6
	31b+KemrzoNwfJMEe7rLj4K7Ldg0yB3fQCKqkAreggqrCWsHUHipRTev
X-Gm-Gg: AZFdTZe2QBvz/GpKGLkiHJxL8Hk7dxzTY7aDCgAUD2DKwb8gLgWylm3F14uoed9n5h3
	e99TlTPaU4ZEmkHunsWK/5dN62uTwXTzVTMQPUrUQ4+p+P3oNJpcEq/uycAu/9fkt9vxKa44OKU
	nte/dF7XcKORGwfhvVbPyUKrQ/FFL1KG1SrCu/XMc81eAvc4nVKfJkPHatUQ9EFrA9ZCbuh6Oze
	R6fvicarxNIHmwFs+Ip+c6iE0qLlh4ApD5sfEG4BfB6a+AyRJ1CTdg8GvvxRilktWgXTJ5wCfIE
	a+j7TCnEwnOmwy99abWrJcjTHj+nm+dnAlLM7gh4yeu/rN6Q9cPysoKmI8/5Gc31xsgtO1YLsMt
	9fTRn+ZGAClEDlY8PUwC3hTBQR+/hNhEN7eZ3PAZj4dqyLGjeLXkGLdLLpax3EsAD2nLEGe9xFC
	V+ynVYUIzT0cnv+t0MakGVEv9jBJGYPtCV2oirWvS6OcW//eiMGegUAqdoEonUz22/mwVm+K2J/
	hArNlE3i2JqIEPk05DWub3E25sWhhnjL3GC7rLpmc8D4frNEz3iOvXDFrHJ5pKIMi1Y6lWAGf8q
	4sf0o/OWjrpzIvMFrQv3WI/4A1EEkMMHgL+fxV6fE5LSpIbcAVJcbYM=
X-Received: by 2002:a05:7023:a4d:20b0:1c4:2ae0:8f05 with SMTP id a92af1059eb24-1c9b6d54afamr8807636c88.14.1798167399141;
        Thu, 24 Dec 2026 18:56:39 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm54494671c88.1.2026.12.24.18.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:56:38 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH mt76] wifi: mt76: mt7996: validate RXD and MCU event header linearity and bounds
Date: Thu, 24 Dec 2026 18:56:33 -0800
Message-ID: <20261225025633.102587-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_185640_664054_C58CC6C2 
X-CRM114-Status: GOOD (  12.41  )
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

mt7996_rx_check() and mt7996_queue_rx_skb() dereference rxd[0] without
checking that at least 4 linear bytes are present. Immediately
downstream, mt7996_mac_fill_rx() reads rxd[0..4] and optional RXD
groups (Group 4, 1, 2, 3, and 5) before checking packet bounds or
ensuring those words are linear, and PKT_TYPE_RX_FW_MONITOR passes
skb->data with total skb->len to a linear memcpy() in
mt7996_debugfs_rx_fw_monitor(). Similarly, mt7996_mcu_rx_event() checks
only total skb->len against offsetofend(struct mt7996_mcu_rxd, ext_eid)
before casting skb->data, leaving fragmented MCU events unsafe for
downstream full-RXD pulls and record-array parsing while still needing
to accept 41-byte PATCH_SEM_CONTROL responses.

Check len < (int)sizeof(*rxd) in mt7996_rx_check(), pull 4 bytes before
dispatching in mt7996_queue_rx_skb(), pull the fixed 32-byte base RXD
and all enabled optional RXD groups up front in mt7996_mac_fill_rx(),
linearize PKT_TYPE_RX_FW_MONITOR skbs when relay logging is enabled,
and preserve the 41-byte minimum while linearizing MCU event skbs
before deriving rxd in mt7996_mcu_rx_event().

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt7996/mac.c   | 75 ++++++++++++-------
 .../net/wireless/mediatek/mt76/mt7996/mcu.c   |  7 +-
 2 files changed, 54 insertions(+), 28 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index bfe89ac..4a2ed01 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -430,18 +430,12 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	struct mt76_phy *mphy = &dev->mt76.phy;
 	struct mt7996_phy *phy = &dev->phy;
 	struct ieee80211_supported_band *sband;
-	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *rxv = NULL;
-	u32 rxd0 = le32_to_cpu(rxd[0]);
-	u32 rxd1 = le32_to_cpu(rxd[1]);
-	u32 rxd2 = le32_to_cpu(rxd[2]);
-	u32 rxd3 = le32_to_cpu(rxd[3]);
-	u32 rxd4 = le32_to_cpu(rxd[4]);
+	__le32 *rxd, *rxv = NULL;
+	u32 rxd0, rxd1, rxd2, rxd3, rxd4, rxd_len;
 	u32 csum_mask = MT_RXD3_NORMAL_IP_SUM | MT_RXD3_NORMAL_UDP_TCP_SUM;
 	u32 csum_status = *(u32 *)skb->cb;
 	u32 mesh_mask = MT_RXD0_MESH | MT_RXD0_MHCP;
-	bool is_mesh = (rxd0 & mesh_mask) == mesh_mask;
-	bool unicast, insert_ccmp_hdr = false;
+	bool is_mesh, unicast, insert_ccmp_hdr = false;
 	u8 remove_pad, amsdu_info, band_idx;
 	u8 mode = 0, qos_ctl = 0;
 	bool hdr_trans;
@@ -452,6 +446,17 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	u8 hw_aggr = false;
 	struct mt7996_sta *msta = NULL;
 
+	if (!pskb_may_pull(skb, 8 * sizeof(__le32)))
+		return -EINVAL;
+
+	rxd = (__le32 *)skb->data;
+	rxd0 = le32_to_cpu(rxd[0]);
+	rxd1 = le32_to_cpu(rxd[1]);
+	rxd2 = le32_to_cpu(rxd[2]);
+	rxd3 = le32_to_cpu(rxd[3]);
+	rxd4 = le32_to_cpu(rxd[4]);
+	is_mesh = (rxd0 & mesh_mask) == mesh_mask;
+
 	hw_aggr = status->aggr;
 	memset(status, 0, sizeof(*status));
 
@@ -532,7 +537,23 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 	if (rxd2 & MT_RXD2_NORMAL_MAX_LEN_ERROR)
 		return -EINVAL;
 
-	rxd += 8;
+	rxd_len = 8 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_4)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_1)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_2)
+		rxd_len += 4 * sizeof(__le32);
+	if (rxd1 & MT_RXD1_NORMAL_GROUP_3) {
+		rxd_len += 4 * sizeof(__le32);
+		if (rxd1 & MT_RXD1_NORMAL_GROUP_5)
+			rxd_len += 24 * sizeof(__le32);
+	}
+
+	if (rxd_len >= skb->len || !pskb_may_pull(skb, rxd_len))
+		return -EINVAL;
+
+	rxd = (__le32 *)skb->data + 8;
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_4) {
 		u32 v0 = le32_to_cpu(rxd[0]);
 		u32 v2 = le32_to_cpu(rxd[2]);
@@ -542,8 +563,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		seq_ctrl = FIELD_GET(MT_RXD10_SEQ_CTRL, v2);
 
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_1) {
@@ -573,8 +592,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 			}
 		}
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	if (rxd1 & MT_RXD1_NORMAL_GROUP_2) {
@@ -595,8 +612,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		}
 
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 	}
 
 	/* RXD Group 3 - P-RXV */
@@ -606,8 +621,6 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 
 		rxv = rxd;
 		rxd += 4;
-		if ((u8 *)rxd - skb->data >= skb->len)
-			return -EINVAL;
 
 		v3 = le32_to_cpu(rxv[3]);
 
@@ -618,11 +631,8 @@ mt7996_mac_fill_rx(struct mt7996_dev *dev, enum mt76_rxq_id q,
 		status->chain_signal[3] = to_rssi(MT_PRXV_RCPI3, v3);
 
 		/* RXD Group 5 - C-RXV */
-		if (rxd1 & MT_RXD1_NORMAL_GROUP_5) {
+		if (rxd1 & MT_RXD1_NORMAL_GROUP_5)
 			rxd += 24;
-			if ((u8 *)rxd - skb->data >= skb->len)
-				return -EINVAL;
-		}
 
 		ret = mt7996_mac_fill_rx_rate(dev, status, sband, rxv, &mode);
 		if (ret < 0)
@@ -1683,9 +1693,14 @@ bool mt7996_rx_check(struct mt76_dev *mdev, void *data, int len)
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
 	__le32 *rxd = (__le32 *)data;
-	__le32 *end = (__le32 *)&rxd[len / 4];
+	__le32 *end;
 	enum rx_pkt_type type;
 
+	if (len < (int)sizeof(*rxd))
+		return false;
+
+	end = (__le32 *)&rxd[len / 4];
+
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
 	if (type != PKT_TYPE_NORMAL) {
 		u32 sw_type = le32_get_bits(rxd[0], MT_RXD0_SW_PKT_TYPE_MASK);
@@ -1715,10 +1730,17 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 			 struct sk_buff *skb, u32 *info)
 {
 	struct mt7996_dev *dev = container_of(mdev, struct mt7996_dev, mt76);
-	__le32 *rxd = (__le32 *)skb->data;
-	__le32 *end = (__le32 *)&skb->data[skb_headlen(skb)];
+	__le32 *rxd;
+	__le32 *end;
 	enum rx_pkt_type type;
 
+	if (!pskb_may_pull(skb, sizeof(*rxd))) {
+		dev_kfree_skb(skb);
+		return;
+	}
+
+	rxd = (__le32 *)skb->data;
+	end = (__le32 *)&skb->data[skb_headlen(skb)];
 	type = le32_get_bits(rxd[0], MT_RXD0_PKT_TYPE);
 	if (type != PKT_TYPE_NORMAL) {
 		u32 sw_type = le32_get_bits(rxd[0], MT_RXD0_SW_PKT_TYPE_MASK);
@@ -1748,7 +1770,8 @@ void mt7996_queue_rx_skb(struct mt76_dev *mdev, enum mt76_rxq_id q,
 		dev_kfree_skb(skb);
 		break;
 	case PKT_TYPE_RX_FW_MONITOR:
-		mt7996_debugfs_rx_fw_monitor(dev, skb->data, skb->len);
+		if (dev->relay_fwlog && !skb_linearize(skb))
+			mt7996_debugfs_rx_fw_monitor(dev, skb->data, skb->len);
 		dev_kfree_skb(skb);
 		break;
 	case PKT_TYPE_NORMAL:
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
index 79772fc..46defef 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mcu.c
@@ -1071,13 +1071,16 @@ mt7996_mcu_uni_rx_unsolicited_event(struct mt7996_dev *dev, struct sk_buff *skb)
 
 void mt7996_mcu_rx_event(struct mt7996_dev *dev, struct sk_buff *skb)
 {
-	struct mt7996_mcu_rxd *rxd = (struct mt7996_mcu_rxd *)skb->data;
+	struct mt7996_mcu_rxd *rxd;
 
-	if (skb->len < offsetofend(struct mt7996_mcu_rxd, ext_eid)) {
+	if (skb->len < offsetofend(struct mt7996_mcu_rxd, ext_eid) ||
+	    skb_linearize(skb)) {
 		dev_kfree_skb(skb);
 		return;
 	}
 
+	rxd = (struct mt7996_mcu_rxd *)skb->data;
+
 	if (rxd->option & MCU_UNI_CMD_UNSOLICITED_EVENT) {
 		mt7996_mcu_uni_rx_unsolicited_event(dev, skb);
 		return;
-- 
2.43.0


