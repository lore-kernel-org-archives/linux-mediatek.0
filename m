Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66127606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 02:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q7FIaE14;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=Lv2FG7k0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=6nuxbKOLGH+keJsruFzRotBVDfpAD1EonrIT4NBMgSo=; b=q7FIaE14H1tTGIM2VKY12ZJvqg
	eTwYL7EgIhzdV9W1UJsbDMkAsuQhmIa6of2B6jp5HKKtbpoAfNaSURBl4QLszaJ6aJ5G+dkhm9M8j
	tx1zNjXph70OfbKFnaBDWvyxW+ipLNiIHtAMN62oOCrhpcYZxRmJKVzKdaCtvOnQ3mfLu9A5OYBH0
	BSwep3qaPl5ceO64kSMH0LEXD0UXeOwyQFeUdVN1VtXc8X/CFPgGImeutPisRSGll43j8NPzUDbKY
	01pgou+kiFUmBOwUH6OjEzR2JTdJ5tP6mYRVY0hbx2wXOUFynoeP2boOyum1UofD8nc47rkKBL1Xt
	UmgQiqUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDNy-00000006Ic2-0fBO;
	Tue, 01 Dec 2026 02:14:26 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDNv-00000006Iaw-2jVP
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 02:14:25 +0000
X-UUID: ea408042ed2c11f1a170bf5142e12a73-20261130
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=6nuxbKOLGH+keJsruFzRotBVDfpAD1EonrIT4NBMgSo=;
	b=Lv2FG7k0/qUihT6S8e21F71+ol3eyMoJ8YwGeFW4ES+qy7XUX3XSYk7D/BUjjUQVCOG7dtiU8UHMkknrZfpbXDwgAxjpDqi6BZlPCp/u3JUlgIwALgh6da8DDaWqo03eFHNCvNBMAj5EQjS2aZ7dLwGs6xAB/PAlWyZNkZgt3go=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:153fb7ec-c048-4f01-9bf4-42fd1aa020b8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:2bf8491a-ae4c-4a2b-b1c4-72e411efd0c9,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: ea408042ed2c11f1a170bf5142e12a73-20261130
Received: from mtkmbs11n2.mediatek.inc [(172.21.101.187)] by mailgw02.mediatek.com
	(envelope-from <jb.tsai@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 794935882; Mon, 30 Nov 2026 19:14:18 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 10:14:16 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 10:14:16 +0800
From: JB Tsai <jb.tsai@mediatek.com>
To: <nbd@nbd.name>, <lorenzo@kernel.org>
CC: <linux-wireless@vger.kernel.org>, <linux-mediatek@lists.infradead.org>,
	<Sean.Wang@mediatek.com>, <jared.huang@mediatek.com>, <jb.tsai@mediatek.com>
Subject: [PATCH] wifi: mt76: mt7925: check the response skb in mt7925_mcu_get_temperature()
Date: Tue, 1 Dec 2026 10:14:15 +0800
Message-ID: <20261201021415.396911-1-jb.tsai@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_181424_141136_8AF2D5EB 
X-CRM114-Status: GOOD (  11.57  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jared Huang <jared.huang@mediatek.com>

mt76_mcu_send_and_get_msg() can return 0 without setting the response
skb, as the mcu_send_msg path does not take one. A 0 return value thus
does not mean that skb is valid, and mt7925_mcu_get_temperature() would
read skb->len from an uninitialized pointer.

Initialize skb to NULL and return -EINVAL if no response skb is set.

Signed-off-by: Jared Huang <jared.huang@mediatek.com>
---
 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
index d89230fc9687..5cf09ceb9188 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
@@ -1086,14 +1086,16 @@ int mt7925_mcu_get_temperature(struct mt792x_phy *phy)
 		__le32 temperature;
 	} __packed * evt;
 	struct mt792x_dev *dev = phy->dev;
+	struct sk_buff *skb = NULL;
 	int temperature, ret;
-	struct sk_buff *skb;
 
 	ret = mt76_mcu_send_and_get_msg(&dev->mt76,
 					MCU_WM_UNI_CMD_QUERY(THERMAL),
 					&req, sizeof(req), true, &skb);
 	if (ret)
 		return ret;
+	if (!skb)
+		return -EINVAL;
 	if (skb->len < 4 + sizeof(struct tlv) + sizeof(*evt)) {
 		dev_kfree_skb(skb);
 		return -EINVAL;
-- 
2.45.2


