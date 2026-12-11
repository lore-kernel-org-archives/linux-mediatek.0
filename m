Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5E4606A330
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 10:04:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O5SgfhP2;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=ubJvsndo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dQUPpakm2ClKCOoNw8a1gH2fCMoFe/AXiiWUe4RN+x4=; b=O5SgfhP2UJGqT37fAb79KC6ZIs
	JB9Iq7tIEVAUT01/ymj6v38JFY4J2VOY1H4Gfq34rhUnDj0hd4vl1fNLmO4xQbyp6J2yLRI/j7PzR
	/dtow+GVf0w9QSH3fEIDfEFnho0LMPMdazOryN9VarwqJbanXggiop/mT2G58U0hl0yeMi0nEIWeE
	TzBU+v6+5NrBbDRRDu2gfv1YHkzsch+/Y/DTXdcTtCuWag7uh/lfry93tGqJN60wi7KL25puUNMNj
	fJgh4dIZlc9J7wcNvJ5Y1DBfC6LPkxGXYCnEhnRx94ZoXp+wWlRVZdhrwffAjoVAPs8jm/dMDHcIE
	wAeG3Rgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTv-00000000Lcn-1NGd;
	Fri, 11 Dec 2026 10:04:03 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbxTQ-00000000L5f-48KW;
	Fri, 11 Dec 2026 10:03:35 +0000
X-UUID: 1cae6b00f54a11f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=dQUPpakm2ClKCOoNw8a1gH2fCMoFe/AXiiWUe4RN+x4=;
	b=ubJvsndobA8uivd/e68OJyx7aEywKMBOJwKTkxNujDY9GH8WdG8/BOQJeSYgbo6wD90Qu/3eKAFnYP55/L+tOuGGtC++/6pdZ8s3aKX9niZRnMMhfZQAxaiuZQRuA0153N6gwNgQ4VYWyNOt+vYXdtd2stDKeiwqdUbYP4OeGTk=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:14fbfd75-f6b0-4208-9744-0b8c4e360b4e,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:dd97ae65-4590-48ff-b272-d50ba242e6dc,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 1cae6b00f54a11f1a36277631523a8d6-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 77342113; Fri, 11 Dec 2026 03:03:28 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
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
Subject: [PATCH 11/15] ASoC: mediatek: mt8901: add SoundWire DAI
Date: Fri, 11 Dec 2026 18:03:16 +0800
Message-ID: <20261211100320.55882-12-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211100320.55882-1-trevor.wu@mediatek.com>
References: <20261211100320.55882-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_020333_051009_EAD4E9A6 
X-CRM114-Status: GOOD (  16.50  )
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

Add the DAIs that connect the MT8901 AFE memory interfaces to the
SoundWire managers, together with their DAPM widgets and routes, and
register them in the AFE driver.

Co-developed-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Weiyi Hsieh <weiyi.hsieh@mediatek.com>
Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 sound/soc/mediatek/mt8901/mt8901-afe-common.h |   2 +
 sound/soc/mediatek/mt8901/mt8901-afe-pcm.c    |   1 +
 .../mediatek/mt8901/mt8901-dai-soundwire.c    | 231 ++++++++++++++++++
 3 files changed, 234 insertions(+)
 create mode 100644 sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c

diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-common.h b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
index 5c361df17e86..3fbbfa8d1e05 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-common.h
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-common.h
@@ -83,5 +83,7 @@ struct mt8901_afe_private {
 };
 
 int mt8901_afe_fs_timing(struct device *dev, unsigned int rate);
+/* dai register */
+int mt8901_dai_soundwire_register(struct mtk_base_afe *afe);
 
 #endif
diff --git a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
index d4866ff2bdcc..a4691f5ddc5d 100644
--- a/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
+++ b/sound/soc/mediatek/mt8901/mt8901-afe-pcm.c
@@ -1720,6 +1720,7 @@ static int mt8901_dai_memif_register(struct mtk_base_afe *afe)
 
 typedef int (*dai_register_cb)(struct mtk_base_afe *);
 static const dai_register_cb dai_register_cbs[] = {
+	mt8901_dai_soundwire_register,
 	mt8901_dai_memif_register,
 };
 
diff --git a/sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c b/sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c
new file mode 100644
index 000000000000..1c260dda7c8a
--- /dev/null
+++ b/sound/soc/mediatek/mt8901/mt8901-dai-soundwire.c
@@ -0,0 +1,231 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * MediaTek MT8901 SoundWire DAI driver
+ *
+ * Copyright (c) 2026 MediaTek Inc.
+ * Author: Trevor Wu <trevor.wu@mediatek.com>
+ *         Weiyi Hsieh <weiyi.hsieh@mediatek.com>
+ */
+
+#include "mt8901-afe-common.h"
+#include "mt8901-reg.h"
+
+/* BRA TX SDW1: DL5 I042/I043 -> O148/O149 */
+static const struct snd_kcontrol_new mtk_dai_sndw_o148_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I042 Switch", AFE_CONN148_1, 10, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o149_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I043 Switch", AFE_CONN149_1, 11, 1, 0),
+};
+
+/* link0 DL: O150/O151 <- DL0 I032/I033 (2CH), DL_24CH I054/I055 (>2CH) */
+static const struct snd_kcontrol_new mtk_dai_sndw_o150_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I032 Switch", AFE_CONN150_1, 0, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I034 Switch", AFE_CONN150_1, 2, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I054 Switch", AFE_CONN150_1, 22, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o151_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I033 Switch", AFE_CONN151_1, 1, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I035 Switch", AFE_CONN151_1, 3, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I055 Switch", AFE_CONN151_1, 23, 1, 0),
+};
+
+/* PDI3 mix: O152/O153 <- DL0 I032/I033 (2CH aggr), DL_24CH I056/I057 (>2CH) */
+static const struct snd_kcontrol_new mtk_dai_sndw_o152_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I032 Switch", AFE_CONN152_1, 0, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I034 Switch", AFE_CONN152_1, 2, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I056 Switch", AFE_CONN152_1, 24, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o153_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I033 Switch", AFE_CONN153_1, 1, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I035 Switch", AFE_CONN153_1, 3, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I057 Switch", AFE_CONN153_1, 25, 1, 0),
+};
+
+/* PDI4 mix: O154/O155 <- DL_24CH I058/I059 (>2CH ch5~6) */
+static const struct snd_kcontrol_new mtk_dai_sndw_o154_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I034 Switch", AFE_CONN154_1, 2, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I058 Switch", AFE_CONN154_1, 26, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o155_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I035 Switch", AFE_CONN155_1, 3, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I059 Switch", AFE_CONN155_1, 27, 1, 0),
+};
+
+/* PDI5 mix: O156/O157 <- DL1 I034/I035 (HP/HSO first-fit),
+ * DL_24CH I060/I061 (>2CH ch7~8)
+ */
+static const struct snd_kcontrol_new mtk_dai_sndw_o156_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I034 Switch", AFE_CONN156_1, 2, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I060 Switch", AFE_CONN156_1, 28, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o157_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I035 Switch", AFE_CONN157_1, 3, 1, 0),
+	SOC_DAPM_SINGLE_AUTODISABLE("I061 Switch", AFE_CONN157_1, 29, 1, 0),
+};
+
+/* PDI6 mix: O158/O159 <- DL1 I034/I035 (Headphone/HeadsetOutput contention) */
+static const struct snd_kcontrol_new mtk_dai_sndw_o158_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I034 Switch", AFE_CONN158_1, 2, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o159_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I035 Switch", AFE_CONN159_1, 3, 1, 0),
+};
+
+/* BRA TX SDW0: O160/O161 <- DL4 I040/I041 */
+static const struct snd_kcontrol_new mtk_dai_sndw_o160_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I040 Switch", AFE_CONN160_1, 8, 1, 0),
+};
+
+static const struct snd_kcontrol_new mtk_dai_sndw_o161_mix[] = {
+	SOC_DAPM_SINGLE_AUTODISABLE("I041 Switch", AFE_CONN161_1, 9, 1, 0),
+};
+
+static const struct snd_soc_dapm_widget mtk_dai_soundwire_widgets[] = {
+	/* BRA TX SDW1: O148/O149 */
+	SND_SOC_DAPM_MIXER("O148", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o148_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o148_mix)),
+	SND_SOC_DAPM_MIXER("O149", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o149_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o149_mix)),
+
+	/* TX O port widgets: O150~O161 */
+	SND_SOC_DAPM_MIXER("O150", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o150_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o150_mix)),
+	SND_SOC_DAPM_MIXER("O151", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o151_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o151_mix)),
+	SND_SOC_DAPM_MIXER("O152", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o152_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o152_mix)),
+	SND_SOC_DAPM_MIXER("O153", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o153_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o153_mix)),
+	SND_SOC_DAPM_MIXER("O154", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o154_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o154_mix)),
+	SND_SOC_DAPM_MIXER("O155", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o155_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o155_mix)),
+	SND_SOC_DAPM_MIXER("O156", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o156_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o156_mix)),
+	SND_SOC_DAPM_MIXER("O157", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o157_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o157_mix)),
+	SND_SOC_DAPM_MIXER("O158", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o158_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o158_mix)),
+	SND_SOC_DAPM_MIXER("O159", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o159_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o159_mix)),
+	SND_SOC_DAPM_MIXER("O160", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o160_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o160_mix)),
+	SND_SOC_DAPM_MIXER("O161", SND_SOC_NOPM, 0, 0,
+			   mtk_dai_sndw_o161_mix,
+			   ARRAY_SIZE(mtk_dai_sndw_o161_mix)),
+
+	/* RX I port widgets */
+	/* SNDW1 exclusive: I166/I167 */
+	SND_SOC_DAPM_MIXER("I166", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I167", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* Shared PDI7~PDI15: I168~I185 */
+	SND_SOC_DAPM_MIXER("I168", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I169", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I170", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I171", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I172", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I173", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I174", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I175", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I176", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I177", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I178", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I179", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I180", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I181", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I182", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I183", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I184", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I185", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* SNDW0 exclusive: I186/I187 */
+	SND_SOC_DAPM_MIXER("I186", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_MIXER("I187", SND_SOC_NOPM, 0, 0, NULL, 0),
+};
+
+static const struct snd_soc_dapm_route mtk_dai_sndw_routes[] = {
+	/* BRA TX SDW1: DL5 -> O148/O149 */
+	{"O148", "I042 Switch", "I042"},
+	{"O149", "I043 Switch", "I043"},
+
+	/* Speaker 2CH: DL0 -> PDI2 */
+	{"O150", "I032 Switch", "I032"},
+	{"O151", "I033 Switch", "I033"},
+
+	/* Speaker 2CH aggregation: DL0 -> PDI3 */
+	{"O152", "I032 Switch", "I032"},
+	{"O153", "I033 Switch", "I033"},
+
+	/* Speaker >2CH max 8CH: DL_24CH -> PDI2~PDI5 (O150~O157) */
+	{"O150", "I054 Switch", "I054"},
+	{"O151", "I055 Switch", "I055"},
+	{"O152", "I056 Switch", "I056"},
+	{"O153", "I057 Switch", "I057"},
+	{"O154", "I058 Switch", "I058"},
+	{"O155", "I059 Switch", "I059"},
+	{"O156", "I060 Switch", "I060"},
+	{"O157", "I061 Switch", "I061"},
+
+	/* BRA TX SDW0: DL4 -> O160/O161 */
+	{"O160", "I040 Switch", "I040"},
+	{"O161", "I041 Switch", "I041"},
+
+	/* Headphone/HeadsetOutput: DL1 -> PDI2 */
+	{"O150", "I034 Switch", "I034"},
+	{"O151", "I035 Switch", "I035"},
+
+	/* Headphone/HeadsetOutput: DL1 -> PDI3 */
+	{"O152", "I034 Switch", "I034"},
+	{"O153", "I035 Switch", "I035"},
+
+	/* Headphone/HeadsetOutput: DL1 -> PDI4 */
+	{"O154", "I034 Switch", "I034"},
+	{"O155", "I035 Switch", "I035"},
+
+	/* Headphone/HeadsetOutput: DL1 -> PDI5 */
+	{"O156", "I034 Switch", "I034"},
+	{"O157", "I035 Switch", "I035"},
+
+	/* Headphone/HeadsetOutput: DL1 -> PDI6 */
+	{"O158", "I034 Switch", "I034"},
+	{"O159", "I035 Switch", "I035"},
+};
+
+int mt8901_dai_soundwire_register(struct mtk_base_afe *afe)
+{
+	struct mtk_base_afe_dai *dai;
+
+	dai = devm_kzalloc(afe->dev, sizeof(*dai), GFP_KERNEL);
+	if (!dai)
+		return -ENOMEM;
+
+	list_add(&dai->list, &afe->sub_dais);
+
+	dai->dapm_widgets = mtk_dai_soundwire_widgets;
+	dai->num_dapm_widgets = ARRAY_SIZE(mtk_dai_soundwire_widgets);
+	dai->dapm_routes = mtk_dai_sndw_routes;
+	dai->num_dapm_routes = ARRAY_SIZE(mtk_dai_sndw_routes);
+
+	return 0;
+}
-- 
2.45.2


