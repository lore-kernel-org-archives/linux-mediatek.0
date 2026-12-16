Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF327606A337
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QfzZfWUx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KP6eqwZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jsV2qXyHVE84KLjErAGhNWUO+q6DcNIYsyJss/ZTm84=; b=QfzZfWUxkKFvo3tBeqF8V2+lom
	0wGqawI8gB+mY4/Lm+EIDRSGagu7NnLqWJAtrlZyc3G8KTwTh/rSkAOopIlKaS+e2Da83Ckek0cIs
	pw89t/d5euM4zQxA5jxuxiHxXPvLDemE9+uYx6V0h8iHNBCd+vciH+P7/Zmxn0AQoB9VfjlCnm7+z
	qpnyY9CmYKao2JP2r0oeJVxyRtFf0Hm/NYpqA8dlvcMZijJ11E3ce3gxLolTFIkRyS0DNZnx8hP7w
	JlOSWaTVX5kiEc0OCZzQi7bySBMf44E4q+QFtr75bUcJwWbEQ6aNKjCPOeNMSUXJ/IYM14tmrtxi6
	6j3qp4/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrU0-0000000EHp8-2AKB;
	Wed, 16 Dec 2026 16:04:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSs-0000000EGlb-22tO;
	Wed, 16 Dec 2026 16:02:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 401D442E89;
	Wed, 16 Dec 2026 16:02:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436970;
	b=Cnblhg08IJjtyxlEHap36Qoay0kmkUSTbp5nvPIwX2sJj8WVgolBch1gNFqP9ZeImubE
	 /v9rB/gu2GMBIlpc8GVPX0kXF6YUhVFWZOGauF4jFoWJw2gVzpDs8VH5BfkFqF89AeSlK
	 lsQrxCDLcXULzYyNyqqswIP3N84D/5knXoQ4esU5vPa3lLtBX1ZBXjDIxtjMERw6bQAM/
	 3GTEm0GxYvakTtxKfLkSHvzHVDhxOu2SL2VzmsurLdcigTBjkT5CVPhVrlXfb7CFN3nYo
	 4nL4Sy7A7/ZfeBmYBp7tEYlJTS69JH8zqBh7EX6AiZlgNkjDLrfu8Yl4DFEwAyQnfmQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436970;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=jsV2qXyHVE84KLjErAGhNWUO+q6DcNIYsyJss/ZTm84=;
	b=QVIaW7jtkIIZH5tEUy6PFvEUQFqTxvIpIVq4d7GZBh0kInWf8r86khtX7WVFMheUNDXJ
	 K22Bxkofwz9wwVK8C44bPkDDzOtxCVrkJAl1jrWPBRUEl8P3ApXNcfet2DReb1eiQcdvZ
	 0a8dIGNjZOAkfun3P1LxBosi7sLbSMOrlj2PWhnboz9hxWwTz1V/jjass5jNqVUcT9ZYj
	 fqStvI/u2u4raN/GM+RT66t9UvI7Gh8e+7xxXnjvr+a+Ygss6dFQlOm59cp905oKTLi5b
	 1HhZdQ6I7Ln/iBUwJ/grYMQ8Cxt4LxsvF3ASBnH0f32WWyyQkaqZUKOU+lxO/GvPo2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1DD1F01571;
	Wed, 16 Dec 2026 16:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436970;
	bh=jsV2qXyHVE84KLjErAGhNWUO+q6DcNIYsyJss/ZTm84=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KP6eqwZCPJbyWzgVod0KvFVvAVc3QeHQToSv4tmEe0zTj0gGl1bPU2vbZIH/91iDI
	 NXyH6bpFjoZRUtoWlheUotLYbJ+uESJFei7xM69KfpxgBd+x/X/LFma4HQt/zSAQuj
	 ESLdNN0NfDsrq5j+eDmVYFf4cmBODQONApU2sowm2nCMa2Sjt63p3pPZsK80XhL67h
	 7wAJZKgwG4Jot0sHtI0nplPEaShb3LKLUqU5jCvx8GnbKFmDfsZoGDPcw721Q+iYc7
	 PPEbYjJc9uxeVmFaT/JxRy5fLijhera7gOd+dDo0BNG+/+eiLKruaEDf+MaPF9T8qY
	 wbhWJhnEP+6ag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AA52F547E7;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:50 +0530
Subject: [PATCH v2 10/14] ASoC: mediatek: mt8192: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-aries-audio-v2-10-1bfa21fab238@yahoo.com>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=12480;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=4PsKh9Ocz8wdztlSo6IEF3BJ1lnFKX/kSFIr7ZVC8h0=;
 b=5SGp31nKC+afnesW6rK2fj6vP3CF3TldNUTwkwBXegrylg8GsE/gzJwm//MbhsK+uoVFIrZ2z
 0H2DpLmqeeQCkSvcMf7ZeVJERIAqwXR5kbNUFEdmVyT9oVgHGrr5rNw
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the AFE of the MT6983 (Dimensity 9000), with its own regmap and its
enhanced TDM output.

The ADDA uplink of the MT6983 takes the MTKAIF v4 receiver rather than
the MT8192 one: configure it for protocol 3, 48 kHz and four channels,
and don't sync on the second data line, which boards may not connect.

DDR capture doesn't work yet on this SoC: give VUL12 its buffer from the
audio SRAM when the board provides one.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-common.h |  4 ++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 79 ++++++++++++++++++++++++++-
 sound/soc/mediatek/mt8192/mt8192-dai-adda.c   | 65 +++++++++++++++++++---
 sound/soc/mediatek/mt8192/mt8192-reg.h        |  4 ++
 4 files changed, 143 insertions(+), 9 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index 8e045f0f0565..f850db2814f1 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
@@ -135,6 +135,7 @@ struct clk;
  * @has_audiosys_reset: the AFE has an "audiosys" reset
  * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
  * @has_etdm: the AFE has the enhanced TDM interfaces (MT6983)
+ * @mtkaif_v4: the ADDA uplink takes the MTKAIF v4 receiver (MT6983)
  * @own_regmap: the AFE has its own MMIO regmap, not the one of its parent
  */
 struct mt8192_afe_data {
@@ -143,6 +144,7 @@ struct mt8192_afe_data {
 	bool has_audiosys_reset;
 	bool has_infra_dcm;
 	bool has_etdm;
+	bool mtkaif_v4;
 	bool own_regmap;
 };
 
@@ -166,6 +168,8 @@ struct mt8192_afe_private {
 	int mtkaif_phase_cycle[4];
 	int mtkaif_calibration_num_phase;
 	int mtkaif_dmic;
+	/* users of the MTKAIF v4 receiver, under the DAPM mutex */
+	int mtkaif_v4_users;
 	int mtkaif_dmic_ch34;
 	int mtkaif_adda6_only;
 
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index 0be3bbf10ab0..93002db8c68a 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -8,6 +8,7 @@
 
 #include <linux/delay.h>
 #include <linux/dma-mapping.h>
+#include <linux/genalloc.h>
 #include <linux/module.h>
 #include <linux/mfd/syscon.h>
 #include <linux/of.h>
@@ -16,6 +17,7 @@
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/reset.h>
+#include <linux/sizes.h>
 #include <sound/soc.h>
 
 #include "../common/mtk-afe-fe-dai.h"
@@ -1984,6 +1986,9 @@ static bool mt8192_is_volatile_reg(struct device *dev, unsigned int reg)
 	case AFE_APLL1_TUNER_CFG:	/* [20:31] is monitor */
 	case AFE_APLL2_TUNER_CFG:	/* [20:31] is monitor */
 	case AFE_DAC_CON0:
+	case AFE_AGENT_ON:
+	case AFE_AGENT_ON_SET:
+	case AFE_AGENT_ON_CLR:
 	case AFE_IRQ_MCU_CON0:
 	case AFE_IRQ_MCU_EN:
 		return true;
@@ -2161,6 +2166,14 @@ static const dai_register_cb dai_register_cbs[] = {
 	mt8192_dai_memif_register,
 };
 
+static const struct mt8192_afe_data mt6983_afe_data = {
+	.memif_enable_reg = AFE_AGENT_ON,
+	.max_register = AFE_AGENT_ON_CLR,
+	.has_etdm = true,
+	.mtkaif_v4 = true,
+	.own_regmap = true,
+};
+
 static const struct mt8192_afe_data mt8192_afe_data = {
 	.memif_enable_reg = AFE_DAC_CON0,
 	.max_register = AFE_MAX_REGISTER,
@@ -2168,11 +2181,58 @@ static const struct mt8192_afe_data mt8192_afe_data = {
 	.has_infra_dcm = true,
 };
 
+#define MT6983_VUL12_SRAM_BYTES	SZ_32K
+
+static int mt6983_afe_pcm_new(struct snd_soc_component *component,
+			      struct snd_soc_pcm_runtime *rtd)
+{
+	struct mtk_base_afe *afe = snd_soc_component_get_drvdata(component);
+	struct snd_pcm_substream *capture = rtd->pcm->streams[SNDRV_PCM_STREAM_CAPTURE].substream;
+	int ret;
+
+	if (!capture || snd_soc_rtd_to_cpu(rtd, 0)->id != MT8192_MEMIF_VUL12)
+		return mtk_afe_pcm_new(component, rtd);
+
+	/*
+	 * VUL12 needs audio SRAM until DDR capture is available. Use a fixed
+	 * buffer so that it can't be reallocated, and refuse the DDR fallback
+	 * of the SRAM allocator, which the memory interface can't use.
+	 */
+	ret = snd_pcm_set_fixed_buffer(capture, SNDRV_DMA_TYPE_DEV_IRAM, afe->dev,
+				       MT6983_VUL12_SRAM_BYTES);
+	if (ret)
+		return ret;
+
+	if (capture->dma_buffer.dev.type != SNDRV_DMA_TYPE_DEV_IRAM) {
+		dev_err(afe->dev, "No audio SRAM for the VUL12 buffer\n");
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+/*
+ * The common hw_params only clears the bytes in use, but mmap() exposes the
+ * whole pages of the SRAM buffer, which other SRAM users may have written.
+ */
+static int mt6983_afe_hw_params(struct snd_soc_component *component,
+				struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params)
+{
+	struct snd_dma_buffer *dmab = snd_pcm_get_dma_buf(substream);
+
+	if (dmab && dmab->dev.type == SNDRV_DMA_TYPE_DEV_IRAM)
+		memset_io((void __force __iomem *)dmab->area, 0, dmab->bytes);
+
+	return 0;
+}
+
 static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 {
 	struct mtk_base_afe *afe;
 	struct mt8192_afe_private *afe_priv;
 	struct mtk_base_memif_data *memifs;
+	const struct snd_soc_component_driver *platform = &mtk_afe_pcm_platform;
 	struct regmap_config regmap_config;
 	struct device *dev = &pdev->dev;
 	struct reset_control *rstc;
@@ -2197,6 +2257,11 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 
 	afe->dev = dev;
 
+	/* Check the SRAM pool before any hardware set up, as it may defer */
+	if (afe_priv->data->has_etdm && of_property_present(dev->of_node, "iram") &&
+	    !of_gen_pool_get(dev->of_node, "iram", 0))
+		return -EPROBE_DEFER;
+
 	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret) {
 		dev_info(dev, "no reserved memory found, pre-allocating buffers instead\n");
@@ -2362,9 +2427,20 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	afe->runtime_resume = mt8192_afe_runtime_resume;
 	afe->runtime_suspend = mt8192_afe_runtime_suspend;
 
+	if (afe_priv->data->has_etdm && of_property_present(dev->of_node, "iram")) {
+		struct snd_soc_component_driver *iram_platform;
+
+		iram_platform = devm_kmemdup(dev, platform, sizeof(*platform), GFP_KERNEL);
+		if (!iram_platform)
+			return -ENOMEM;
+		iram_platform->pcm_new = mt6983_afe_pcm_new;
+		iram_platform->hw_params = mt6983_afe_hw_params;
+		platform = iram_platform;
+	}
+
 	/* register platform */
 	ret = devm_snd_soc_register_component(dev,
-					      &mtk_afe_pcm_platform,
+					      platform,
 					      afe->dai_drivers,
 					      afe->num_dai_drivers);
 	if (ret)
@@ -2386,6 +2462,7 @@ static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8192_afe_pcm_dt_match[] = {
+	{ .compatible = "mediatek,mt6983-audio", .data = &mt6983_afe_data },
 	{ .compatible = "mediatek,mt8192-audio", .data = &mt8192_afe_data },
 	{},
 };
diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c b/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
index d4074e9142b5..b1c591dc8fb1 100644
--- a/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
+++ b/sound/soc/mediatek/mt8192/mt8192-dai-adda.c
@@ -38,6 +38,14 @@ enum {
 
 #define SDM_AUTO_RESET_THRESHOLD 0x190000
 
+#define MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0		0x07c4
+#define MT6983_MTKAIF_RX_ADDA_EN			BIT(9)
+#define MT6983_MTKAIF_RX_PROTOCOL3		BIT(11)
+#define MT6983_MTKAIF_RX_48KHZ			(5 << 4)
+#define MT6983_MTKAIF_RX_FOUR_CHANNELS		BIT(1)
+#define MT6983_MTKAIF_RX_EN			BIT(0)
+#define MT6983_MTKAIF_MISO1_SYNC_DISABLE		BIT(15)
+
 /* dai component */
 static const struct snd_kcontrol_new mtk_adda_dl_ch1_mix[] = {
 	SOC_DAPM_SINGLE_AUTODISABLE("DL1_CH1", AFE_CONN3, I_DL1_CH1, 1, 0),
@@ -226,8 +234,8 @@ static int mtk_adda_ul_event(struct snd_soc_dapm_widget *w,
 		if (ret)
 			return ret;
 
-		/* update setting to dmic */
-		if (mtkaif_dmic) {
+		/* update setting to dmic, the MTKAIF v4 receiver has no such mode */
+		if (mtkaif_dmic && !afe_priv->data->mtkaif_v4) {
 			/* mtkaif_rxif_data_mode = 1, dmic */
 			regmap_update_bits(afe->regmap, AFE_ADDA_MTKAIF_RX_CFG0,
 					   0x1, 0x1);
@@ -330,6 +338,8 @@ static int mtk_adda_pad_top_event(struct snd_soc_dapm_widget *w,
 
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
+		if (afe_priv->data->mtkaif_v4)
+			return regmap_write(afe->regmap, AFE_AUD_PAD_TOP, 0xb8);
 		if (afe_priv->mtkaif_protocol == MTKAIF_PROTOCOL_2_CLK_P2)
 			regmap_write(afe->regmap, AFE_AUD_PAD_TOP, 0x38);
 		else
@@ -352,6 +362,36 @@ static int mtk_adda_mtkaif_cfg_event(struct snd_soc_dapm_widget *w,
 	int delay_data;
 	int delay_cycle;
 
+	/*
+	 * Both MTKAIF config widgets share the single MTKAIF v4 receiver, which
+	 * runs while either of them is in use.
+	 */
+	if (afe_priv->data->mtkaif_v4) {
+		unsigned int rx = MT6983_MTKAIF_RX_ADDA_EN | MT6983_MTKAIF_RX_PROTOCOL3 |
+				  MT6983_MTKAIF_RX_48KHZ | MT6983_MTKAIF_RX_FOUR_CHANNELS |
+				  MT6983_MTKAIF_RX_EN;
+		int ret;
+
+		switch (event) {
+		case SND_SOC_DAPM_PRE_PMU:
+			if (afe_priv->mtkaif_v4_users++)
+				return 0;
+			/* Only the first data line is used: don't sync on the second */
+			ret = regmap_set_bits(afe->regmap, AFE_ADDA_MTKAIF_SYNCWORD_CFG,
+					      MT6983_MTKAIF_MISO1_SYNC_DISABLE);
+			if (ret)
+				return ret;
+			return regmap_write(afe->regmap, MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0, rx);
+		case SND_SOC_DAPM_POST_PMD:
+			if (--afe_priv->mtkaif_v4_users)
+				return 0;
+			return regmap_clear_bits(afe->regmap, MT6983_AFE_ADDA_MTKAIFV4_RX_CFG0,
+						 MT6983_MTKAIF_RX_EN);
+		default:
+			return 0;
+		}
+	}
+
 	switch (event) {
 	case SND_SOC_DAPM_PRE_PMU:
 		if (afe_priv->mtkaif_protocol == MTKAIF_PROTOCOL_2_CLK_P2) {
@@ -896,11 +936,11 @@ static const struct snd_soc_dapm_widget mtk_dai_adda_widgets[] = {
 	SND_SOC_DAPM_SUPPLY_S("ADDA_MTKAIF_CFG", SUPPLY_SEQ_ADDA_MTKAIF_CFG,
 			      SND_SOC_NOPM, 0, 0,
 			      mtk_adda_mtkaif_cfg_event,
-			      SND_SOC_DAPM_PRE_PMU),
+			      SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
 	SND_SOC_DAPM_SUPPLY_S("ADDA6_MTKAIF_CFG", SUPPLY_SEQ_ADDA6_MTKAIF_CFG,
 			      SND_SOC_NOPM, 0, 0,
 			      mtk_adda_mtkaif_cfg_event,
-			      SND_SOC_DAPM_PRE_PMU),
+			      SND_SOC_DAPM_PRE_PMU | SND_SOC_DAPM_POST_PMD),
 
 	SND_SOC_DAPM_SUPPLY_S("AP_DMIC_EN", SUPPLY_SEQ_ADDA_AP_DMIC,
 			      AFE_ADDA_UL_SRC_CON0,
@@ -1084,9 +1124,17 @@ static int mtk_dai_adda_hw_params(struct snd_pcm_substream *substream,
 				  struct snd_soc_dai *dai)
 {
 	struct mtk_base_afe *afe = snd_soc_dai_get_drvdata(dai);
+	struct mt8192_afe_private *afe_priv = afe->platform_priv;
 	unsigned int rate = params_rate(params);
 	int id = dai->id;
 
+	/* The MTKAIF v4 receiver is set up for 48 kHz */
+	if (substream->stream == SNDRV_PCM_STREAM_CAPTURE &&
+	    afe_priv->data->mtkaif_v4 && rate != 48000) {
+		dev_err(afe->dev, "Unsupported MTKAIF v4 capture rate %u\n", rate);
+		return -EINVAL;
+	}
+
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		unsigned int dl_src2_con0 = 0;
 		unsigned int dl_src2_con1 = 0;
@@ -1217,10 +1265,11 @@ static int mtk_dai_adda_hw_params(struct snd_pcm_substream *substream,
 					   0x0 << 0);
 
 			/* mtkaif_rxif_data_mode = 0, amic */
-			regmap_update_bits(afe->regmap,
-					   AFE_ADDA_MTKAIF_RX_CFG0,
-					   0x1 << 0,
-					   0x0 << 0);
+			if (!afe_priv->data->mtkaif_v4)
+				regmap_update_bits(afe->regmap,
+						   AFE_ADDA_MTKAIF_RX_CFG0,
+						   0x1 << 0,
+						   0x0 << 0);
 			break;
 		case MT8192_DAI_ADDA_CH34:
 		case MT8192_DAI_AP_DMIC_CH34:
diff --git a/sound/soc/mediatek/mt8192/mt8192-reg.h b/sound/soc/mediatek/mt8192/mt8192-reg.h
index f01fcbb4fd7e..56ffd5cfe065 100644
--- a/sound/soc/mediatek/mt8192/mt8192-reg.h
+++ b/sound/soc/mediatek/mt8192/mt8192-reg.h
@@ -3127,6 +3127,10 @@ enum {
 #define AFE_MAX_REGISTER AFE_SECURE_MASK_TINY_CONN7
 
 /* MT6983 */
+#define AFE_AGENT_ON                                   0x1b00
+#define AFE_AGENT_ON_SET                               0x1b04
+#define AFE_AGENT_ON_CLR                               0x1b08
+
 #define AFE_CONN62                                     0x1410
 #define AFE_CONN63                                     0x1414
 #define AFE_CONN64                                     0x1418

-- 
2.56.1



