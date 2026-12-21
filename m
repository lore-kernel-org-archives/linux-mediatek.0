Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B349606A33E
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 08:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ur/eYkGs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jrZdbPZC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ftiINoJeUaKUDeLFm71lUlcMFOl127TIYg7Lyf+h5UI=; b=ur/eYkGsNvMvaKdw1B9N+jtoc6
	Ezbn6Q/JfZ1OCl8YzUt06hIfDpK42F7Z4t44B5wibOeZqt6pIgJI6y47qg8IEJxwE1B4F7Vk9nW6N
	NN2ZfXoIJ0hpW/y/Ki5oFEWv4BfEuTtbVTt0aMrQ3/QGbVJ0EGr1ixAqeLFMQYw8ISVMKicSK78hy
	6wks9hF0Z/MmyVvH3oIkNXuHd2+kmjZmR8uF5z2+rWj7TlCshvwSaWopysYXPtFpYFxm77N1k7/MR
	2xBk8W12eSoKUfXQjg8mVQLmSFBOgHDpFhb8zPUnKioAH26Wq2VPvY8ZlSpQWezKdLJ9mHFNNrObZ
	3pGyhmZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTi-00000007QSx-47Xz;
	Mon, 21 Dec 2026 08:10:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTe-00000007QQb-3NoX;
	Mon, 21 Dec 2026 08:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 65A354488D;
	Mon, 21 Dec 2026 08:10:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840638;
	b=q/wpoiaRSkH3URmBwtCGsT8m+esMNuCEgwPyLcMuYn3hE17b3qW/ID8hcELDdpjVcO9e
	 DOHhmpq5q8ny5Yu8dk+ATKx62oZ12lw1queTdDuXnSAhVIO7kF+cWjwkpePgAEUHMtbgc
	 FooY6hSr7jN0uXbsNhcnbCMbI/44r6z69H0wSA5x4/b8J6k/0K5Mxpd8jrMtEiBdyXaw+
	 GCo57bMrnjSP1N7yqP1n4d61ybdnzHT+9ereE+muG0Zt8Nj322GSEwkuZaTAtp0M1p95K
	 n7cGasK5gCHADvUGXKKbbgEQZLbf6XFCTrZtsAZIzU+gbddfgA0ah+/0+eeHrjPIXFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ftiINoJeUaKUDeLFm71lUlcMFOl127TIYg7Lyf+h5UI=;
	b=Un4vawBeh3HuFJmo+tge0NKCvQoo29R30KNhn1dev/gpHsGifvzQQ7QDc3CFbNqYXpN+
	 qR407pMwCbfPQREej2e2TjqLew1CsawlOZj+h582fIMJdlOQ1GBSSdccdsxArj1qDmdIa
	 D0fdfgv1Y6xHH2oxdrkBjyWl4V2zYhIUki9N7fSY7H4AXPdziHtLdeZzU68YQc5HcU4lb
	 76WKw6kNZsLkKkmhgL++PLL9uzAjgjYhqa3eks2GfYVUVguCD8EMohjUwrq4PVgueYl5Q
	 kKo9ezrfpEpnpbGh4gDHcWXWPbZOmlsTe2TdYYh/QgiAtw4y10Dzi5MTXQHFwEBnOFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C90051F000DD;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840638;
	bh=ftiINoJeUaKUDeLFm71lUlcMFOl127TIYg7Lyf+h5UI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jrZdbPZCk4MqyMMc+6Jf4DHMdjJj2YJwAyg3MnvPqJN7flIn6me+jDR25/HbIy8hO
	 XAJDpayyKzMt16M2aAuObqe3W5eqfF2b0tUk/V73RHThjjf+VIQ1GWJy02J5PZ94Zz
	 T7UvQe3OO460Qe6TV49Acon8chehpokzssB8GwSOqpujkDwURW9IDCIcvkbjM8D1hy
	 9PIyGY0LLYtt1UqiuZVISpWQW7tAYDGKZbyO0nsfWfeOUAvbqWknz8BM70CYQb5qsT
	 GcdY3siV9PEbkblZvH3PMguezriLN0wqC1Dq9//sQ98FTuIUwMpnUHs9eEHUXzrUH+
	 jYzbeqRR1SP1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B2A25606F;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:27 +0000
Subject: [PATCH 2/2] pinctrl: mediatek: common: use the first syscon for
 MT8135 GPIO and mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-mt8135-pinctrl-fixes-v1-2-054e384f8299@enser.io>
References: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
In-Reply-To: <20261221-b4-mt8135-pinctrl-fixes-v1-0-054e384f8299@enser.io>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840636; l=3144;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=ik+eNRkxilsdmUCZ1rh0usLfT3BruN6yhBUUnlPMB7M=;
 b=HmYasWuXFfvWHYl24dpvrwowrL5+EePZgzoaty5BEHpTTeXk4JcmEogQF9kHKVxbSplgCq+WM
 n7nYEE0z1tECBaC1GpLDgrZh7bMPvsGoct2Eu5r6K/PAE3Ed5l8fpV2
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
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
Reply-To: emcp@enser.io
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

MT8135 splits its pin registers over two syscons. mtk_get_regmap()
returns the second one for pins 34 to 148. That is right for the pull,
input-enable, schmitt and driving registers of these pins, but the
direction, data and mode registers of all pins are in the first syscon.
mtk_gpio_get() and mtk_gpio_get_direction() already read them there.

Setting the direction, output value or mode of pins 34 to 148 therefore
writes to the wrong syscon and has no effect on the pin.

Use the first syscon for these three writes. MT8135 is the only SoC with
a non-empty type1 range, so no other SoC changes behaviour.

On an Amazon Fire HD 7 (2014), the backlight enable on GPIO76 stayed low,
so the LP8557 backlight controller did not answer and the panel did not
probe. With this patch both work.

Prepared with help from an AI coding assistant.

Fixes: a6df410d420a ("pinctrl: mediatek: Add Pinctrl/GPIO driver for mt8135.")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-common.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
index 88bca5966ef7..adc771261b24 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
@@ -43,10 +43,11 @@ static const char * const mtk_gpio_functions[] = {
 };
 
 /*
- * There are two base address for pull related configuration
- * in mt8135, and different GPIO pins use different base address.
- * When pin number greater than type1_start and less than type1_end,
- * should use the second base address.
+ * Register block for a pin's pull, input-enable, schmitt and driving
+ * settings. On MT8135, the only SoC with a non-empty type1 range, pins
+ * 34..148 keep those in the second block. Their direction, data and mode
+ * registers are in the first block like every other pin's: use regmap1 for
+ * those directly.
  */
 static struct regmap *mtk_get_regmap(struct mtk_pinctrl *pctl,
 		unsigned long pin)
@@ -83,7 +84,7 @@ static int mtk_pmx_gpio_set_direction(struct pinctrl_dev *pctldev,
 	else
 		reg_addr = SET_ADDR(reg_addr, pctl);
 
-	regmap_write(mtk_get_regmap(pctl, offset), reg_addr, bit);
+	regmap_write(pctl->regmap1, reg_addr, bit);
 	return 0;
 }
 
@@ -101,7 +102,7 @@ static int mtk_gpio_set(struct gpio_chip *chip, unsigned int offset, int value)
 	else
 		reg_addr = CLR_ADDR(reg_addr, pctl);
 
-	return regmap_write(mtk_get_regmap(pctl, offset), reg_addr, bit);
+	return regmap_write(pctl->regmap1, reg_addr, bit);
 }
 
 static int mtk_pconf_set_ies_smt(struct mtk_pinctrl *pctl, unsigned pin,
@@ -724,8 +725,7 @@ static int mtk_pmx_set_mode(struct pinctrl_dev *pctldev,
 	bit = pin % pctl->devdata->mode_per_reg;
 	mask <<= (GPIO_MODE_BITS * bit);
 	val = (mode << (GPIO_MODE_BITS * bit));
-	return regmap_update_bits(mtk_get_regmap(pctl, pin),
-			reg_addr, mask, val);
+	return regmap_update_bits(pctl->regmap1, reg_addr, mask, val);
 }
 
 static const struct mtk_desc_pin *

-- 
2.56.1



