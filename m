Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989A6606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 22:52:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3fgjRjTh;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=T3I1y4GZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9rJQWXM4ouy6ASQt0iXR8guak2T62Z1UXUqYW4amSzw=; b=3fgjRjThEVotp2Ac/KTEA18XEe
	A47T20D1LCC49ni1FLepVctFZVLZhmTfGZj285oJJ6bHZFp3FjW5KgcJ+xKBVVH6QxReFZU4lSVoI
	wbsfVtlqwqybHOhbaOtecwB4a7JdXtdZIn28mGNEZc0Tvv+b+3AoBgRlBlACwDYolEJIJtphkkYZg
	llopYTsyjqLpTPyPSVQbty4uQ7ZBdNNVYQomVR9YJs9N7keDq0A+F+5004JvenjGa64OqUUMjTCU5
	27loNZqlHpN1yQpfsIITx2NsdoV1lQVs2awEg5AHpt/wyTVYeTMtDotkgNmVpP3a1CytFFoyXq3rq
	yFtEAUEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0q-00000000bop-1Rl4;
	Thu, 31 Dec 2026 22:52:48 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0n-00000000bmC-1JnR
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 22:52:46 +0000
X-UUID: e1d7fe46056c11f2a4e13b4fd4c7c379-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=9rJQWXM4ouy6ASQt0iXR8guak2T62Z1UXUqYW4amSzw=;
	b=T3I1y4GZuaYZnJ5VSnSWl8nIJmdJ1jgJ+X0cJOuCOqyOpGJ4N+ECcwExp0eFud97Iks7stepiuF/zrDsprZdoGGu8uEDJ0mMakVd5UZmZvl6qXf682CRFUQVMoohM38IPjGr6Xbo0O45nzjbuDapoVdhQ1+SYtwjSx42Qb90tNI=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:d901fe04-4228-4c3a-90f5-e71076b98393,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:fef035de-c40d-4159-b241-ccb970fac637,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e1d7fe46056c11f2a4e13b4fd4c7c379-20261231
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1502847971; Thu, 31 Dec 2026 15:52:40 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 MTKMBS09N2.mediatek.inc (172.21.101.94) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:38 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:36 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 4/4] wifi: mt76: mt7996: override wrong A-die straps from the EEPROM
Date: Thu, 31 Dec 2026 14:52:16 -0800
Message-ID: <20261231225217.3932381-4-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261231225217.3932381-1-ryder.lee@mediatek.com>
References: <20261231225217.3932381-1-ryder.lee@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_145245_362952_7B6E232F 
X-CRM114-Status: GOOD (  18.92  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chad Monroe <chad@monroe.io>

A module reset latches the A-die straps again. If the firmware drives a
strap pin as a GPIO output at that time, an MT7996 with three A-dies can
latch the straps of the variant with two, and a reboot keeps that latch.
The next probe then loads the wrong firmware variant and runs with fewer
antennas.

If the straps give two A-dies but the device tree EEPROM has more TX
paths than that variant, run as the variant with three A-dies. Also set
the force field of the trap register.

Suggested-by: Ryder Lee <ryder.lee@mediatek.com>
Signed-off-by: Chad Monroe <chad@monroe.io>
Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/eeprom.c   |  3 +-
 drivers/net/wireless/mediatek/mt76/mt76.h     |  1 +
 .../wireless/mediatek/mt76/mt7996/eeprom.c    | 42 +++++++++++++++++++
 .../net/wireless/mediatek/mt76/mt7996/init.c  | 29 +++++++++++--
 .../wireless/mediatek/mt76/mt7996/mt7996.h    |  1 +
 .../net/wireless/mediatek/mt76/mt7996/regs.h  |  5 +++
 6 files changed, 77 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/eeprom.c b/drivers/net/wireless/mediatek/mt76/eeprom.c
index 2d490e3412cc..9dabb6b1f11a 100644
--- a/drivers/net/wireless/mediatek/mt76/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/eeprom.c
@@ -151,7 +151,7 @@ int mt76_get_of_data_from_nvmem(struct mt76_dev *dev, void *eep,
 }
 EXPORT_SYMBOL_GPL(mt76_get_of_data_from_nvmem);
 
-static int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
+int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
 {
 	struct device_node *np = dev->dev->of_node;
 	int ret;
@@ -169,6 +169,7 @@ static int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len)
 
 	return mt76_get_of_data_from_nvmem(dev, eep, "eeprom", len);
 }
+EXPORT_SYMBOL_GPL(mt76_get_of_eeprom);
 
 static bool
 mt76_macaddr_taken(struct mt76_phy *phy)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 5704182c2791..d1533882934a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -1417,6 +1417,7 @@ void mt76_seq_puts_array(struct seq_file *file, const char *str,
 			 s8 *val, int len);
 
 int mt76_eeprom_init(struct mt76_dev *dev, int len);
+int mt76_get_of_eeprom(struct mt76_dev *dev, void *eep, int len);
 int mt76_eeprom_override(struct mt76_phy *phy);
 int mt76_get_of_data_from_mtd(struct mt76_dev *dev, void *eep, int offset, int len);
 int mt76_get_of_data_from_nvmem(struct mt76_dev *dev, void *eep,
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c b/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
index ec33521db564..d131804eb2ed 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/eeprom.c
@@ -95,6 +95,48 @@ mt7996_eeprom_parse_stream(const u8 *eeprom, u8 band_idx, u8 *path,
 	}
 }
 
+static const u8 mt7996_233_tx_path[] = { 2, 3, 3 };
+#define MT7996_EEPROM_TX_PATH_MAX	5
+
+/* Returns 1 if the device tree EEPROM has more TX paths than two A-dies
+ * provide, 0 if not or if there is no MT7996 EEPROM.
+ */
+int mt7996_eeprom_of_exceeds_233(struct mt7996_dev *dev)
+{
+	u8 path, rx_path, nss, *eeprom;
+	int i, ret;
+
+	eeprom = kzalloc(MT7996_EEPROM_SIZE, GFP_KERNEL);
+	if (!eeprom)
+		return -ENOMEM;
+
+	ret = mt76_get_of_eeprom(&dev->mt76, eeprom, MT7996_EEPROM_SIZE);
+	if (ret) {
+		if (ret != -EPROBE_DEFER && ret != -ENOMEM)
+			ret = 0;
+		goto out;
+	}
+
+	if (get_unaligned_le16(eeprom) != MT7996_DEVICE_ID)
+		goto out;
+
+	for (i = 0; i < ARRAY_SIZE(mt7996_233_tx_path); i++) {
+		mt7996_eeprom_parse_stream(eeprom, i, &path, &rx_path, &nss);
+		if (path > MT7996_EEPROM_TX_PATH_MAX) {
+			ret = 0;
+			break;
+		}
+
+		if (path > mt7996_233_tx_path[i])
+			ret = 1;
+	}
+
+out:
+	kfree(eeprom);
+
+	return ret;
+}
+
 static bool mt7996_eeprom_variant_valid(struct mt7996_dev *dev, const u8 *def)
 {
 #define FEM_INT	0
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/init.c b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
index dcc0ec795070..67f4771a2183 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/init.c
@@ -1224,17 +1224,40 @@ static void mt7996_wed_rro_work(struct work_struct *work)
 	}
 }
 
+/* The force field corrects only the pin level, not the latched bit */
+static int mt7996_variant_trap_correct(struct mt7996_dev *dev)
+{
+	int ret;
+
+	ret = mt7996_eeprom_of_exceeds_233(dev);
+	if (ret <= 0)
+		return ret;
+
+	dev_warn(dev->mt76.dev,
+		 "A-die straps do not match the EEPROM, using three A-dies\n");
+	mt76_rmw(dev, MT_PAD_GPIO, MT_PAD_GPIO_FORCE_VAL_2ADIE_TBTC,
+		 MT_PAD_GPIO_FORCE_EN_2ADIE_TBTC);
+
+	return 1;
+}
+
 static int mt7996_variant_type_init(struct mt7996_dev *dev)
 {
 	u32 val = mt76_rr(dev, MT_PAD_GPIO);
 	u8 var_type;
+	int ret;
 
 	switch (mt76_chip(&dev->mt76)) {
 	case MT7996_DEVICE_ID:
-		if (val & MT_PAD_GPIO_2ADIE_TBTC)
+		var_type = MT7996_VAR_TYPE_444;
+		if (!(val & MT_PAD_GPIO_2ADIE_TBTC))
+			break;
+
+		ret = mt7996_variant_trap_correct(dev);
+		if (ret < 0)
+			return ret;
+		if (!ret)
 			var_type = MT7996_VAR_TYPE_233;
-		else
-			var_type = MT7996_VAR_TYPE_444;
 		break;
 	case MT7992_DEVICE_ID:
 		if (val & MT_PAD_GPIO_ADIE_SINGLE)
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index 4ceb28837bfb..841cba52891e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -743,6 +743,7 @@ int mt7996_eeprom_get_target_power(struct mt7996_dev *dev,
 				   struct ieee80211_channel *chan);
 s8 mt7996_eeprom_get_power_delta(struct mt7996_dev *dev, int band);
 bool mt7996_eeprom_has_background_radar(struct mt7996_dev *dev);
+int mt7996_eeprom_of_exceeds_233(struct mt7996_dev *dev);
 int mt7996_dma_init(struct mt7996_dev *dev);
 int mt7996_dma_reset(struct mt7996_dev *dev, bool force);
 void mt7996_dma_prefetch(struct mt7996_dev *dev);
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
index d966fa2e8a6c..902f02c8d291 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/regs.h
@@ -764,6 +764,11 @@ enum offs_rev {
 #define MT_ADIE_CHIP_ID_MASK			GENMASK(31, 16)
 
 #define MT_PAD_GPIO				0x700056f0
+/* [19:15] latched straps, [14:10] pin levels, [9:5] force value,
+ * [4:0] force enable
+ */
+#define MT_PAD_GPIO_FORCE_EN_2ADIE_TBTC		BIT(4)
+#define MT_PAD_GPIO_FORCE_VAL_2ADIE_TBTC	BIT(9)
 #define MT_PAD_GPIO_ADIE_COMB			GENMASK(16, 15)
 #define MT_PAD_GPIO_2ADIE_TBTC			BIT(19)
 /* for mt7992 */

