Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A37606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 14:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SZMmXjc8;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=noAU3PL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pgtrZM0Y8ZNy21lJsABpvBrO6+pHrRXRkXsbAO4Jqw8=; b=SZMmXjc8J+8iJFPI8mjbPBUvoA
	M6Th3PUQeTwRv/B4ghS/CH0ccNu/Tef+6HgVhpz6tB5o4072j7Y/8DIJ/iSTOsuutV+KVJDuAEcTP
	mLweTayHGPmXniTLiAV4OxrJ46pselwSq0DSWBRgenbCzs6RJsmucePf2kg1KhXXVTX+U9ATRYyW0
	/4MTsS6qnIGmu2NY325dP2X42bnbAUZUkL5O5zT4x7smN/gNTWTPG4BzLeIpVb26DXshoT0SR9AMv
	rOm2Rn4d4H/noYZkeVUPT+reRZYOfDGO6c9stHF8V6qq6zOua4/5BU/u+DRI6RqGQcT2/Zjo+8cy8
	CaIrfmUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTzl-0000000AwB6-1ju3;
	Tue, 15 Dec 2026 14:59:13 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTyG-0000000AukT-2d45;
	Tue, 15 Dec 2026 14:57:46 +0000
X-UUID: d787cf7af89711f1a170bf5142e12a73-20261215
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=pgtrZM0Y8ZNy21lJsABpvBrO6+pHrRXRkXsbAO4Jqw8=;
	b=noAU3PL+gVHyCalCsQLuNh9B0tGj78liUfOjqcdjYZA9Av50s9CVJTeS5Nnl4go6pWsvafRpuWK206RImgO3gTS6sJOcj19YjGq/f5wvZRCmVorboxGJn8GLoaN1FPIiXBFdBWGGvrJTuO2XFjU+DekgfyclvM4zg5MHNX0pZXw=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:f3bc62c6-940e-41a3-aab1-494dedb5b14c,IP:0,U
	RL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:-5
X-CID-META: VersionHash:d36851b,CLOUDID:cdef5bd4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d787cf7af89711f1a170bf5142e12a73-20261215
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw02.mediatek.com
	(envelope-from <emery.hsin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 299396354; Tue, 15 Dec 2026 07:57:26 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 22:57:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 15 Dec 2026 22:57:23 +0800
From: Emery Hsin <emery.hsin@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <Sean.Wang@mediatek.com>, <jb.tsai@mediatek.com>,
	<Quan.Zhou@mediatek.com>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <matthias.bgg@gmail.com>,
	<angelogioacchino.delregno@collabora.com>, <ryder.lee@mediatek.com>,
	<linux-arm-kernel@lists.infradead.org>, <shayne.chen@mediatek.com>, Emery
 Hsin <emery.hsin@mediatek.com>
Subject: [PATCH v2 22/22] wifi: mt76: mt7925: add hm_alg_ctrl debugfs to override the MLO link plan
Date: Tue, 15 Dec 2026 22:57:11 +0800
Message-ID: <20261215145712.635341-23-emery.hsin@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261215145712.635341-1-emery.hsin@mediatek.com>
References: <20261215145712.635341-1-emery.hsin@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_065740_717042_649B9390 
X-CRM114-Status: GOOD (  12.86  )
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a debugfs knob to override the firmware hybrid-MLO link plan for
validation. Writing "<manual>-<obss>-<bt>-<plan>-<obss%>-<bt%>" to
/sys/kernel/debug/ieee80211/phyN/mt76/hm_alg_ctrl sends the ALG_CTRL TLV
of the hybrid-MLO UNI command (0x7d) to the firmware.

Signed-off-by: Emery Hsin <emery.hsin@mediatek.com>
---
 .../wireless/mediatek/mt76/mt76_connac_mcu.h  |  1 +
 .../wireless/mediatek/mt76/mt7925/debugfs.c   | 39 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.c   | 18 +++++++++
 .../net/wireless/mediatek/mt76/mt7925/mcu.h   | 17 ++++++++
 4 files changed, 75 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
index 35ed60962066..2e2cf2b8822c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mcu.h
@@ -1367,6 +1367,7 @@ enum {
 	MCU_UNI_CMD_ASSERT_DUMP = 0x6f,
 	MCU_UNI_CMD_EXT_EEPROM_CTRL = 0x74,
 	MCU_UNI_CMD_FACT_CAL = 0x7c,
+	MCU_UNI_CMD_HYBRID_MLO = 0x7d,
 	MCU_UNI_CMD_RADIO_STATUS = 0x80,
 	MCU_UNI_CMD_MLD = 0x82,
 	MCU_UNI_CMD_PEER_MLD = 0x83,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
index e98d8f543c76..ad025fc26471 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/debugfs.c
@@ -340,6 +340,44 @@ mt7925_vefuse_read(struct seq_file *s, void *data)
 	return 0;
 }
 
+/* Override the hybrid-MLO link plan of the firmware, for validation:
+ * echo <manual>-<obss>-<bt>-<plan>-<obss%>-<bt%> > hm_alg_ctrl
+ * <manual> is 0 or 1, <obss%> and <bt%> are percentages.
+ */
+static ssize_t
+mt7925_hm_alg_ctrl_set(struct file *file, const char __user *user_buf,
+		       size_t count, loff_t *ppos)
+{
+	struct mt792x_dev *dev = file->private_data;
+	struct mt7925_hybrid_mlo_ctrl ctrl = {};
+	char buf[32];
+	int ret;
+
+	if (count >= sizeof(buf))
+		return -EINVAL;
+	if (copy_from_user(buf, user_buf, count))
+		return -EFAULT;
+	buf[count] = '\0';
+
+	if (sscanf(buf, "%hhu-%hhu-%hhu-%hhu-%hhu-%hhu",
+		   &ctrl.manual_mode_en, &ctrl.force_obss, &ctrl.force_bt,
+		   &ctrl.force_plan, &ctrl.obss_time_pct, &ctrl.bt_pct) != 6)
+		return -EINVAL;
+
+	mt792x_mutex_acquire(dev);
+	ret = mt7925_mcu_set_hybrid_mlo_ctrl(dev, &ctrl);
+	mt792x_mutex_release(dev);
+
+	return ret ? ret : count;
+}
+
+static const struct file_operations fops_hm_alg_ctrl = {
+	.write = mt7925_hm_alg_ctrl_set,
+	.open = simple_open,
+	.owner = THIS_MODULE,
+	.llseek = default_llseek,
+};
+
 int mt7925_init_debugfs(struct mt792x_dev *dev)
 {
 	struct dentry *dir;
@@ -373,6 +411,7 @@ int mt7925_init_debugfs(struct mt792x_dev *dev)
 	debugfs_create_devm_seqfile(dev->mt76.dev, "runtime_pm_stats", dir,
 				    mt792x_pm_stats);
 	debugfs_create_file("deep-sleep", 0600, dir, dev, &fops_ds);
+	debugfs_create_file("hm_alg_ctrl", 0200, dir, dev, &fops_hm_alg_ctrl);
 
 	/* PERF_IND is supported on MT7928 PCIe version */
 	if (mt76_is_mmio(&dev->mt76) && is_mt7928(&dev->mt76)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index b9312c7f6077..17f266b2b9d5 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -4895,3 +4895,21 @@ int mt7925_mcu_set_rssimonitor(struct mt792x_dev *dev, struct ieee80211_vif *vif
 	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(RSSI_MONITOR), &req,
 				 sizeof(req), false);
 }
+
+int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
+				   const struct mt7925_hybrid_mlo_ctrl *ctrl)
+{
+	struct {
+		u8 rsv[4];
+		__le16 tag;
+		__le16 len;
+		struct mt7925_hybrid_mlo_ctrl ctrl;
+	} __packed req = {
+		.tag = cpu_to_le16(UNI_CMD_HYBRID_MLO_ALG_CTRL),
+		.len = cpu_to_le16(sizeof(req) - offsetof(typeof(req), tag)),
+		.ctrl = *ctrl,
+	};
+
+	return mt76_mcu_send_msg(&dev->mt76, MCU_UNI_CMD(HYBRID_MLO), &req,
+				 sizeof(req), true);
+}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
index d6d3cc3b0099..ebfff298d9c4 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.h
@@ -815,4 +815,21 @@ int mt7925_mcu_update_arp_filter(struct mt76_dev *dev,
 int
 mt7925_mcu_uni_bss_bcnft(struct mt792x_dev *dev,
 			 struct ieee80211_bss_conf *link_conf, bool enable);
+/* Override of the firmware hybrid-MLO link plan, for validation */
+enum {
+	UNI_CMD_HYBRID_MLO_ALG_CTRL = 0,
+};
+
+struct mt7925_hybrid_mlo_ctrl {
+	u8 manual_mode_en;
+	u8 force_obss;
+	u8 force_bt;
+	u8 force_plan;
+	u8 obss_time_pct;
+	u8 bt_pct;
+	u8 rsv[6];
+} __packed;
+
+int mt7925_mcu_set_hybrid_mlo_ctrl(struct mt792x_dev *dev,
+				   const struct mt7925_hybrid_mlo_ctrl *ctrl);
 #endif
-- 
2.45.2


