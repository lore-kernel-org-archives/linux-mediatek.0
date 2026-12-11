Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86525606A329
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qYFWC82l;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=DWRHTNgM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=G9jYG6xbCWsf2/eSUgEhQFGYNAgSjKJtESfrrbgp8nw=; b=qYFWC82lUZznvFOB5OTMdXNqBn
	dH3uEcE5N4MwrI/WwFnzWaDKvKtqY0Gw0Roti/iv/TV7IWjV6djJGOW5e2Q+TEnmYcD4FcoWTttzW
	RcIrOcIapjzbi3BbQ8zn7GGFQ+WkKAvKXKor6kxglmhzkVGlEfCAb6O+HdX8+mKZXguwe5oO4yQ/W
	QCHimiwCScIZytTDnoxviPTxoz6EUer1IWQsS38Ixr2BZRKHyPf74+PAx2YPnmxmWnCq5b670TUyC
	geEACNfmxTvyzY5w/PqLaGyslO+CuBLy4WDhva9pSh3RAYDd62EKDwoPaFXyv8AwGYRWsbmIf4I7X
	LOJxSnWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTv-00000000LcN-0DGT;
	Fri, 11 Dec 2026 10:04:03 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTR-00000000L4t-1Dqa;
	Fri, 11 Dec 2026 10:03:34 +0000
X-UUID: 1c245c1cf54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=G9jYG6xbCWsf2/eSUgEhQFGYNAgSjKJtESfrrbgp8nw=;
	b=DWRHTNgMgasoskwfUkSx/LleBc9wSpt2IEeecqZtVkW+ZhTB7n438zPLnopZRHETkMsMT3ORtxoyYmu8ya4lAfxX5zr2OBb4GH4CLtVvthnyG6nrHwKnw4Gu30T0oEyvDreY3HwIG0rISG4OwGAlL+l3Eu6F+3wpTTH7BWpVZlE=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:3ee2047f-5284-4afb-b113-725b548cb9ce,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:51ef33d4-0044-43bb-a2c6-bc47c0fbb17f,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1c245c1cf54a11f1a36277631523a8d6-20261211
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1125616935; Fri, 11 Dec 2026 03:03:27 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n1.mediatek.inc (172.21.101.185) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 18:03:24 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 18:03:24 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 14/15] ASoC: mediatek: mt8901: set the card SSID from the machine parameters
Date: Fri, 11 Dec 2026 18:03:19 +0800
Message-ID: <20261211100320.55882-15-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020333_348986_01305BCB 
X-CRM114-Status: GOOD (  15.41  )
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

The Cirrus CS35L56 amplifiers select their firmware and speaker tuning
by a system name. On x86 the ASoC core derives it from the sound card's
PCI subsystem ID. This card has no PCI parent and no cirrus,firmware-uid
property, so the amplifiers run their ROM firmware with no tuning on
every platform that uses them.

The platform firmware does publish the OEM subsystem ID as ACPI _SUB,
on the SoundWire manager node or on the AFE node, written in SUBSYS
order (device first, vendor last). The SoundWire manager reads it and
passes it in the machine parameters. Hand it to the card with
snd_soc_card_set_pci_ssid(), so the codec drivers build the same
"<vendor><device>" firmware names as on x86 and the tuning files can be
published under the usual linux-firmware layout.

Platforms without a _SUB keep the current behaviour.

Co-developed-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: David Cemin <dcemin@nvidia.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
index 8b27474e795d..5b57c6bae878 100644
--- a/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
+++ b/sound/soc/mediatek/mt8901/mt8901-sdw-legacy-mach.c
@@ -12,6 +12,7 @@
 #include <linux/module.h>
 #include <sound/soc.h>
 #include <sound/soc-acpi.h>
+#include <sound/soc-card.h>
 #include <sound/soc_sdw_utils.h>
 
 static int dmic_settle_ms = -1;
@@ -534,6 +535,10 @@ static int mt8901_card_probe(struct platform_device *pdev)
 	card->num_dapm_routes = ARRAY_SIZE(mt8901_card_routes);
 
 	snd_soc_card_set_drvdata(card, ctx);
+	if (mach->mach_params.subsystem_id_set)
+		snd_soc_card_set_pci_ssid(card,
+					  mach->mach_params.subsystem_vendor,
+					  mach->mach_params.subsystem_device);
 
 	/* reset amp_num to ensure amp_num++ starts from 0 in each probe */
 	for (i = 0; i < ctx->codec_info_list_count; i++)
-- 
2.45.2


