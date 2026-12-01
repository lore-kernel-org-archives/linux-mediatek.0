Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD6F606A681
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 19:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=45Iyl8Sc;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzyE1rCc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bJyiBAjoVNUCFZgl+RqVu8BVryLJMUZo7vuuaJcVhb8=; b=45Iyl8ScRUGV14p0A2LZ+6XF5B
	hk3c8P4mYeGmrnK+Am8+k8Cn81D/Y4IiR+6kPpwCZeMt+oBApGiA/Urd0Q+dNhm/ECagettL9wIGc
	l7SAaocJJYHm7AJEt6vIBwgSAGnlAFOBaWXYP9rgHbVMK/AFvnZ3PFVjbaxbaiVU5Pw8qYVIm396n
	tSyUFlc+9hus/pVF2/q+Qe67mXDx1aD2O1/ngLsizO2DihVCgJclVzLzwCeLUOMXHDFj0JfNtW0Gk
	7fKLvuHI4gel35m9/RpPt9vkDiAezlrOH1sBmc8Ekf2kEtrGJ3dIwHsPvIhiLxYkFmogOCbWs585a
	/vd0LTwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTH3-000000099Of-1xun;
	Tue, 01 Dec 2026 19:12:21 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYTGz-000000099LQ-0bmE;
	Tue, 01 Dec 2026 19:12:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D37761FB6;
	Tue,  1 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152335;
	b=0HG3O+s7WK+25UUDW681Lu24z/+sWkQ1087gP86eTJCvTI7LRgCK4jZEDaqyoWQRM3x+
	 kMYsZVhC182YloEwjDoFQNsZhMnS9JDeHmhqLtDI19bHeDAqoDULQ+GcJyige/FWO0net
	 pRXCtKMUBxB3G3nx5JeakEo6Z6AmJxLAjPxqbkjAHPXiSoRTpjHIqdRzqfLTMW+moIfM9
	 osyJ8GtZ2OPGU4ds9LVE3gax4KdiUIATz7FEDu7DG4juBOkWX0mlr+60eYYY1zlPWtYf/
	 Nc/OgoWFhG7mBfozdgxwtnKC4Gc68TFhe/N4SbSVzhbqI1I2qvzWmVASrWsENZ1oc+w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152335;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bJyiBAjoVNUCFZgl+RqVu8BVryLJMUZo7vuuaJcVhb8=;
	b=NeIKr+MAjM+ou15l2ohxN396sjMBurTo54u0QKjcXm+R5Y/FKr6JYBMJYRFnpQ1WmuxO
	 /97ALa5EyAeXzWQESnEyyTYuNmj3Llvq16WWCVXQR7tOuEfLntqLOfjyHB4DS79A9dge1
	 ErkV6iAdWN6NCDvO7OgC41t8tJ6QWA8dod+foFZm3kb/zoIuBN4wuIcSdYTWWCpF+kVCw
	 Yp6I9Vy7NCMNEnLc7nqKcUgek+BmaPaaN98ajzxzLUuDJ4M6MAjmO4m/SXKmSUtgVMfhG
	 iY8r/dU61V3yI2GVUUS6UrhohkA99sezcPEdrUimvMn7ft4AttYJ3ljccuuulSDERNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B09A51F0089A;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152335;
	bh=bJyiBAjoVNUCFZgl+RqVu8BVryLJMUZo7vuuaJcVhb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IzyE1rCcrcJN95mzl7EN68jAs8aE014o300o9867lmKy7a9YQDtWH/R3ETOwEUrHJ
	 Bb5gVBpujGdzwR/94w29WUAtxzTaZOAo/1O71Yw6wv5ArHEZf6K4NtWuanyrl6u10m
	 RwEQ/bjnoWmSxpfUAMRW2grS00+Dde4Qzt+VaOGXhZMgPlw3lulJjFU5odUTlpkAEF
	 BvWPa7+OlkK2ij/wN0wuB38306moTzNhPPFYl2uT3ECz/7Hl1tPXyJLRWDhTfLpwj2
	 AOe00Ob/AVkgLsNMiEC61k7WFmomlkXe9kZFpJJY77ZgEBdMFHUT+vK+UHu6rIYKtz
	 cobwanLk14vbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3ED814EF79;
	Tue,  1 Dec 2026 19:12:05 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:11:59 +0400
Subject: [PATCH 3/4] ASoC: codecs: twl6040: Allocate private data in the
 platform probe
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-s2p-asoc-bind-v1-3-2f9fb8031225@mbzuai.ac.ae>
References: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-asoc-bind-v1-0-2f9fb8031225@mbzuai.ac.ae>
To: Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152323; l=2744;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=X4w2060WbtKBFwegtbuoYh4H9W/WPqqUql44lJFTMvU=;
 b=9r6IT3Fcc38+DmZLdztDBHY1Lu1AkxVtA8aq/pio1M0LVrpqDpoAq2Fh1k6EWwDhYzferHAH7
 QWfKtu4UN0/A25682x9ajoizCcUbGjCX/oOKItcFCK9piLiwZY+mztZ
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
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
Reply-To: arina.kharlamova@mbzuai.ac.ae
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

twl6040_probe() is the component probe and runs every time a sound
card binds the codec, but it allocates struct twl6040_data with
devm_kzalloc_obj() on the codec platform device. That memory is
released only when the platform device is unbound, so every card bind
leaves one more copy behind. The same happens when twl6040_probe()
fails after the allocation.

Allocate the data once in twl6040_codec_probe() and initialize the
mutex and the jack work there too, so that they are not initialized
again on the next bind. The data now survives a card rebind, so clear
the jack pointer in twl6040_probe(). Otherwise a plug interrupt could
report to the jack of the previous card before the machine driver
calls twl6040_hs_jack_detect() again.

Fixes: 9523fcdcc02e ("ASoC: twl6040: Convert to use devm_* when possible")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 sound/soc/codecs/twl6040.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/sound/soc/codecs/twl6040.c b/sound/soc/codecs/twl6040.c
index aab3273f2ecc..dc111e85b998 100644
--- a/sound/soc/codecs/twl6040.c
+++ b/sound/soc/codecs/twl6040.c
@@ -1095,27 +1095,18 @@ static struct snd_soc_dai_driver twl6040_dai[] = {
 
 static int twl6040_probe(struct snd_soc_component *component)
 {
-	struct twl6040_data *priv;
+	struct twl6040_data *priv = snd_soc_component_get_drvdata(component);
 	struct snd_soc_dapm_context *dapm = snd_soc_component_to_dapm(component);
 	struct platform_device *pdev = to_platform_device(component->dev);
 	int ret = 0;
 
-	priv = devm_kzalloc_obj(component->dev, *priv);
-	if (priv == NULL)
-		return -ENOMEM;
-
-	snd_soc_component_set_drvdata(component, priv);
-
 	priv->component = component;
+	priv->hs_jack.jack = NULL;
 
 	priv->plug_irq = platform_get_irq(pdev, 0);
 	if (priv->plug_irq < 0)
 		return priv->plug_irq;
 
-	INIT_DELAYED_WORK(&priv->hs_jack.work, twl6040_accessory_work);
-
-	mutex_init(&priv->mutex);
-
 	ret = request_threaded_irq(priv->plug_irq, NULL,
 					twl6040_audio_handler,
 					IRQF_NO_SUSPEND | IRQF_ONESHOT,
@@ -1158,6 +1149,17 @@ static const struct snd_soc_component_driver soc_component_dev_twl6040 = {
 
 static int twl6040_codec_probe(struct platform_device *pdev)
 {
+	struct twl6040_data *priv;
+
+	priv = devm_kzalloc_obj(&pdev->dev, *priv);
+	if (priv == NULL)
+		return -ENOMEM;
+
+	INIT_DELAYED_WORK(&priv->hs_jack.work, twl6040_accessory_work);
+	mutex_init(&priv->mutex);
+
+	platform_set_drvdata(pdev, priv);
+
 	return devm_snd_soc_register_component(&pdev->dev,
 				      &soc_component_dev_twl6040,
 				      twl6040_dai, ARRAY_SIZE(twl6040_dai));

-- 
Git-157)



