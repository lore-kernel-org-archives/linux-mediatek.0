Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E95260A263D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 09:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lZI7/xuK;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=siOpFYXj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QpDQ2QbO4Jc3kacMLEteoPdg1jdkN8GbcOpvSoGrDOY=; b=lZI7/xuKVQS9mO8fxIS3RDmyL/
	9OB9UHQ5TydNs26R+5XhOT1+KuiV1addjtbv1NbvlKxtaXi429xpI9K7IelCu4T6um5+AyfQV3YC6
	NruxnJPQB9dYx0QZIcT/tIns+Si+7/znuRIbpm8XOgpjzfCkuDIPxxSgT0C3P7ZiaI+bbbM+rkwAv
	InqZxaEzzjFtyyJb9MnHTaudAffevcr0yMJ1aNk1mYQw4OAHtKdKCncvYg1zjnTtEXPWCW2bHaWME
	TjFap7IKbpNYq/3sLmBnAv6ohmVYiUAVvI6FF7MXN4PZms+gX67qI+l/wICg/AvHd2uFLVZbKut3F
	w3U/dw9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvv-00000000Dhv-01jw;
	Fri, 11 Dec 2026 09:28:55 +0000
Received: from mailgw01.mediatek.com ([216.200.240.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbwvq-00000000DcQ-0jBi;
	Fri, 11 Dec 2026 09:28:52 +0000
X-UUID: 4204983ef54511f1a36277631523a8d6-20261211
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=QpDQ2QbO4Jc3kacMLEteoPdg1jdkN8GbcOpvSoGrDOY=;
	b=siOpFYXj43J8Wed1gmCKJd5Th1+BFrTZI2uxWgzi1sq9knziOpLeZ1US8NTO+37vqhcP8X6ontxn37vcepTpBY+RthwwcbGZqCsUHyxdHykRStUzxwat6RwCqcNa37IiyPzwS1D6foZjN2pTbUaoz0A7XeIq1m6pHG9qwdsTfjo=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:47190775-9735-493c-8212-9d8590a8268b,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:1744accc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|836|865|888|898,TC:-5,Content:0|15|5
	0|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,COL
	:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4204983ef54511f1a36277631523a8d6-20261211
Received: from mtkmbs09n1.mediatek.inc [(172.21.101.35)] by mailgw01.mediatek.com
	(envelope-from <trevor.wu@mediatek.com>)
	(musrelay.mediatek.com ESMTP with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1344550787; Fri, 11 Dec 2026 02:28:43 -0700
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 11 Dec 2026 17:28:40 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 11 Dec 2026 17:28:40 +0800
From: Trevor Wu <trevor.wu@mediatek.com>
To: Vinod Koul <vkoul@kernel.org>, Bard Liao
	<yung-chuan.liao@linux.intel.com>, Pierre-Louis Bossart
	<pierre-louis.bossart@linux.dev>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: <linux-kernel@vger.kernel.org>, <linux-sound@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>,
	Trevor Wu <trevor.wu@mediatek.com>, Weiyi Hsieh <weiyi.hsieh@mediatek.com>,
	David Cemin <dcemin@nvidia.com>
Subject: [PATCH 10/12] soundwire: mediatek: add ASoC component
Date: Fri, 11 Dec 2026 17:27:44 +0800
Message-ID: <20261211092750.47819-11-trevor.wu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-MTK: N
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_012850_253389_6CA71CD8 
X-CRM114-Status: GOOD (  17.23  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the ASoC component of the master: the PDI route controls, the
DAPM widgets and routes, and the registration of the DAIs of each
link.

Signed-off-by: Trevor Wu <trevor.wu@mediatek.com>
---
 drivers/soundwire/mediatek/mtk-sdw.c | 371 +++++++++++++++++++++++++++
 1 file changed, 371 insertions(+)

diff --git a/drivers/soundwire/mediatek/mtk-sdw.c b/drivers/soundwire/mediatek/mtk-sdw.c
index a0facee681e2..fb564f89768f 100644
--- a/drivers/soundwire/mediatek/mtk-sdw.c
+++ b/drivers/soundwire/mediatek/mtk-sdw.c
@@ -381,6 +381,377 @@ static const struct snd_soc_dai_ops mtk_sdw_dai_ops = {
 	.get_stream = mtk_sdw_get_sdw_stream,
 };
 
+/* =======================================================================
+ * DAPM: PDI <-> DP routing
+ * =======================================================================
+ */
+
+/* Playback DEMUX target DPs (item 0 == "None"). */
+static const char * const mtk_sdw_playback_dp_texts[] = {
+	"None", "DP2", "DP3", "DP4", "DP5", "DP6",
+};
+
+/* Capture MUX source DPs (item 0 == "None"). */
+static const char * const mtk_sdw_capture_dp_texts[] = {
+	"None", "DP7", "DP8", "DP9", "DP10",
+	"DP11", "DP12", "DP13", "DP14", "DP15",
+};
+
+static int mtk_sdw_pdi_route_put(struct snd_kcontrol *kc,
+				 struct snd_ctl_elem_value *uc)
+{
+	struct snd_soc_dapm_context *dapm = snd_soc_dapm_kcontrol_to_dapm(kc);
+	struct snd_soc_component *comp = snd_soc_dapm_to_component(dapm);
+	struct mtk_sdw *mst = snd_soc_component_get_drvdata(comp);
+	struct soc_enum *e = (struct soc_enum *)kc->private_value;
+	unsigned int item = uc->value.enumerated.item[0];
+	unsigned int pdi, dp, d;
+
+	if (sscanf(kc->id.name, "PDI%u", &pdi) != 1)
+		return -EINVAL;
+	if (pdi >= BITS_PER_TYPE(mst->dp_pdi_mask[0]))
+		return -EINVAL;
+	if (item >= e->items)
+		return -EINVAL;
+
+	for (d = 0; d < MTK_SDW_MAX_DP; d++)
+		mst->dp_pdi_mask[d] &= ~BIT(pdi);
+
+	if (item && sscanf(e->texts[item], "DP%u", &dp) == 1 &&
+	    dp < MTK_SDW_MAX_DP)
+		mst->dp_pdi_mask[dp] |= BIT(pdi);
+
+	return snd_soc_dapm_put_enum_double(kc, uc);
+}
+
+/* Playback: PGA(PDIn) -> DEMUX(PDIn) -> one of DP2..DP6. */
+#define MTK_SDW_PLAYBACK_PDI(pdi) \
+static SOC_ENUM_SINGLE_VIRT_DECL(mtk_sdw_pdi##pdi##_enum, \
+				 mtk_sdw_playback_dp_texts); \
+static const struct snd_kcontrol_new mtk_sdw_pdi##pdi##_demux = \
+	SOC_DAPM_ENUM_EXT("PDI" #pdi " Demux Select", \
+			  mtk_sdw_pdi##pdi##_enum, \
+			  snd_soc_dapm_get_enum_double, \
+			  mtk_sdw_pdi_route_put)
+
+/* Capture: one of DP7..DP15 -> MUX(PDIn) -> PGA(PDIn). */
+#define MTK_SDW_CAPTURE_PDI(pdi) \
+static SOC_ENUM_SINGLE_VIRT_DECL(mtk_sdw_pdi##pdi##_enum, \
+				 mtk_sdw_capture_dp_texts); \
+static const struct snd_kcontrol_new mtk_sdw_pdi##pdi##_mux = \
+	SOC_DAPM_ENUM_EXT("PDI" #pdi " Mux Select", \
+			  mtk_sdw_pdi##pdi##_enum, \
+			  snd_soc_dapm_get_enum_double, \
+			  mtk_sdw_pdi_route_put)
+
+MTK_SDW_PLAYBACK_PDI(2);
+MTK_SDW_PLAYBACK_PDI(3);
+MTK_SDW_PLAYBACK_PDI(4);
+MTK_SDW_PLAYBACK_PDI(5);
+MTK_SDW_PLAYBACK_PDI(6);
+
+MTK_SDW_CAPTURE_PDI(7);
+MTK_SDW_CAPTURE_PDI(8);
+MTK_SDW_CAPTURE_PDI(9);
+MTK_SDW_CAPTURE_PDI(10);
+MTK_SDW_CAPTURE_PDI(11);
+MTK_SDW_CAPTURE_PDI(12);
+MTK_SDW_CAPTURE_PDI(13);
+MTK_SDW_CAPTURE_PDI(14);
+MTK_SDW_CAPTURE_PDI(15);
+
+/* PDI node + its selector. */
+#define MTK_SDW_PDI_PGA(pdi) \
+	SND_SOC_DAPM_PGA("PDI" #pdi, SND_SOC_NOPM, 0, 0, NULL, 0)
+#define MTK_SDW_PLAYBACK_PDI_DEMUX(pdi) \
+	SND_SOC_DAPM_DEMUX("PDI" #pdi " Demux", SND_SOC_NOPM, 0, 0, \
+			   &mtk_sdw_pdi##pdi##_demux)
+#define MTK_SDW_CAPTURE_PDI_MUX(pdi) \
+	SND_SOC_DAPM_MUX("PDI" #pdi " Mux", SND_SOC_NOPM, 0, 0, \
+			 &mtk_sdw_pdi##pdi##_mux)
+
+/* DP node. */
+#define MTK_SDW_DP_WIDGET(dp)						\
+	SND_SOC_DAPM_PGA("DP" #dp, SND_SOC_NOPM, 0, 0, NULL, 0)
+
+static const struct snd_soc_dapm_widget mtk_sdw_dapm_widgets[] = {
+	/* BRA PDIs, no DP connection */
+	SND_SOC_DAPM_PGA("PDI0", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_PGA("PDI1", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_PGA("PDI16", SND_SOC_NOPM, 0, 0, NULL, 0),
+	SND_SOC_DAPM_PGA("PDI17", SND_SOC_NOPM, 0, 0, NULL, 0),
+
+	/* Playback PDIs + demuxes */
+	MTK_SDW_PDI_PGA(2),  MTK_SDW_PLAYBACK_PDI_DEMUX(2),
+	MTK_SDW_PDI_PGA(3),  MTK_SDW_PLAYBACK_PDI_DEMUX(3),
+	MTK_SDW_PDI_PGA(4),  MTK_SDW_PLAYBACK_PDI_DEMUX(4),
+	MTK_SDW_PDI_PGA(5),  MTK_SDW_PLAYBACK_PDI_DEMUX(5),
+	MTK_SDW_PDI_PGA(6),  MTK_SDW_PLAYBACK_PDI_DEMUX(6),
+	/* Capture PDIs + muxes */
+	MTK_SDW_PDI_PGA(7),  MTK_SDW_CAPTURE_PDI_MUX(7),
+	MTK_SDW_PDI_PGA(8),  MTK_SDW_CAPTURE_PDI_MUX(8),
+	MTK_SDW_PDI_PGA(9),  MTK_SDW_CAPTURE_PDI_MUX(9),
+	MTK_SDW_PDI_PGA(10), MTK_SDW_CAPTURE_PDI_MUX(10),
+	MTK_SDW_PDI_PGA(11), MTK_SDW_CAPTURE_PDI_MUX(11),
+	MTK_SDW_PDI_PGA(12), MTK_SDW_CAPTURE_PDI_MUX(12),
+	MTK_SDW_PDI_PGA(13), MTK_SDW_CAPTURE_PDI_MUX(13),
+	MTK_SDW_PDI_PGA(14), MTK_SDW_CAPTURE_PDI_MUX(14),
+	MTK_SDW_PDI_PGA(15), MTK_SDW_CAPTURE_PDI_MUX(15),
+	/* DP nodes */
+	MTK_SDW_DP_WIDGET(2),  MTK_SDW_DP_WIDGET(3),  MTK_SDW_DP_WIDGET(4),
+	MTK_SDW_DP_WIDGET(5),  MTK_SDW_DP_WIDGET(6),  MTK_SDW_DP_WIDGET(7),
+	MTK_SDW_DP_WIDGET(8),  MTK_SDW_DP_WIDGET(9),  MTK_SDW_DP_WIDGET(10),
+	MTK_SDW_DP_WIDGET(11), MTK_SDW_DP_WIDGET(12), MTK_SDW_DP_WIDGET(13),
+	MTK_SDW_DP_WIDGET(14), MTK_SDW_DP_WIDGET(15),
+};
+
+/*
+ * Playback edge: PDIn -> PDIn Demux -> DPx (active when demux selects "DPx").
+ */
+#define MTK_SDW_PLAYBACK_DEMUX_OUT(pdi, dp) \
+	{ "DP" #dp, "DP" #dp, "PDI" #pdi " Demux" }
+#define MTK_SDW_PLAYBACK_PDI_LINK(pdi) \
+	{ "PDI" #pdi " Demux", NULL, "PDI" #pdi }
+
+/* Capture edge: DPx -> PDIn Mux -> PDIn (active when mux selects "DPx"). */
+#define MTK_SDW_CAPTURE_MUX_IN(pdi, dp) \
+	{ "PDI" #pdi " Mux", "DP" #dp, "DP" #dp }
+#define MTK_SDW_CAPTURE_PDI_LINK(pdi) \
+	{ "PDI" #pdi, NULL, "PDI" #pdi " Mux" }
+
+static const struct snd_soc_dapm_route mtk_sdw_dapm_routes[] = {
+	/* Playback: PDI2..PDI6 -> DP2..DP6 */
+	MTK_SDW_PLAYBACK_PDI_LINK(2),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(2, 2), MTK_SDW_PLAYBACK_DEMUX_OUT(2, 3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(2, 4), MTK_SDW_PLAYBACK_DEMUX_OUT(2, 5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(2, 6),
+	MTK_SDW_PLAYBACK_PDI_LINK(3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(3, 2), MTK_SDW_PLAYBACK_DEMUX_OUT(3, 3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(3, 4), MTK_SDW_PLAYBACK_DEMUX_OUT(3, 5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(3, 6),
+	MTK_SDW_PLAYBACK_PDI_LINK(4),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(4, 2), MTK_SDW_PLAYBACK_DEMUX_OUT(4, 3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(4, 4), MTK_SDW_PLAYBACK_DEMUX_OUT(4, 5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(4, 6),
+	MTK_SDW_PLAYBACK_PDI_LINK(5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(5, 2), MTK_SDW_PLAYBACK_DEMUX_OUT(5, 3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(5, 4), MTK_SDW_PLAYBACK_DEMUX_OUT(5, 5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(5, 6),
+	MTK_SDW_PLAYBACK_PDI_LINK(6),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(6, 2), MTK_SDW_PLAYBACK_DEMUX_OUT(6, 3),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(6, 4), MTK_SDW_PLAYBACK_DEMUX_OUT(6, 5),
+	MTK_SDW_PLAYBACK_DEMUX_OUT(6, 6),
+	/* Capture: DP7..DP15 -> PDI7..PDI15 */
+	MTK_SDW_CAPTURE_MUX_IN(7, 7), MTK_SDW_CAPTURE_MUX_IN(7, 8),
+	MTK_SDW_CAPTURE_MUX_IN(7, 9), MTK_SDW_CAPTURE_MUX_IN(7, 10),
+	MTK_SDW_CAPTURE_MUX_IN(7, 11), MTK_SDW_CAPTURE_MUX_IN(7, 12),
+	MTK_SDW_CAPTURE_MUX_IN(7, 13), MTK_SDW_CAPTURE_MUX_IN(7, 14),
+	MTK_SDW_CAPTURE_MUX_IN(7, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(7),
+	MTK_SDW_CAPTURE_MUX_IN(8, 7), MTK_SDW_CAPTURE_MUX_IN(8, 8),
+	MTK_SDW_CAPTURE_MUX_IN(8, 9), MTK_SDW_CAPTURE_MUX_IN(8, 10),
+	MTK_SDW_CAPTURE_MUX_IN(8, 11), MTK_SDW_CAPTURE_MUX_IN(8, 12),
+	MTK_SDW_CAPTURE_MUX_IN(8, 13), MTK_SDW_CAPTURE_MUX_IN(8, 14),
+	MTK_SDW_CAPTURE_MUX_IN(8, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(8),
+	MTK_SDW_CAPTURE_MUX_IN(9, 7), MTK_SDW_CAPTURE_MUX_IN(9, 8),
+	MTK_SDW_CAPTURE_MUX_IN(9, 9), MTK_SDW_CAPTURE_MUX_IN(9, 10),
+	MTK_SDW_CAPTURE_MUX_IN(9, 11), MTK_SDW_CAPTURE_MUX_IN(9, 12),
+	MTK_SDW_CAPTURE_MUX_IN(9, 13), MTK_SDW_CAPTURE_MUX_IN(9, 14),
+	MTK_SDW_CAPTURE_MUX_IN(9, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(9),
+	MTK_SDW_CAPTURE_MUX_IN(10, 7), MTK_SDW_CAPTURE_MUX_IN(10, 8),
+	MTK_SDW_CAPTURE_MUX_IN(10, 9), MTK_SDW_CAPTURE_MUX_IN(10, 10),
+	MTK_SDW_CAPTURE_MUX_IN(10, 11), MTK_SDW_CAPTURE_MUX_IN(10, 12),
+	MTK_SDW_CAPTURE_MUX_IN(10, 13), MTK_SDW_CAPTURE_MUX_IN(10, 14),
+	MTK_SDW_CAPTURE_MUX_IN(10, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(10),
+	MTK_SDW_CAPTURE_MUX_IN(11, 7), MTK_SDW_CAPTURE_MUX_IN(11, 8),
+	MTK_SDW_CAPTURE_MUX_IN(11, 9), MTK_SDW_CAPTURE_MUX_IN(11, 10),
+	MTK_SDW_CAPTURE_MUX_IN(11, 11), MTK_SDW_CAPTURE_MUX_IN(11, 12),
+	MTK_SDW_CAPTURE_MUX_IN(11, 13), MTK_SDW_CAPTURE_MUX_IN(11, 14),
+	MTK_SDW_CAPTURE_MUX_IN(11, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(11),
+	MTK_SDW_CAPTURE_MUX_IN(12, 7), MTK_SDW_CAPTURE_MUX_IN(12, 8),
+	MTK_SDW_CAPTURE_MUX_IN(12, 9), MTK_SDW_CAPTURE_MUX_IN(12, 10),
+	MTK_SDW_CAPTURE_MUX_IN(12, 11), MTK_SDW_CAPTURE_MUX_IN(12, 12),
+	MTK_SDW_CAPTURE_MUX_IN(12, 13), MTK_SDW_CAPTURE_MUX_IN(12, 14),
+	MTK_SDW_CAPTURE_MUX_IN(12, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(12),
+	MTK_SDW_CAPTURE_MUX_IN(13, 7), MTK_SDW_CAPTURE_MUX_IN(13, 8),
+	MTK_SDW_CAPTURE_MUX_IN(13, 9), MTK_SDW_CAPTURE_MUX_IN(13, 10),
+	MTK_SDW_CAPTURE_MUX_IN(13, 11), MTK_SDW_CAPTURE_MUX_IN(13, 12),
+	MTK_SDW_CAPTURE_MUX_IN(13, 13), MTK_SDW_CAPTURE_MUX_IN(13, 14),
+	MTK_SDW_CAPTURE_MUX_IN(13, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(13),
+	MTK_SDW_CAPTURE_MUX_IN(14, 7), MTK_SDW_CAPTURE_MUX_IN(14, 8),
+	MTK_SDW_CAPTURE_MUX_IN(14, 9), MTK_SDW_CAPTURE_MUX_IN(14, 10),
+	MTK_SDW_CAPTURE_MUX_IN(14, 11), MTK_SDW_CAPTURE_MUX_IN(14, 12),
+	MTK_SDW_CAPTURE_MUX_IN(14, 13), MTK_SDW_CAPTURE_MUX_IN(14, 14),
+	MTK_SDW_CAPTURE_MUX_IN(14, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(14),
+	MTK_SDW_CAPTURE_MUX_IN(15, 7), MTK_SDW_CAPTURE_MUX_IN(15, 8),
+	MTK_SDW_CAPTURE_MUX_IN(15, 9), MTK_SDW_CAPTURE_MUX_IN(15, 10),
+	MTK_SDW_CAPTURE_MUX_IN(15, 11), MTK_SDW_CAPTURE_MUX_IN(15, 12),
+	MTK_SDW_CAPTURE_MUX_IN(15, 13), MTK_SDW_CAPTURE_MUX_IN(15, 14),
+	MTK_SDW_CAPTURE_MUX_IN(15, 15),
+	MTK_SDW_CAPTURE_PDI_LINK(15),
+};
+
+static int mtk_sdw_add_dai_routes(struct snd_soc_component *comp)
+{
+	struct mtk_sdw *mst = snd_soc_component_get_drvdata(comp);
+	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(comp);
+	int i, p, ret;
+
+	for (i = 0; i < mst->num_links; i++) {
+		struct mtk_sdw_link *link = &mst->links[i];
+		int offset;
+
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+
+		offset = 0;
+		for (p = 0; p < link->src_num; p++, offset++) {
+			char dai[32], dp[8];
+			struct snd_soc_dapm_route r = { dai, NULL, dp };
+
+			snprintf(dai, sizeof(dai), "SDW%d_Playback%u",
+				 link->ip_idx, offset);
+			snprintf(dp, sizeof(dp), "DP%u", link->src_base + p);
+			ret = snd_soc_dapm_add_routes(dapm, &r, 1);
+			if (ret)
+				return ret;
+		}
+
+		offset = 0;
+		for (p = 0; p < link->sink_num; p++, offset++) {
+			char dai[32], dp[8];
+			struct snd_soc_dapm_route r = { dp, NULL, dai };
+
+			snprintf(dai, sizeof(dai), "SDW%d_Capture%u",
+				 link->ip_idx, offset);
+			snprintf(dp, sizeof(dp), "DP%u", link->sink_base + p);
+			ret = snd_soc_dapm_add_routes(dapm, &r, 1);
+			if (ret)
+				return ret;
+		}
+	}
+
+	return 0;
+}
+
+static int mtk_sdw_component_probe(struct snd_soc_component *comp)
+{
+	return mtk_sdw_add_dai_routes(comp);
+}
+
+static const struct snd_soc_component_driver mtk_sdw_component = {
+	.name             = "mtk-soundwire",
+	.probe            = mtk_sdw_component_probe,
+	.dapm_widgets     = mtk_sdw_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(mtk_sdw_dapm_widgets),
+	.dapm_routes      = mtk_sdw_dapm_routes,
+	.num_dapm_routes  = ARRAY_SIZE(mtk_sdw_dapm_routes),
+};
+
+static int mtk_sdw_init_dai(struct mtk_sdw *mst, struct snd_soc_dai_driver *drv,
+			    int idx, struct mtk_sdw_link *link,
+			    unsigned int port, int offset, bool playback)
+{
+	struct snd_soc_pcm_stream *stream;
+
+	drv->id   = idx;
+	drv->ops  = &mtk_sdw_dai_ops;
+
+	if (playback) {
+		drv->name = devm_kasprintf(mst->dev, GFP_KERNEL,
+					   "SDW%d_Playback%u",
+					   link->ip_idx, offset);
+		if (!drv->name)
+			return -ENOMEM;
+
+		stream = &drv->playback;
+	} else {
+		drv->name = devm_kasprintf(mst->dev, GFP_KERNEL,
+					   "SDW%d_Capture%u",
+					   link->ip_idx, offset);
+		if (!drv->name)
+			return -ENOMEM;
+
+		stream = &drv->capture;
+	}
+
+	stream->channels_min = 1;
+	stream->channels_max = 8;
+	stream->rates = SNDRV_PCM_RATE_8000_384000;
+	stream->formats = SNDRV_PCM_FMTBIT_S16_LE |
+			  SNDRV_PCM_FMTBIT_S24_LE |
+			  SNDRV_PCM_FMTBIT_S32_LE;
+
+	stream->stream_name = drv->name;
+
+	mst->dais[idx].link      = link;
+	mst->dais[idx].port_num  = port;
+
+	return 0;
+}
+
+static int mtk_sdw_register_dais(struct mtk_sdw *mst)
+{
+	struct snd_soc_dai_driver *drvs;
+	struct device *dev = mst->dev;
+	int i, p, idx = 0, num = 0, ret;
+
+	for (i = 0; i < mst->num_links; i++) {
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+		num += mst->links[i].src_num + mst->links[i].sink_num;
+	}
+	if (!num)
+		return dev_err_probe(dev, -EINVAL, "no data ports allocated\n");
+
+	mst->dais = devm_kcalloc(dev, num, sizeof(*mst->dais), GFP_KERNEL);
+	if (!mst->dais)
+		return -ENOMEM;
+
+	drvs      = devm_kcalloc(dev, num, sizeof(*drvs), GFP_KERNEL);
+	if (!drvs)
+		return -ENOMEM;
+
+	for (i = 0; i < mst->num_links; i++) {
+		struct mtk_sdw_link *link = &mst->links[i];
+		int offset;
+
+		if (!mtk_sdw_link_enabled(mst, i))
+			continue;
+
+		offset = 0;
+		/* Source ports -> playback DAIs */
+		for (p = 0; p < link->src_num; p++, idx++, offset++) {
+			ret = mtk_sdw_init_dai(mst, &drvs[idx], idx, link,
+					       link->src_base + p, offset,
+					       true);
+			if (ret)
+				return ret;
+		}
+
+		offset = 0;
+		/* Sink ports -> capture DAIs */
+		for (p = 0; p < link->sink_num; p++, idx++, offset++) {
+			ret = mtk_sdw_init_dai(mst, &drvs[idx], idx, link,
+					       link->sink_base + p, offset,
+					       false);
+			if (ret)
+				return ret;
+		}
+	}
+	mst->num_dais = num;
+
+	return devm_snd_soc_register_component(dev, &mtk_sdw_component, drvs,
+					       num);
+}
+
 /* =======================================================================
  * Per-IP bring-up
  * =======================================================================
-- 
2.45.2


