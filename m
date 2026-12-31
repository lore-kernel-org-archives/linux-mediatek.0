Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A35606A684
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 14:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yRDQ98KJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=MOYjfJnp3tUCiWs1x9eeLePLPq0L1LSXzGnCs2uoRmw=; b=yRDQ98KJjxyBQczBNcQY17HX7/
	h5ouT13zKzljXMGZZJW2GuBfpDrLluzn4fwhVZg31eM7530p6mF5kUSGp+EYtRVhqKEBSZlSbqf4f
	DS4VJy2+VLYhV6zC0fS2izsuD6VnnusPknSlgTvETwN9lYaf8I8ylpnaEtbHFXt97miQDweyhfsZB
	IybsOtbfnM0j1a5DyNxiOI+S3ZoHGCy78HfZvAt4mKIZ0scBGcoum4ddy1/i/cwdSW2O1+YThoS/O
	aykgce/jPllkNzPI6NR2fFYAUxyCogdDNeD94OewwtNmwN4KguxwWvl9E++2DjUwPe/5y5FL/Yz8k
	pcc+3UPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGsT-00000000Ahz-0j5T;
	Thu, 31 Dec 2026 14:11:37 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjGsP-00000000AgV-3k3Y;
	Thu, 31 Dec 2026 14:11:35 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id DC15C20076;
	Thu, 31 Dec 2026 14:11:28 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Alice Chen <alice_chen@richtek.com>,
	Roman Vivchar <rva333@protonmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH v2] leds: rgb: mt6370: Turn off unused indicator outputs
Date: Thu, 31 Dec 2026 16:10:50 +0200
Message-ID: <b660e401754b0db8452f91fe8559a117477ca544.1798725461.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_061134_090561_CA60202D 
X-CRM114-Status: GOOD (  14.93  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT6370 binding requires an indicator node even on boards such as
the Volla Phone, which has no LEDs connected to the indicator outputs.
The node may have no LED children, but mt6370_leds_probe() rejects it
with -EINVAL before accessing the hardware. This can leave ISNK4 under
automatic charge control.

When there are no available LED children, disable all four current
sinks and return success without registering any LED class devices.
Clear the enable bits before switching ISNK4 to software control so
that a stale enable bit cannot turn it on. Keep rejecting a missing
firmware node and excessive child counts.

Fixes: 5c38376ef5b4 ("leds: rgb: mt6370: Add MediaTek MT6370 current sink type LED Indicator support")
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
Dear Maintainers,

Please consider this revision for the LED tree. Thank you to
Krzysztof Kozlowski and Roman Vivchar for reviewing v1.

In v2 I dropped both the binding and MFD patches. The controller
remains present and enabled even when no indicator LEDs are wired.
The RGB driver now handles this case, including the fourth channel's
automatic charge indication mode.

On a Volla Phone running a staging kernel, the driver bound without
registering any indicator LEDs. All four enable bits were clear and
ISNK4 switched to software control. The separate rear flash driver
remained bound across an indicator reprobe.

I also tested the original failure, populated controllers and register
write errors under User-Mode Linux with a simulated I2C bus.

Yours sincerely,
Erik Inkinen

v1: https://lore.kernel.org/r/cover.1798619643.git.erik.inkinen@erikinkinen.fi

 drivers/leds/rgb/leds-mt6370-rgb.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/leds/rgb/leds-mt6370-rgb.c b/drivers/leds/rgb/leds-mt6370-rgb.c
index 2c0ccd1ba7fb..26c4b217d00e 100644
--- a/drivers/leds/rgb/leds-mt6370-rgb.c
+++ b/drivers/leds/rgb/leds-mt6370-rgb.c
@@ -908,9 +908,10 @@ static int mt6370_leds_probe(struct platform_device *pdev)
 	unsigned int i = 0;
 	int ret;
 
+	if (!dev_fwnode(dev))
+		return dev_err_probe(dev, -EINVAL, "Missing indicator node\n");
+
 	count = device_get_child_node_count(dev);
-	if (!count || count > MT6370_MAX_LEDS)
-		return dev_err_probe(dev, -EINVAL,
-				     "No child node or node count over max LED number %zu\n",
-				      count);
+	if (count > MT6370_MAX_LEDS)
+		return dev_err_probe(dev, -EINVAL, "Too many LEDs: %zu\n", count);
 
@@ -934,6 +935,19 @@ static int mt6370_leds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to allocate regmap field\n");
 
+	if (!count) {
+		/* Clear the enables before taking software control of ISNK4. */
+		ret = regmap_field_write(priv->fields[F_RGB_EN], 0);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to disable current sinks\n");
+
+		ret = regmap_field_write(priv->fields[F_CHGIND_EN], 1);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to set CHRIND to SW\n");
+
+		return 0;
+	}
+
 	device_for_each_child_node_scoped(dev, child) {
 		struct mt6370_led *led = priv->leds + i++;
 		struct led_init_data init_data = { .fwnode = child };

base-commit: 811324a0480318c72c662f66b2f895998ded4be7

