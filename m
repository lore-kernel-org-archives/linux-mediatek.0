Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53F8606A685
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 00:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HWWKbcOF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIVuhvoO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CulksPKCcNNdDRQoMCRnKB5OkUtGIMKi7SFHNPvswLQ=; b=HWWKbcOFNYcNgiEhTt/kmqCcT5
	9Qn52ceEBau5VLKhayNxXiJZ8MmVJEuFp4HLYF6o7ID/oi9iRZLo/g2+Ec5E2LHNjzg53Jwumhow3
	dX9NMkANm3sRYBz5TItjTuGndRXyiDULQ7G+Xx8xF5THMAj3HdqCBUOyvzqQmjDXYlj1SMOaI7LoG
	b7Wuk6VXuh/iW5SnV9hus4YmQXszipFK0h9lT8ymcpnaM7r/bqs8Y5OMcbi1iPxJmHb8N+mRdAABV
	oXF7EgeRCuF9DsbwyWOgvhxH3XjRDIO1i3VJrwMJPegzj3s5MJa6mpy7WAJkIPnEg0GNlpA16Hitz
	uwIW1ozg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihwy-00000004qbM-0HiM;
	Wed, 30 Dec 2026 00:53:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xihww-00000004qb2-0QKg;
	Wed, 30 Dec 2026 00:53:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 936E943D1B;
	Wed, 30 Dec 2026 00:53:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798592033;
	b=cCaglwFbKGuIP7jKEiHSL3ZOWhCp5cRdMdonG0srU6IR2ORUac4AWs15/dT6wRJobeEf
	 Tnnm2/sO59EKtrMhCT+Lm+hIzX/T78gleG2s4zifImPKHq0KhEryTwqBed5aL+SE7jPzs
	 zvCbqsA+c8r4QwifL+zdGX2Er0sLLkv5BxU03vHQ3u1MB1u/2s2wEG/5+r7aieXk+B4Dq
	 s20xetHGjtjF/hAH1Adnu7CPwJx4Ib+3w7AVoFa2PmSS1uTrK5DifQjXf96M2BYXveBwN
	 FdjIzVP09f9QJEdbuHMfquOPedFGgwa1EuS3Wj9cB2OX3yr+iLj3/APDFxtxWPTGUcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798592033;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CulksPKCcNNdDRQoMCRnKB5OkUtGIMKi7SFHNPvswLQ=;
	b=fO0mLTKZ6G0opclwz32nHci6xPBt++QVfuCZ7Bt+kIqQnnbybLJg+WE1z6ZE1Q23JJ36
	 LkCDtMHKRDwca2ajo1ctN0kzwhak7uLcev93k9ICn//iO/TNpGIV8UaCBOZN5IJFND9AA
	 kiJNMboBN9s+KX3TIQ57S9bzdRuDMTGRPy4aAa5pyoN/r/GF1yqRSXzE/CD6zhFI0G8TC
	 0ha7WspiXv8gLLzH4sQ83mUv3pEAetmAs/uvucCB221ENbW1fRUvAkNlXkeFBBet0ONog
	 irHSbQIYoGLHYX9DODaxcLTwBG1QkKuaQlznuRLzrqWGWVrM1gM+umepr3ttxM8JXyQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04DC91F000D9;
	Wed, 30 Dec 2026 00:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798592033;
	bh=CulksPKCcNNdDRQoMCRnKB5OkUtGIMKi7SFHNPvswLQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=AIVuhvoOcFGlmE9ucRlPapmnDi4ueqUSLZZiibRyILNnirPYIjsWi+lOMsmsTM3Bq
	 xn70v6G2ARDHOPVY5AfTwU7uAot7T5aQEri/nqrAcNzHYL9QjGYCGD28e0mmkNk0It
	 oKhOEee77qOqUkVhVyFwj2ddbtvoX/USyM2lOku1o4+q49EpZeCKv7bBzAfBQIkuy/
	 ew8xB0jvMPMP5Tf+DLKdsfgd/MXfCXINi1g58Zj6An4CGZgbk+9PYSukyu58dmHUuc
	 HCaeQcPyPHv8AIQTewy7i6IZhPBEQ9fnlk6Gs9vt2zinhDFd0CfKxNdOJYdWi45Agx
	 +STpqIdsIKkwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 584755892E;
	Wed, 30 Dec 2026 00:53:52 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Wed, 30 Dec 2026 11:53:20 +1100
Subject: [PATCH] ASoC: mediatek: mt8196-nau8825: drop unused
 Ext_Speaker_Amp switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-upstream-mt8196-nau8825-ext-spk-amp-v1-1-e807617363b8@retsim.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ7CIBBA0as0s3YSoLGlXsV0gXTU0YCEAdOk6
 d1FXb7N/xsIZSaBU7dBpjcLv2KDPnTg7y7eCHlpBqPMoE2vsCYpmVzAUKyeBoyuWmuOSGtBSU9
 0IaHtHSk7jhP5BVopZbry+ruc57+lXh7kyzcN+/4BEQe9NIcAAAA=
X-Change-ID: 20261230-upstream-mt8196-nau8825-ext-spk-amp-83ae08779ecd
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Darren Ye <darren.ye@mediatek.com>, 
 Cyril Chao <Cyril.Chao@mediatek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798592031; l=2753;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=snJxED3P9N2FCu98dTSPY+pwniHEaDvIpNcq6gBlEcE=;
 b=pIbJr5/Lz0y6jN5wxW48oTR5/QFPvd987uoilhm9gC0bKluBUrWycr1OdGZGK1Vqg0uLc4rIt
 4027HDYRmyjDVGdR5pEovf3uYyO+T3Vf0gORBk5wHHDbd0dB6yAtQoC
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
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
Reply-To: lewis@retsim.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lewis Lakerink <lewis@retsim.com>

The card adds a DAPM pin switch for "Ext_Speaker_Amp", but nothing
creates a widget with that name, so writing to the switch fails with
-EINVAL. This shows up at boot when alsactl restores the saved mixer
state:

  mt8196-nau8825 mt8196-sound: ASoC: DAPM unknown pin Ext_Speaker_Amp

Drop the switch, since it can't do anything without the widget.

Fixes: de764b0d1838 ("ASoC: mediatek: mt8196: add machine driver with nau8825")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
I ran into this on a Lenovo Chromebook Plus 14 (google,navi-sku5,
MT8196) running v7.4 with the cabochon/linux rauru-7.3 patches. The
error was logged on each boot, and it went away once I dropped the
switch as part of a larger local change to this driver. There's no
MT8196 device tree in mainline yet, so I've only compile-tested this
exact patch on plain v7.4.

I used an AI coding assistant to find the unused switch, write the patch
and draft the commit message and these notes (see
Documentation/process/generated-content.rst). I've reviewed it myself.
---
 sound/soc/mediatek/mt8196/mt8196-nau8825.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/sound/soc/mediatek/mt8196/mt8196-nau8825.c b/sound/soc/mediatek/mt8196/mt8196-nau8825.c
index dae62d684f..0b43c49b3b 100644
--- a/sound/soc/mediatek/mt8196/mt8196-nau8825.c
+++ b/sound/soc/mediatek/mt8196/mt8196-nau8825.c
@@ -102,8 +102,6 @@ static const struct snd_kcontrol_new mt8196_nau8825_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic"),
 };
 
-#define EXT_SPK_AMP_W_NAME "Ext_Speaker_Amp"
-
 static const struct snd_soc_dapm_widget mt8196_nau8825_card_widgets[] = {
 	/* SOF Uplink */
 	SND_SOC_DAPM_MIXER("SOF_DMA_UL0", SND_SOC_NOPM, 0, 0, NULL, 0),
@@ -130,10 +128,6 @@ static const struct snd_soc_dapm_route mt8196_nau8825_card_routes[] = {
 	{"SOF_DMA_UL2", NULL, "UL2_CH2"},
 };
 
-static const struct snd_kcontrol_new mt8196_nau8825_card_controls[] = {
-	SOC_DAPM_PIN_SWITCH(EXT_SPK_AMP_W_NAME),
-};
-
 /*
  * define mtk_spk_i2s_mck node in dts when need mclk,
  * BE i2s need assign snd_soc_ops = mt8196_nau8825_i2s_ops
@@ -805,8 +799,6 @@ static struct snd_soc_card mt8196_nau8825_soc_card = {
 	.num_dapm_widgets = ARRAY_SIZE(mt8196_nau8825_card_widgets),
 	.dapm_routes = mt8196_nau8825_card_routes,
 	.num_dapm_routes = ARRAY_SIZE(mt8196_nau8825_card_routes),
-	.controls = mt8196_nau8825_card_controls,
-	.num_controls = ARRAY_SIZE(mt8196_nau8825_card_controls),
 };
 
 static const struct mtk_soundcard_pdata mt8196_nau8825_card = {

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261230-upstream-mt8196-nau8825-ext-spk-amp-83ae08779ecd

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>



