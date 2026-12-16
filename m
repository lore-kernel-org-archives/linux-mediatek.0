Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA3F606A324
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 16:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=avPpAFBR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hey5luAo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=; b=avPpAFBRKtFrquEDnSmJt2A2Ym
	eGUDY9foqzsopKple7/Oe/Vh8CUF5qqGKkG9YolaVHhm+4chr+g9hRvanlWyYF7YBL1AKyhjME7EW
	zotk0kI8j9I1O/NSi0NRyX/5HyouCs4N6U/bWbfYaip2fgQkBR81B+kvcdG1s3136f/q9Kdllfy+P
	YfNJRE3Gv6B1kA1xsM/YM7GOkp7fXRzOhRLYPC+/9EB5zD3qWKTaM2mvVcM51kzFRWGlwvRWjXNjk
	GtAoxmUAXdFCmsxRhYHHE/s3Pd1kmJjPHWq0Xwb3K06Cu+utWAq40DOWQecOhn1qRjHj4EtfZgf9e
	BZOj+LXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrTo-0000000EHhK-1ufV;
	Wed, 16 Dec 2026 16:03:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrSq-0000000EGkW-12FR;
	Wed, 16 Dec 2026 16:02:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 053E145EF2;
	Wed, 16 Dec 2026 16:02:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797436967;
	b=YLCaTWkIJCHxaOMK1Bn8k5lCT0CjmsLuorQU2in5vPC4rxMoree75I+DT5je9q7PHmTX
	 lLGpGv7t9D1Rvw+pJqCXfFniR/z5UCaAWW2b2YT+OFy0ZzBRRHfNpvlBvhP7YjRR0poFI
	 0+gwif495QrynabNnNCUMfOu3I/Vb3Y9klBTHqbxcP4nYA8EANNPR3ONkSqWcD0kXkK/x
	 y2YlqQ5t54ZVo/O5Hveraf3HRuhosLAqWfJtWMqEd7VMoWVH9pdiOHlYL/9f/qVt7uHhN
	 ul+oC4i9qFRgG3RYWrnNnn4gdE5giIAI+8vlks8axOrh3AAsWslMXN8L+HMuX+FGd7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436967;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=;
	b=UzW+BVrdbEtx0bJq/6UeDgs8vnE0rBx0tlysamLXPQkZwGTRqBIA922iGART5uBRur/+
	 Kx5L674Ye1ESJdhyEhfnDNuiZm9p4MR22et0sfQCXBmkJWsuShVcO5+ZDWniPsW/Y9Kd1
	 7lyZkdfzU/NProufOeOZWxVz6pJXy9xV3mI5iPB6M7qe1n9vw90qwqvmCsp1JMD/X0ShM
	 rSTs1czxGxtie73NhBrSkHuJNU6/GPT+lB0CGoaBKPJr1gbTDAy6G68jIZO30aiOVw30c
	 9kYI/I6RpQdCN/X84rQIpguax73L9OLKnoiGSUfBqlcCOQBMvtj1nzzc+xmUPHyvLBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B11A91F01567;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436967;
	bh=LEmmQEWaz9ktvJDgCvYVJtCFI/RK0emtzIB4TQnQMcY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hey5luAoZhFytnEkY1KVyAg1evsBtxWV2GBC3RY+D93VHBTCFU0f50IfOcXuRGT51
	 BWDuLrzs9jkEOSU4fnLGk+fXGoT1S3+ra4AkuLiskoIbWd9U9Nhr1Q9fc62zs+VZFv
	 jfVqG0bvVxLgvQig6mqwU4BXm6azxBfJ6wssZ9RKa7R6z8jXmem2TstGeKH1c5DGak
	 GX28Gj7WrknEQX8wpgHHyc9wsw9+dqtOp7pn0UaMk5ZhbyoaaiaLB6JIg6K3evRKZd
	 kMrJJZm5b0ygxxWJPGODhlvIsokqCtUgNGRpCXH/KV3p1B4mzRvxfLCbvO8DvadGD3
	 +BU2KZ7lPoyHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A62B547E0;
	Wed, 16 Dec 2026 16:02:45 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Wed, 16 Dec 2026 21:32:48 +0530
Subject: [PATCH v2 08/14] ASoC: mediatek: mt8192: Allow a private regmap
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-aries-audio-v2-8-1bfa21fab238@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436961; l=4614;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=v7htkxizxiPEfp4a/McfHYuKxa0EwsNQ+RWbccjqvIY=;
 b=cXYZON26ZF6e4MXkQ5fM8FWDZASvLDOBn015+943qgCHvKej//lbK1Tb9Gqe8YEtql1QfAIVm
 T3H8wityw7iA/vAjJ10QVTgRf+CNeSp5X8CE+yMnkp3P3OVK7+ObQ/U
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The AFE shares the syscon regmap of its parent audsys node, and attaches
its register cache to it. On MT6983 the audsys clock gates live in the
same register space and are written through that regmap: with the cache
in cache only mode while the AFE is suspended, the gate writes done
while resuming are swallowed.

Allow the AFE to map the registers and create its own MMIO regmap
instead, once its clocks and power domain are on, since creating it
reads the registers. The AUDIO_TOP_CON registers are updated by the
clock gates too, and aren't cached: go on writing them through the
syscon regmap, whose lock the clock gates take as well.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-common.h |  2 ++
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c    | 37 ++++++++++++++++++++++-----
 sound/soc/mediatek/mt8192/mt8192-dai-tdm.c    |  2 +-
 3 files changed, 34 insertions(+), 7 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-common.h b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
index 8c08ac6a6cab..6ccb739d7f28 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-common.h
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-common.h
@@ -133,12 +133,14 @@ struct clk;
  * @max_register: highest AFE register
  * @has_audiosys_reset: the AFE has an "audiosys" reset
  * @has_infra_dcm: the bus DCM of the AFE is controlled in infracfg
+ * @own_regmap: the AFE has its own MMIO regmap, not the one of its parent
  */
 struct mt8192_afe_data {
 	unsigned int memif_enable_reg;
 	unsigned int max_register;
 	bool has_audiosys_reset;
 	bool has_infra_dcm;
+	bool own_regmap;
 };
 
 struct mt8192_afe_private {
diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index 688d51487c42..02974b47b961 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2239,10 +2239,27 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 	regmap_config.max_register = afe_priv->data->max_register;
 	regmap_config.num_reg_defaults_raw = afe_priv->data->max_register;
 
-	afe->regmap = afe_priv->audsys;
-	ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
-	if (ret)
-		return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+	if (afe_priv->data->own_regmap) {
+		struct resource res;
+
+		/*
+		 * Keep our cache out of the syscon regmap: in cache only mode
+		 * it would swallow the clock gate writes done while resuming.
+		 */
+		ret = of_address_to_resource(dev->parent->of_node, 0, &res);
+		if (ret)
+			return dev_err_probe(dev, ret, "could not get registers\n");
+
+		/* Shared with the syscon, so not requested */
+		afe->base_addr = devm_ioremap(dev, res.start, resource_size(&res));
+		if (!afe->base_addr)
+			return dev_err_probe(dev, -ENOMEM, "could not map registers\n");
+	} else {
+		afe->regmap = afe_priv->audsys;
+		ret = regmap_attach_dev(dev, afe->regmap, &regmap_config);
+		if (ret)
+			return dev_err_probe(dev, ret, "regmap_attach_dev fail\n");
+	}
 
 	/* enable clock for regcache get default value from hw */
 	afe_priv->pm_runtime_bypass_reg_ctl = true;
@@ -2252,12 +2269,20 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "failed to resume device\n");
 	}
 
-	ret = regmap_reinit_cache(afe->regmap, &regmap_config);
+	if (afe_priv->data->own_regmap) {
+		afe->regmap = devm_regmap_init_mmio(dev, afe->base_addr,
+						    &regmap_config);
+		ret = PTR_ERR_OR_ZERO(afe->regmap);
+		if (ret)
+			afe->regmap = NULL;
+	} else {
+		ret = regmap_reinit_cache(afe->regmap, &regmap_config);
+	}
 	pm_runtime_put_sync(dev);
 	afe_priv->pm_runtime_bypass_reg_ctl = false;
 
 	if (ret)
-		return dev_err_probe(dev, ret, "regmap_reinit_cache fail\n");
+		return dev_err_probe(dev, ret, "regmap init fail\n");
 
 	regcache_cache_only(afe->regmap, true);
 	regcache_mark_dirty(afe->regmap);
diff --git a/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c b/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
index 8867389b2f7f..9a9e8c1137c8 100644
--- a/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-dai-tdm.c
@@ -563,7 +563,7 @@ static int mtk_dai_tdm_hw_params(struct snd_pcm_substream *substream,
 
 	/* set tdm */
 	if (tdm_priv->bck_invert)
-		regmap_update_bits(afe->regmap, AUDIO_TOP_CON3,
+		regmap_update_bits(afe_priv->audsys, AUDIO_TOP_CON3,
 				   BCK_INVERSE_MASK_SFT,
 				   0x1 << BCK_INVERSE_SFT);
 

-- 
2.56.1



