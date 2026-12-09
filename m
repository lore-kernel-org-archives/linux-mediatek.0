Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE55D606A31D
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BSsXA3Nl;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnGfF57z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=; b=BSsXA3Nl2pEkhki20+FxpyMs1E
	Mwo+4Yuo3TTRsuvtB6XyLj+77G7nUFmvS+QVAru9TrxKUFtLIy5ICQNi9iUQDiPanMjFOArl8Nar3
	h/4+0+VxlFdlSVZTFfdUKbHV6ukXx7cD/3pXgkhLBth6X9nClIHT2oQRbSmPdHcQkYi5uzZIGEqPW
	W+CwJb+W1k+tngqRzEm7/aFSqNYzRGopbLF+Ab4FRYQqH2oicAu5fmNmcjzskvS/Ayc7Z0fzGq4+m
	vdjNd4wXpLVQSPRla8iCAacDGS2tawPKgERxDwOPleqBajae6pGXnLGkAzWMkg9DGM1v1B5ke4kXW
	UmR2OXHQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDBw-0000000BGNU-1kCb;
	Wed, 09 Dec 2026 08:38:24 +0000
Received: from mail-dl2-x09.google.com ([2607:f8b0:4864:38::9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDBj-0000000BGKV-1BH2
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 08:38:21 +0000
Received: by mail-dl2-x09.google.com with SMTP id a92af1059eb24-1397ad3d891so259244c88.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 00:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805488; x=1797410288; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=HnGfF57zpirjf6PwhDI+QG1GexaxmRzZdcBubM4mM54Kf2spEkPPcRe17ySmI283f8
         /rZW9vYNRP04jkmsYSP4ihY/dkXOc70s6I+pdddTS03890TP1L5INe0CrFkQiXetZwey
         g1dHslit/+yZHO70Op797B7VFvJHFtCgyX2nRzzRFp7N1YalLrvNKniIGkYlJmOmCHeV
         t+POUDSEJy1Q0MbAPMwsVs8cMk/LyWiAOB+nXxxboZ3PSgmyKX0Ox2et4OEoNwK/K4tc
         VIivnnd6HvsbDiRQ1AHh5UZ9VgdVZkzzCIdFeeKGuqkv2SbfElch5CR5ecvvKoaRildN
         CEYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805488; x=1797410288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BBNHaevyQL5uO9Wn+pGXxjOjaWx95cTPMzhdTtDP/CI=;
        b=ZmKkHBqepxdpCsXGz41TXvJ7+yH9zT/XEPCASPfc0/KiEzW1tZ4TxJP2BOGPERwwUL
         YR+QIEA/kvIuNQ7VbeexupHzNVQDgYjuGAZP/P8DvRq6xYaOsuPymnzT3BdzICDEQahy
         0Nean5U/dtu9NRC9Y+P6VmWAe8PKdeztiBhW6zf26f+u1+Vilqk2OzPnEUfDCC9DfkHl
         Prh6THB2Zo/I4dmbNDl2B8rPAuKMj/NptjSX9kvT3lcIzBsvx29j0F3B0mG3Uecuyb0a
         BWBtbRSDwYKuD/sXb3ykPseaPUBRP3GDJEStHpz5PXmcRNDFxKx1o/GrwB7lGUl+aJW1
         Qm+w==
X-Forwarded-Encrypted: i=1; AL+hErE8b7TFutj26mP/kPq+VKI3s4f0BuapN2ZYGNB1jnPQK7HBnBeLiPyiSf8evPstD2n9B19x7jAvJKpGxtq7fw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9VR9yjF3KvTKkBAjQWwPFHrwwSKlRhzV3qww5otDNpMSR0VE7e
	wtCBwCdMjhHJUczaxNEfURFR+ZeKvhQjo4a7i4gBQcDXQhFR+YU9q+2Q
X-Gm-Gg: AZFdTZdNtM1+xdxH35FsOChFIgH00ZtK1epkVkz48hkbo6LPRZjYg2TJAiDdd/uoXAD
	URT4N86L7zUpUK+Uen8/+IyHN8eugpNzTYYYORDHIEC8vbjl5Z3aTL0Wbs+9jYWxtl80lDecshs
	OziXJO/Hgpyp9IV74k9lMLib3yp/AZZreBpTRavfDwif1IxcaKBlgEhgzAiOwd0FYhMESGb5oT8
	oa9vERvedVYT3UNWofaHztU+lOkZX69TbJyJAagpMqUTl+S8YeOd8hBEDJcqV0xvU1iTVjvKmyX
	FaRVD280L3prNITsRlCkm+75q9+Ps5XiqtLGgWzM9Xsxj1E6lZHgVkk8d2uOVTJwoLfyQqlULPl
	crFCIu+Dh67zEYiQNuWBF125sgVZrIk+yD4iGuLnebMg59QcOxhz6bzc/9jDKsfIBrS9niqsyYH
	LvGQPJfmce3vPg5E9+uX3y+hqNkILmkV8qK8e0dIwGUpoo0yIpStA8HUN8DCt53KQbjUPLTq4AI
	fMrkFXOLyGlySTkeyH2i5T6KhK4STH7ZOU3RbB73VkQXbeRVgfWpa0OZHYN/j5eharExf1vtgSs
	87EEOBYMfVBTxJn7bLc3Xrqz3g==
X-Received: by 2002:a05:701b:4582:20b0:15b:afce:62c2 with SMTP id a92af1059eb24-1b5fe8d9535mr1476062c88.41.1796805488358;
        Wed, 09 Dec 2026 00:38:08 -0800 (PST)
Received: from MS-A2.. ([38.103.200.64])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm6233113c88.7.2026.12.09.00.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:38:07 -0800 (PST)
From: liruijian <li.richking@gmail.com>
To: ansuelsmth@gmail.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com
Cc: liruijian <li.richking@gmail.com>,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	phucduc.bui@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] ASoC: airoha: fix DAI node reference leak on an7581-wm8960 probe
Date: Wed,  9 Dec 2026 16:38:01 +0800
Message-ID: <20261209083801.73985-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003811_347046_3E275B26 
X-CRM114-Status: GOOD (  12.38  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The AN7581 machine driver takes references to the platform and codec
DAI nodes during probe. It drops them on probe failure, but keeps both
after a successful probe and never drops them on detach.

Register a devres action after each successful phandle lookup, before
registering the card. The references then remain valid across deferred
binding, and devres drops them after it unregisters the card.

Claude and Codex helped identify the leak, draft the change and its
description, and review the error paths.

Fixes: 272d6e51bc1f ("ASoC: airoha: Add machine driver for Airoha AN7581")
Signed-off-by: liruijian <li.richking@gmail.com>
---
Build-tested the driver object on arm64 with GCC 13.3.0 and W=1
(next-20261207). No hardware test was run.

 sound/soc/mediatek/an7581/an7581-wm8960.c | 30 ++++++++++++++---------
 1 file changed, 19 insertions(+), 11 deletions(-)

diff --git a/sound/soc/mediatek/an7581/an7581-wm8960.c b/sound/soc/mediatek/an7581/an7581-wm8960.c
index 03ea5732563c..3037a70d122c 100644
--- a/sound/soc/mediatek/an7581/an7581-wm8960.c
+++ b/sound/soc/mediatek/an7581/an7581-wm8960.c
@@ -63,6 +63,11 @@ static struct snd_soc_card an7581_wm8960_card = {
 	.num_links = ARRAY_SIZE(an7581_wm8960_dai_links),
 };
 
+static void an7581_wm8960_of_node_put(void *np)
+{
+	of_node_put(np);
+}
+
 static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 {
 	struct device_node *platform_dai_node, *codec_dai_node;
@@ -83,6 +88,12 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev, "Failed to parse platform/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       platform_dai_node);
+		if (ret)
+			return ret;
 	} else {
 		dev_err(&pdev->dev, "Property 'platform' missing or invalid\n");
 		return -EINVAL;
@@ -106,12 +117,16 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 		of_node_put(codec);
 
 		if (!codec_dai_node) {
-			of_node_put(platform_dai_node);
 			dev_err(&pdev->dev, "Failed to parse codec/sound-dai property\n");
 			return -EINVAL;
 		}
+
+		ret = devm_add_action_or_reset(&pdev->dev,
+					       an7581_wm8960_of_node_put,
+					       codec_dai_node);
+		if (ret)
+			return ret;
 	} else {
-		of_node_put(platform_dai_node);
 		dev_err(&pdev->dev, "Property 'codec' missing or invalid\n");
 		return -EINVAL;
 	}
@@ -125,20 +140,13 @@ static int an7581_wm8960_machine_probe(struct platform_device *pdev)
 	ret = snd_soc_of_parse_audio_routing(card, "audio-routing");
 	if (ret) {
 		dev_err(&pdev->dev, "Failed to parse audio-routing: %d\n", ret);
-		goto err_of_node_put;
+		return ret;
 	}
 
 	ret = devm_snd_soc_register_card(&pdev->dev, card);
-	if (ret) {
+	if (ret)
 		dev_err_probe(&pdev->dev, ret, "%s snd_soc_register_card fail\n", __func__);
-		goto err_of_node_put;
-	}
-
-	return 0;
 
-err_of_node_put:
-	of_node_put(platform_dai_node);
-	of_node_put(codec_dai_node);
 	return ret;
 }
 
-- 
2.43.0


