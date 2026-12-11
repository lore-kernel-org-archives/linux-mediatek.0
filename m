Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79042606A69C
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yLawI3Oh;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=VWSSQHoJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZL0p37DTCS9AEm0DnXy0GwlHT/H17SsszWPMzrSuJ3w=; b=yLawI3OhrqsOyiHSoP9TK+/ydi
	+6QCT8zDtjFwlPQ7Z0OS0eFrpzBphm4u1PyHnL/zIzrYOYGTqFG5ns5B4Mt/JOwQSXva22AOr3Lx7
	2y8D0ruAsDBjDwz+hqvHX+qVaVdYwptdG6p3qnSQNtVu63vCISKXpJskpZSjYNqTkFjxkKrjU0WjX
	zpARtOzkxitCNFfMM8q970FX+6rQ5pxCTpWFlr5wd329lwOR+NtWpwt7mcLQlfg//emBSvjQP/RQ0
	WsY2U0FUyvsWV216hHItloN1VLaCEGKWTElUY3SvydmP+FICaSUyExZLWjBHgzFlAGL7E8JxnXofM
	h/4n3kjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTe-00000000LKu-0mvo;
	Fri, 11 Dec 2026 10:03:46 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTQ-00000000L4t-0GPa;
	Fri, 11 Dec 2026 10:03:33 +0000
X-UUID: 1b0d6418f54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=ZL0p37DTCS9AEm0DnXy0GwlHT/H17SsszWPMzrSuJ3w=;
	b=VWSSQHoJXGuTnI5g4E9HFuqwynLRpxxZFJwxxXWHrwSoZ4mnsEn8tAtBN9zoc/3liLKrOb+Ssx+hQvQ1skO9Kh9IDSW7EPmbyT4S0iHM6ewxG+jkeGC8loaORaJDi8JYgSbiVBMnYk4BwjzNlC2/R1Jz8tnhvdj3+o/sSTT9Vg0=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:668ff68a-c610-476e-a40e-2a469a9cf2d0,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:133e21c1-388d-4d42-8e10-c447c0712be5,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1b0d6418f54a11f1a36277631523a8d6-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1463817136; Fri, 11 Dec 2026 03:03:25 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n2.mediatek.inc (172.21.101.183) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:23 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:23 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 01/15] ASoC: mediatek: common: add memif and IRQ parameters
Date: Fri, 11 Dec 2026 18:03:06 +0800
Message-ID: <20261211100320.55882-2-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020332_119791_F2EA1091 
X-CRM114-Status: GOOD (  14.75  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some newer MediaTek AFE hardware needs more per-memif and per-IRQ
control than the common data structures can describe:

 - a maximum burst length and a clock domain selection per memif
 - a "one heart" mode select per memif
 - a clock domain select and a mask register per IRQ

Add the corresponding fields to struct mtk_base_memif_data and
struct mtk_base_irq_data. They are unused by existing drivers: those
leave the new fields at zero, and the drivers that will use them
check the register fields for a negative value before touching them.

Also program the channel number register from mtk_memif_set_channel()
when the memif describes one, so each driver no longer has to do it
itself in its hw_params callback. The register is only written when
ch_num_reg is positive, so drivers that do not set it are unaffected.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/common/mtk-afe-fe-dai.c |  5 +++++
 sound/soc/mediatek/common/mtk-base-afe.h   | 15 +++++++++++++++
 2 files changed, 20 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-afe-fe-dai.c b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
index 54d760a0b9e3..34a6990c4941 100644
--- a/sound/soc/mediatek/common/mtk-afe-fe-dai.c
+++ b/sound/soc/mediatek/common/mtk-afe-fe-dai.c
@@ -461,6 +461,11 @@ int mtk_memif_set_channel(struct mtk_base_afe *afe,
 	struct mtk_base_afe_memif *memif = &afe->memif[id];
 	unsigned int mono;
 
+	if (memif->data->ch_num_reg > 0)
+		mtk_regmap_update_bits(afe->regmap, memif->data->ch_num_reg,
+				       memif->data->ch_num_maskbit, channel,
+				       memif->data->ch_num_shift);
+
 	if (memif->data->mono_shift < 0)
 		return 0;
 
diff --git a/sound/soc/mediatek/common/mtk-base-afe.h b/sound/soc/mediatek/common/mtk-base-afe.h
index b5300c9ed415..c56c066bac52 100644
--- a/sound/soc/mediatek/common/mtk-base-afe.h
+++ b/sound/soc/mediatek/common/mtk-base-afe.h
@@ -72,6 +72,16 @@ struct mtk_base_memif_data {
 	int minlen_reg;
 	int minlen_mask;
 	int minlen_shift;
+	int maxlen_reg;
+	int maxlen_mask;
+	int maxlen_shift;
+	int domain_reg;
+	int domain_shift;
+	int domain_mask;
+	/* one heart mode */
+	int one_heart_mode_sel_reg;
+	int one_heart_mode_shift;
+	int one_heart_mode_mask_shift;
 };
 
 struct mtk_base_irq_data {
@@ -87,6 +97,11 @@ struct mtk_base_irq_data {
 	int irq_clr_reg;
 	int irq_clr_shift;
 	int irq_status_shift;
+	int irq_domain_reg;
+	int irq_domain_shift;
+	int irq_domain_maskbit;
+	int irq_mask_reg;
+	int irq_mask_shift;
 };
 
 struct device;
-- 
2.45.2


