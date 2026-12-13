Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F7B606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KvypODnN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keSK0kYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tqMp8va4aVn5ZhX7kiiOBr3sTCz3PAnE4TNOwpFVrkc=; b=KvypODnN6GlsMS/zLqxu2N9AWJ
	LX8JcmrI0dqNga6wcEfBzL3yyS5IuEoLolwpldTxOlx/Y8tm69XvpuXmQsSuIK2hWPSUnEzIiSds/
	+tLduWdbs2Vh+2DfRwaB30Ohy4rBUHm5qyytkpoQ9nL/srHq3QRJa2gfZXJCcwQtvuiu4gchY7hMt
	tRUxET6KX66ude1cB1EEJbpW0yz6Wa8n2jFzZmrPTnfyyBsecQWUUs6NJKuZPxHWiV2S3/Z+wg8kC
	OS2Y4jpIEyau7ayyqGx66JuC8zndScqtLRNsvZ1aO3G0kdU1rlWTIXB4ZCzAwrS+KAAXOTvURN0RK
	HHBnmKiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf6x-00000004IXs-4Aj5;
	Sun, 13 Dec 2026 08:39:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2p-00000004CHd-0kFN;
	Sun, 13 Dec 2026 08:34:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E82C5450C7;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150898;
	b=Hr/qkv7xD0hr8rgF8Gmvlrg1W+N3qUSTGjxfiSoeBkMlaPxXoh4HzUfwClvYhYswpEgh
	 nUcxiusAyucKmOyr4EDfcuC/ed2BX2yuiFupee24uU7y8tFyvUqm2Rm6/9KJClNcImrfZ
	 Zj5uRVyDGAcvj7xVsuTAz5FUoFfLkWX2eIY5u9gLMi6jzoXPvNN2EN9FB4QBy9sL8l7gP
	 r1lIAAZTVR58f21RIURZPcw8pSZeCE9EbVXLmSeP28ZpMale5HEOjVaSCM9TRYLc80J3i
	 5JCZsUtOrWNo7TB2ngcaaCt9d/PcI0Zm6bW8y3WoBgOswqgRy42k9OpY3GM7sDoa0Bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150898;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tqMp8va4aVn5ZhX7kiiOBr3sTCz3PAnE4TNOwpFVrkc=;
	b=k1V+vMLwlSxM7/BcEDu7zHQZO0bjA4Rt/Q6xoLMbpAjFrOOofEgoJjlgR12ZtK2lSofj
	 qXUA4H5HlwRWrA6YfIeTOeRoVQedI+IrMPfMsbBTGyxGTW72ipBTZDw0Se9v6uE7qKu24
	 5qZAxr5LPkzh/l6AGCUv7HuFqHBSQC18FZOLKrRGn6hCMk3j29CrG72JnaW5PbWk7vLgR
	 VbQYA+dbiVoyrlEIC9ALR7xV3MtR+ES7c0SXdXb4T+QW25/oWP+Vo48TQ45e1l9gS2Lol
	 g3noK5U4bPm7CS88ouI4Wyl8Vwz1pcljc4yDIzCj1lH+LXDbAEt3Q1YNNNvwmEnOdPg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA0291F01D5D;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150898;
	bh=tqMp8va4aVn5ZhX7kiiOBr3sTCz3PAnE4TNOwpFVrkc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=keSK0kYPiFAJkGSGRGsPs6MFIcn39kRK63H8rUxdf93bt5XL1T2U059m5E9Af9E8U
	 nUR0N6+lnE529VwEKzI7gKnujESX39oobqmKsg+jpmo4B4AzKvT2uKTm1j1Im0wOX9
	 g6g2CeD1CyCkGTq+kycx/z65zqKblJ8E88zWnvD79kn5dU1AsBTcA2N0jpE+jwN7zR
	 w562cRoPbRTXQ22IUWCp6yoKcyX3rx6jW2Kxwse58by/y1+lkgkbUa5Ogntij5LWfA
	 Wwhexnx7gFIGgVdW15QGdxQjWmFVx4xUMfTs4GCy9QKOrQ9md4HFLNLRBSvogTvBFB
	 RRCxNIEoITuOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6717A533A9;
	Sun, 13 Dec 2026 08:34:47 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:49 +0530
Subject: [PATCH 05/11] ASoC: mediatek: mt8192: Add SoC specific data
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-audio-v1-5-686258d9d0d8@yahoo.com>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150884; l=6471;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=BBsq4MZSrJIIJzCoX2KEMkuONa40lhfWmavXhxQaFCY=;
 b=x0AKQEIjaoLaQ1eV8OZZEPNvZtAfSztCHT7t6k90kjGIpApHqSXjwez4HdJLRNgdLoyXAGnTv
 dG1el9suiPcD/AxD081loQvPP1uMakFZ6fPOnlnAtBVPou43mt/IJ9p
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 AFE is close to the MT8192 one, but has its memory interface
enable bits in a different register, more registers, no audiosys reset
and no bus DCM control in infracfg.

Add SoC data for these, and use it instead of the MT8192 constants.

No functional change for MT8192.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-clk.c    |  3 +++
 sound/soc/mediatek/mt8192/mt8192-afe-common.h | 15 +++++++++++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 39 ++++++++++++++++++++++-----
 3 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-clk.c b/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
index 583ea4c48332..74dbec46e7aa 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-clk.c
@@ -689,6 +689,9 @@ int mt8192_init_clock(struct mtk_base_afe *afe)
 		return dev_err_probe(afe->dev, PTR_ERR(afe_priv->topckgen),
 				     "Cannot find topckgen controller\n");
 
+	if (!afe_priv->data->has_infra_dcm)
+		return 0;
+
 	afe_priv->infracfg = syscon_regmap_lookup_by_phandle(of_node,
 							     "mediatek,infracfg");
 	if (IS_ERR(afe_priv->infracfg))
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index cd5630f26615..cb22de200276 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
@@ -127,7 +127,22 @@ enum {
 
 struct clk;
 
+/**
+ * struct mt8192_afe_data - SoC specific data
+ * @memif_enable_reg: register holding the memory interface enable bits
+ * @max_register: highest AFE register
+ * @has_audiosys_reset: the AFE has an "audiosys" reset
+ * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
+ */
+struct mt8192_afe_data {
+	unsigned int memif_enable_reg;
+	unsigned int max_register;
+	bool has_audiosys_reset;
+	bool has_infra_dcm;
+};
+
 struct mt8192_afe_private {
+	const struct mt8192_afe_data *data;
 	struct clk **clk;
 	struct regmap *topckgen;
 	struct regmap *apmixedsys;
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index d8d75b0b8bdc..ca955a02005b 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -14,6 +14,7 @@
 #include <linux/of_address.h>
 #include <linux/of_reserved_mem.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <sound/soc.h>
 
@@ -2111,8 +2112,9 @@ static int mt8192_afe_runtime_resume(struct device *dev)
 	}
 
 	/* enable audio sys DCM for power saving */
-	regmap_update_bits(afe_priv->infracfg,
-			   PERI_BUS_DCM_CTRL, 0x1 << 29, 0x1 << 29);
+	if (afe_priv->infracfg)
+		regmap_update_bits(afe_priv->infracfg,
+				   PERI_BUS_DCM_CTRL, 0x1 << 29, 0x1 << 29);
 	regmap_update_bits(afe->regmap, AUDIO_TOP_CON0, 0x1 << 29, 0x1 << 29);
 
 	/* force cpu use 8_24 format when writing 32bit data */
@@ -2159,10 +2161,19 @@ static const dai_register_cb dai_register_cbs[] = {
 	mt8192_dai_memif_register,
 };
 
+static const struct mt8192_afe_data mt8192_afe_data = {
+	.memif_enable_reg = AFE_DAC_CON0,
+	.max_register = AFE_MAX_REGISTER,
+	.has_audiosys_reset = true,
+	.has_infra_dcm = true,
+};
+
 static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 {
 	struct mtk_base_afe *afe;
 	struct mt8192_afe_private *afe_priv;
+	struct mtk_base_memif_data *memifs;
+	struct regmap_config regmap_config;
 	struct device *dev = &pdev->dev;
 	struct reset_control *rstc;
 	int i, ret, irq_id;
@@ -2180,6 +2191,7 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	if (!afe->platform_priv)
 		return -ENOMEM;
 	afe_priv = afe->platform_priv;
+	afe_priv->data = device_get_match_data(dev);
 
 	afe->dev = dev;
 
@@ -2195,7 +2207,10 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return ret;
 
 	/* reset controller to reset audio regs before regmap cache */
-	rstc = devm_reset_control_get_exclusive(dev, "audiosys");
+	if (afe_priv->data->has_audiosys_reset)
+		rstc = devm_reset_control_get_exclusive(dev, "audiosys");
+	else
+		rstc = devm_reset_control_get_optional_exclusive(dev, "audiosys");
 	if (IS_ERR(rstc))
 		return dev_err_probe(dev, PTR_ERR(rstc), "could not get audiosys reset\n");
 
@@ -2208,12 +2223,16 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return ret;
 
 	/* regmap init */
+	regmap_config = mt8192_afe_regmap_config;
+	regmap_config.max_register = afe_priv->data->max_register;
+	regmap_config.num_reg_defaults_raw = afe_priv->data->max_register;
+
 	afe->regmap = syscon_node_to_regmap(dev->parent->of_node);
 	if (IS_ERR(afe->regmap))
 		return dev_err_probe(dev, PTR_ERR(afe->regmap),
 				     "could not get regmap from parent");
 
-	ret = regmap_attach_dev(dev, afe->regmap, &mt8192_afe_regmap_config);
+	ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
 	if (ret)
 		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
 
@@ -2225,7 +2244,7 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to resume device\n");
 	}
 
-	ret = regmap_reinit_cache(afe->regmap, &mt8192_afe_regmap_config);
+	ret = regmap_reinit_cache(afe->regmap, &regmap_config);
 	pm_runtime_put_sync(dev);
 	afe_priv->pm_runtime_bypass_reg_ctl = false;
 
@@ -2241,8 +2260,14 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	if (!afe->memif)
 		return -ENOMEM;
 
+	memifs = devm_kmemdup_array(dev, memif_data, ARRAY_SIZE(memif_data),
+				    sizeof(memif_data[0]), GFP_KERNEL);
+	if (!memifs)
+		return -ENOMEM;
+
 	for (i = 0; i < afe->memif_size; i++) {
-		afe->memif[i].data = &memif_data[i];
+		memifs[i].enable_reg = afe_priv->data->memif_enable_reg;
+		afe->memif[i].data = &memifs[i];
 		afe->memif[i].irq_usage = memif_irq_usage[i];
 		afe->memif[i].const_irq = 1;
 	}
@@ -2317,7 +2342,7 @@ static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id mt8192_afe_pcm_dt_match[] = {
-	{ .compatible = "mediatek,mt8192-audio", },
+	{ .compatible = "mediatek,mt8192-audio", .data = &mt8192_afe_data },
 	{},
 };
 MODULE_DEVICE_TABLE(of, mt8192_afe_pcm_dt_match);

-- 
2.56.1



