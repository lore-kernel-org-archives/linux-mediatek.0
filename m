Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8A606A329
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 11:25:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCI93k2a;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=mAHmM+Ch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YL3JuPRtXUJ4oRpjX7K3CnFu3PGNpKjXCQgUOWO1Btk=; b=VCI93k2aPCx9bjYfcY5z8Z7QKn
	E5hZrKiTtxsfR/R2kLEf7xavVK6mnUKnDHI5vO7ZLVHGs4BRu6TDRhDkbLxlN/EVwoxkGD+0ItMyD
	6fmgH91qzgNeuRNw+eBWQICB0kT8/iN9BdbAdqn7+adpKT5JlVd+VO+TarGDHkTogGwzTEsilMdb2
	lNu+UuZxPaX6uc27x3/lQzAPI+uPo+jMeLcSz4+AZuIUK7iFDZMkh500KGW8Lac8LC8Ydnmj0NbR8
	ZkjTqnNYzKccUjGnFI1fmJQhSzSm5xG3kZnSigL7wVo0J5RVExmjbmMNrBRLL9JnkEM9ypyzWIuwk
	Df5ufjrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLzP-00000007Z14-3wzL;
	Tue, 01 Dec 2026 11:25:39 +0000
Received: from mailgw02.mediatek.com ([216.200.240.185])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYLzL-00000007YxS-3rO6;
	Tue, 01 Dec 2026 11:25:37 +0000
X-UUID: e8ae179ced7911f1a170bf5142e12a73-20261201
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=YL3JuPRtXUJ4oRpjX7K3CnFu3PGNpKjXCQgUOWO1Btk=;
	b=mAHmM+ChrqiZQFYyu4iUAAAuMfZ9R4rpQm4sbAci7O7qonIIgqDA+9ps628OzR4t7XfXj0pTkgdT6wAwsavKzQ/tIuCGVIsOlSUMdlJZl/J63BRzX0dSlCmD8kdc7UzQseRLTEHSeXGh4Ln8qZyt2vrI0UhVEdY0qmw4BSqXSL0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.21,REQID:2d67e520-fffb-4f40-9903-55027b9e55e8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:b0318ac,CLOUDID:7d730967-4b51-4c95-bb1b-80ac6aad9c96,B
	ulkID:nil,BulkQuantity:0,SF:102|836|865|888|898,TC:-5,Content:0|15|50|99,E
	DM:-3,IP:nil,URL:0,File:130,RT:0,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0
	,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: e8ae179ced7911f1a170bf5142e12a73-20261201
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <jason-jh.lin@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1777947272; Tue, 01 Dec 2026 04:25:27 -0700
Received: from mtkmbs13n1.mediatek.inc (172.21.101.193) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 1 Dec 2026 19:25:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs13n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Tue, 1 Dec 2026 19:25:24 +0800
From: Jason-JH Lin <jason-jh.lin@mediatek.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Matthias Brugger
	<matthias.bgg@gmail.com>
Subject: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in write_pa helpers
Date: Tue, 1 Dec 2026 19:23:23 +0800
Message-ID: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_032536_040863_A55AF8F1 
X-CRM114-Status: GOOD (  11.16  )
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
Cc: Project_Global_Chrome_Upstream_Group@mediatek.com, Jason-JH Lin <jason-jh.lin@mediatek.com>, Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org, Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, linux-mediatek@lists.infradead.org, stable@vger.kernel.org, Chen-yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jason-jh Lin <jason-jh.lin@mediatek.com>

cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
lost and the write lands at (pa_base & ~0xffff) + offset, while the
packet still runs to EOC without error.

Fold pa_base + offset into both halves, so the SPR gets
CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
CMDQ_ADDR_LOW(pa_base + offset).

Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API for SoCs without subsys ID")
Cc: stable@vger.kernel.org
Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
---
 drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/soc/mediatek/mtk-cmdq-helper.c b/drivers/soc/mediatek/mtk-cmdq-helper.c
index fb82f2a85a21..99d5750b6dc4 100644
--- a/drivers/soc/mediatek/mtk-cmdq-helper.c
+++ b/drivers/soc/mediatek/mtk-cmdq-helper.c
@@ -247,11 +247,12 @@ int cmdq_pkt_write_pa(struct cmdq_pkt *pkt, u8 subsys /*unused*/, u32 pa_base,
 {
 	int err;
 
-	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base));
+	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base + offset));
 	if (err < 0)
 		return err;
 
-	return cmdq_pkt_write_s_value(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_LOW(offset), value);
+	return cmdq_pkt_write_s_value(pkt, CMDQ_THR_SPR_IDX0,
+				      CMDQ_ADDR_LOW(pa_base + offset), value);
 }
 EXPORT_SYMBOL(cmdq_pkt_write_pa);
 
@@ -284,12 +285,12 @@ int cmdq_pkt_write_mask_pa(struct cmdq_pkt *pkt, u8 subsys /*unused*/, u32 pa_ba
 {
 	int err;
 
-	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base));
+	err = cmdq_pkt_assign(pkt, CMDQ_THR_SPR_IDX0, CMDQ_ADDR_HIGH(pa_base + offset));
 	if (err < 0)
 		return err;
 
 	return cmdq_pkt_write_s_mask_value(pkt, CMDQ_THR_SPR_IDX0,
-					   CMDQ_ADDR_LOW(offset), value, mask);
+					   CMDQ_ADDR_LOW(pa_base + offset), value, mask);
 }
 EXPORT_SYMBOL(cmdq_pkt_write_mask_pa);
 
-- 
2.43.0


