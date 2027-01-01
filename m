Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB05606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 07:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/YmTVjO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPZgLIi5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=; b=j/YmTVjOpJvdMcswz81idNVGMT
	5IRMogol1hQF9AckX7vrrVKw6kwxFOWWKtX2v45z2tv+XOYfzAE/cMtBtuBdJbKfescvPeEGQt2WH
	ikdD7AHV9Y0AuuVHMUegPaVe/5eN3uQgqZEzX3FzonGn6YJ+9F3McJm8l9gV951vCM6Vvu8G+qYLA
	5Y4bklzXzH9+lslXYHwQoIFMFy9et5ZDvlz251qPxGOPkKU66yQiX99fxtXzkm+uDXYIFOHOjRnAf
	8bAScAYLgOiTbEgu4XgnuuZIAKqkhZZtNJ/96HGd2MneAiA2atVRgqOLB6lNWTowQVVWuLN8/QJEJ
	CSJ5ddzw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWv5-00000000w8g-0HEh;
	Fri, 01 Jan 2027 07:19:23 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjWv3-00000000w8S-3Wei;
	Fri, 01 Jan 2027 07:19:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 53AEE60DC5;
	Fri,  1 Jan 2027 07:19:20 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798787960;
	b=k/kyvxMS9pyobPzR0ikIMmppyOjP9+lyksbr8TdxiBAf/lGRnS9y8aFYrCaKbB6uGtZR
	 XMbq0rXjX04O2sv23T//1/b9tMdznlFaR1IJ++PAVu/laznFEO8sU9eNVyv89ERd9EpdR
	 gs9szTSBgUhIHPKMQIvmAf8ydPWx7dQQ7XZAlXvClkZ8l+cEGSIj+L/XUHqG4jtgOkmcl
	 bqF5K+Pb9XudJZOEJhc8vioRHMhO639gqvz6s7zC1c1dFEtnWkFpdwSsb2ar9rh8HF10R
	 tI0FDhQLVX3RBVyubzg71EUO+O2YUtEx+p5FYGgAbpB7sfNlDGDST94GjBrvR6D6r/w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798787960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=;
	b=h0BLfpzaWkDs5mHvtJSH0GmZIvzGxNdXmivWDBDTFV5O1ifD/2d+7Hhfmf3iBiciyVdy
	 HuobXg//6j0Y7ZYpItkmT0uJZsj3lcjpd4IJ4ICzOJAQfZFMyIaI2PF26vxMh3go8cOM5
	 CuOpxrNhngMP74PDxBjpif6DKGmPY+ZtyV288TMNUqcHQTU+T9f81Cpb2IUu1S8kEt5E/
	 ZMDI0HLVcEA8y8Uj9cZ9j+nQXS6JYDj2d+MxSvYqtUKMzJSzURWt5ozh4rTx5Vmc8CZN1
	 YNiH1Ar9EdXsoltfSt07BPpYvkZPDoZ5qyZFoNok418xJwsJrsclhr5x/PTDsHZhxpQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 88A5F1F000D0;
	Fri,  1 Jan 2027 07:19:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798787960;
	bh=9hzovB43zT9OZAAc7qJo8XFn8uJ2AhyRTQTxK88U8qE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=UPZgLIi5yEcyUpHu916CADvJPN8akk+6/bU71ptZB3ssM2owKjbQ2KtY9c2IqHfqk
	 byM2cvGHfwRtUJLSP9UbizOiirjqtRoBuyzkqw9Pgc+WbchhXfrtuGpx4OK8czHCHe
	 Qv7LrKd6fPg4J6/tVLpi5u5mEj3fzWBX+fZeAobNJLCfJPl8MUf2W5dpxxUgT2oqXM
	 rcrillCfEjUbPh+HuRaKt+6McixPfbDBH+Q6IiftL/PzPt1JoO365SliVQD7Ada897
	 s2k1zUlnMoXB2PzM531ophAzNhReL8zxH/x+aY/rtK0trUb+aD3AwfF79BgXxdw1Hj
	 ftTqd2jgjcP5w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7E9C55001;
	Fri,  1 Jan 2027 07:19:18 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:10 +1100
Subject: [PATCH] ASoC: mediatek: mt8196: Don't disable the AFE clocks twice
 on removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-upstream-mt8196-afe-clks-v1-1-806c2bd8640e@retsim.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CMBBA4auQWTtJSwgUrkJclGGqo/ylU4wJ4
 e5WXX6L9w5QjsIKXXFA5JeorEuGvRRAd7/cGGXMhtKUjbHG4r5piuxnnJOzbY0+MNL0VKR6dG5
 oqQoNQc63yEHev3V//Vv34cGUvj84zw9DqfsufAAAAA==
X-Change-ID: 20270101-upstream-mt8196-afe-clks-c6d88b9c4f7c
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Darren Ye <darren.ye@mediatek.com>, Cyril Chao <Cyril.Chao@mediatek.com>, 
 Lewis Lakerink <lewis@retsim.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798787958; l=2167;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=Q5eChSW2hKb3DjME4nMtS7jFQNq8ZvvcKL5sKyOL8kU=;
 b=QgEzlFvVuErL/1JCeN02gxgFNC4HnMN4kj4DHwnii2+VgVGTEyCAKCp5xx+tYomF/ItRk7tIk
 bbvjmrj3LkrBsBYNTIa2ia/xHhJWZJ+URhpS4jbISBHRV+A/7KO/L8L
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lewis Lakerink <lewis@retsim.com>

mt8196_afe_pcm_dev_remove() disables the AFE clocks when they're already
off. Either runtime PM has turned them off, or the function has just
called mt8196_afe_runtime_suspend() itself, which does the same.

So the second disable drops references the driver doesn't have.
Unloading the module warns that vlp_audio_h, vlp_aud_intbus and adsp are
already disabled and already unprepared.

Remove the second disable.

Fixes: 57513aabfe5b ("ASoC: mediatek: mt8196: add platform driver")
Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Unloading the driver on my Lenovo Chromebook Plus 14 (MT8196) gave two
warnings for each of the three clocks. With this patch there were none.

There's no device tree for this laptop in mainline yet, so I tested this
on v7.4 with the cabochon/linux rauru-7.3 patches and some local ones. I
built the sound tree's AFE driver as a module for that kernel. On the
sound tree itself I've only compile tested it.

From reading the code, mt8189 looks like it has the same problem. I
don't have one to test on, so I've left it alone.

I used an AI coding assistant to find the bug, write the patch and the
test scripts, and draft the commit message and these notes (see
Documentation/process/generated-content.rst). I've reviewed it all
myself.
---
 sound/soc/mediatek/mt8196/mt8196-afe-pcm.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
index 1194f0557e..5e4f45a3ec 100644
--- a/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
+++ b/sound/soc/mediatek/mt8196/mt8196-afe-pcm.c
@@ -2487,10 +2487,6 @@ static void mt8196_afe_pcm_dev_remove(struct platform_device *pdev)
 
 	if (!pm_runtime_status_suspended(dev))
 		mt8196_afe_runtime_suspend(dev);
-
-	mt8196_afe_disable_main_clock(afe);
-	/* disable afe clock */
-	mt8196_afe_disable_reg_rw_clk(afe);
 }
 
 static const struct of_device_id mt8196_afe_pcm_dt_match[] = {

---
base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
change-id: 20270101-upstream-mt8196-afe-clks-c6d88b9c4f7c

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>



