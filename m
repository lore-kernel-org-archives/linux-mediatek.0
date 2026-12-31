Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAEA606A689
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 22:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wb3BPYMj;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=m2s0lFt2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IEv11rlWUAQpE1WgbpUrnR2aRAVhABhUEgF4k0qz+F8=; b=Wb3BPYMjoI5TNMfoD9SDNseKUt
	8uqx561+znGDnF29viO3Ri5UctjACUKjsr000i9Wd7bpy4Sd+VH1FxWBbFCcNMzELA0bKequ6xLDx
	wygCnz9qKyOI7WX2K86BoRkuD0FwLtDpN69Bt5orMRyTzdA1XCmhIVxazM7c2Dx/X4NQei3KLzmVg
	zT+YWb1gHgSbhJF4aecrAIxTrxF3xDfecEHtAf5JrxJ2Wo0mtOD1IMA2KmfDdml7S+tRwWzyBAXdr
	Qui+PQqrTc1Bkb6EUoOMxrzY8CRBdKGx+RqJ7GWL47uIagrFAu7e6Sk4mRrDRxk+UwLzci+R3qP+U
	vzMynYgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0m-00000000blY-0YYz;
	Thu, 31 Dec 2026 22:52:44 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjP0j-00000000bkV-3kp7
	for linux-mediatek@lists.infradead.org;
	Thu, 31 Dec 2026 22:52:43 +0000
X-UUID: deb8aa1c056c11f2a4e13b4fd4c7c379-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=IEv11rlWUAQpE1WgbpUrnR2aRAVhABhUEgF4k0qz+F8=;
	b=m2s0lFt2cUyfyVsnX4zoGZJPt/EmisMPTyeQccw9dW2yOCXKWEWrCASE0sB8R2B+beacj/nGt7OPxzvFUlwUVuu4fQsmE5b0TivxK3hZE3heHzkq0VfRJTzF3a8WdUWh/jnMziOlZmW1DLKrzyHtbVNMvxjkCeuw6yqSx8LV6EE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:b6b8ecf4-a80f-4860-bba4-7c7807c44976,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:eb0e0f29-3d5d-44d8-8341-7b56beda557a,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: deb8aa1c056c11f2a4e13b4fd4c7c379-20261231
Received: from mtkmbs10n2.mediatek.inc [(172.21.101.183)] by mailgw02.mediatek.com
	(envelope-from <ryder.lee@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 632705405; Thu, 31 Dec 2026 15:52:35 -0700
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 1 Jan 2027 06:52:32 +0800
Received: from mussdccf250.eus.mediatek.inc (10.73.250.250) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 1 Jan 2027 06:52:31 +0800
From: Ryder Lee <ryder.lee@mediatek.com>
To: Felix Fietkau <nbd@nbd.name>
CC: Lorenzo Bianconi <lorenzo@kernel.org>, Shayne Chen
	<shayne.chen@mediatek.com>, Evelyn Tsai <evelyn.tsai@mediatek.com>, Chad
 Monroe <chad@monroe.io>, <linux-wireless@vger.kernel.org>,
	<linux-mediatek@lists.infradead.org>, <linux-kernel@vger.kernel.org>, Ryder
 Lee <ryder.lee@mediatek.com>
Subject: [PATCH 2/4] wifi: mt76: mt7996: fence the NPU ring setup
Date: Thu, 31 Dec 2026 14:52:14 -0800
Message-ID: <20261231225217.3932381-2-ryder.lee@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261231225217.3932381-1-ryder.lee@mediatek.com>
References: <20261231225217.3932381-1-ryder.lee@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_145241_943084_17DAC375 
X-CRM114-Status: GOOD (  10.11  )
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

The NPU ring setup writes the ring registers with writel() and sleeps
between the writes, so it bypasses the register accessors. Test
mt76_bus_is_hung() in an RCU section for each write, and skip the setup
while the bus is hung.

Signed-off-by: Ryder Lee <ryder.lee@mediatek.com>
---
 .../net/wireless/mediatek/mt76/mt7996/npu.c   | 31 +++++++++++++------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
index 9703347d3be9..7e35acd2a131 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/npu.c
@@ -239,6 +239,14 @@ static int mt7996_npu_offload_init(struct mt7996_dev *dev,
 	return 0;
 }
 
+static void mt7996_npu_ring_wr(struct mt7996_dev *dev, u32 val,
+			       void __iomem *addr)
+{
+	guard(rcu)();
+	if (!mt76_bus_is_hung(&dev->mt76))
+		writel(val, addr);
+}
+
 static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 {
 	u32 val;
@@ -251,7 +259,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring0 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 1, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -260,7 +268,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring1 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND1].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND1].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 9, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -269,7 +277,7 @@ static int mt7992_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rxdmad_c ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_RXDMAD_C].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_RXDMAD_C].regs->desc_base);
 
 	return 0;
 }
@@ -286,7 +294,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring0 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 2, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -295,7 +303,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan rx ring2 addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND2].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_BAND2].regs->desc_base);
 
 	/* msdu pg ring */
 	err = mt76_npu_get_msg(npu, 10, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
@@ -305,7 +313,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND0].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND0].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 11, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -314,7 +322,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND1].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND1].regs->desc_base);
 
 	err = mt76_npu_get_msg(npu, 12, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
 			       &val, GFP_KERNEL);
@@ -323,7 +331,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan msdu pg ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND2].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_MSDU_PAGE_BAND2].regs->desc_base);
 
 	/* ind_cmd ring */
 	err = mt76_npu_get_msg(npu, 8, WLAN_FUNC_GET_WAIT_RXDESC_BASE,
@@ -333,7 +341,7 @@ static int mt7996_npu_rxd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 			 "failed retrieving NPU wlan ind_cmd ring addr\n");
 		return err;
 	}
-	writel(val, &dev->mt76.q_rx[MT_RXQ_RRO_IND].regs->desc_base);
+	mt7996_npu_ring_wr(dev, val, &dev->mt76.q_rx[MT_RXQ_RRO_IND].regs->desc_base);
 
 	return 0;
 }
@@ -364,7 +372,7 @@ static int mt7996_npu_txd_init(struct mt7996_dev *dev, struct airoha_npu *npu)
 
 		phy_id = is_mt7996(&dev->mt76) ? band == MT_BAND0 ? 1 : 0
 					       : band;
-		writel(val, &dev->mt76.phys[phy_id]->q_tx[0]->regs->desc_base);
+		mt7996_npu_ring_wr(dev, val, &dev->mt76.phys[phy_id]->q_tx[0]->regs->desc_base);
 
 		err = mt76_npu_send_msg(npu, band,
 					WLAN_FUNC_SET_WAIT_TX_BUF_SPACE_HW_BASE,
@@ -522,6 +530,9 @@ int __mt7996_npu_hw_init(struct mt7996_dev *dev)
 	if (!npu)
 		return 0;
 
+	if (mt76_bus_is_hung(&dev->mt76))
+		return -EIO;
+
 	err = mt7996_npu_offload_init(dev, npu);
 	if (err)
 		return err;

