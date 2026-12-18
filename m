Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9550606A338
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 02:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W9xU8JfP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqQ26PnJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dZ61YiKjsQBG0oTd1+O+XB6NU/bZ8eidbzoEOI2kClg=; b=W9xU8JfPDtnSAsJsRcDvc6teib
	mRD9pZz4sSwHy9gIz4kck8vslT3ym67mjo/40sEC4fIMysWHddiD2IZoESmRGXQr91xVDq9hICNqz
	H0b+UrzDxkUw02233EeNOxZ8DmzcNITvFrzO49kr3IoDNdckxK5jbXoH161SyDYNhTbo2XRuOIU9j
	0czcHaKwUI9bNaKNSRGXFAYZirUuyNhpAkemHpVThGWQWbpFaVMnAy0oFO2r5EbMeQT+bzrcBmbtc
	GOC14jIiB42+8NCaixtr7GdyeLoUOpJfh5+96VeG7TpupeBZlAyEEuVYDq+7pJcT/PFsdvjK7MAr0
	xsvrp3dQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7b-000000013wr-2Nu4;
	Fri, 18 Dec 2026 02:55:03 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeO7Z-000000013v8-1g1C;
	Fri, 18 Dec 2026 02:55:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D208C60DA1;
	Fri, 18 Dec 2026 02:55:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797562500;
	b=TKXy/QtMr8+ODly2xjN/gVeQtbczc/F/Y4HJtiVX8CvHnrGjDAoYls8MxdiVuSkYB9Ox
	 NH60Rwb3arBfo3wmJi/0jnmemjaTAzVnCdnCAzmRhfsOm+HAbuAHlK2hNTE9WEDNrxx/v
	 euyrZKy5yJe6mrCvvNUWJyt10W/JkcqOyxv9v55DvGZS1KtmBzhsZIFCvBsLCcD3oXyeE
	 TQkdqp+CTIoDUie/a39wwVgAk2udHeD6sCs6zRTMYpf9gxmSCB1JbHfO5Vg3t4aX7JEzp
	 uvWnr9t5QuDg1dNqv4iS7egwvRXsLcYiwYxL0RLvCYBQCZaVNixVT7DMfPE7hKBP3Cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797562500;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dZ61YiKjsQBG0oTd1+O+XB6NU/bZ8eidbzoEOI2kClg=;
	b=dOzTWITbmF0/qhXIHw3y7b9swwLwa4+0KOQbIgYVnkvW88w/FrKhPmRkgy6YroayS2M6
	 cBGhq7GGfvrpltD+WIcPuI+e/bEfdFm2A4Owfxqw9C4H0x8qsC5ZTacRzh9Syac2blvs0
	 l8aKt5PJo4DQ1COYaqtcL+GMmjTrVwBts6UsmtBV34csodnvB1mf2lZKXPsVRcCkxFX2b
	 grPWCq2XilGE5eKU4QwxIc4lMTEoKsLCEf7lAwVXcOkJgIGyCxnxBbPgMQHY3tlJLGzEM
	 h3m29cBxxlPC+7K84VAfCDJV8w6TJR96bTttcn1YJZOgthAcIZLYRlCcupc9bhKARCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAD131F000DB;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797562500;
	bh=dZ61YiKjsQBG0oTd1+O+XB6NU/bZ8eidbzoEOI2kClg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dqQ26PnJGQTyAtOoHzbkbAk2r498Kl7nauulgDzFVFcmApU56gRdZRDKZpzw/xtaz
	 FW7B2aMvJ9O4J+m6oeckl96LHqSJf+ap8PYKH2bFVG/xj3Y8Ybqvs4EMYqGr4QeHU7
	 NlS0BPR5ssCA4nda8yL9kRFtABq8HsweeuhCFKzoH7mGLxv/PdWRsO/oNyrfEX+AQq
	 WjQ+laImSQh7RS1gno7aUU1NWe81NO1xqBfyVVsDobei9omTwU/wdaJniWfoRK4qyq
	 I+bhQFZdm/SYrpH8Eph8Ud+pQTLkbJ70Yranfze96xoAwYVZ6QhB6gS5qi6RHoGqlQ
	 cPq8V2fn5E4YQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 58FBA4264F;
	Fri, 18 Dec 2026 02:54:59 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:55:00 +0900
Subject: [PATCH v2 2/3] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1
 tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-mt7623-sort-pull-tables-v2-2-c82592633af8@gmail.com>
References: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com>
To: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797562498; l=6685;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=Zs/t32RPajxlJtg/6fiwDbNfiGKj4/btfCHOKHFK7Ao=;
 b=0mxTGUkW3eZ2njrgSTSyO19sbcBnazuqgmMzqUl2e9QGc+qDNKOQEn0Oma5ih/+RjQlRlp0eB
 BO4R3Ok3/QgA5jSriqsLCk/F1EoGo/Bux9of8gaIzCwWMO9J2I7fTbY
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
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
Reply-To: nemu1.2500.o.o@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Minase Ray <nemu1.2500.o.o@gmail.com>

mtk_hw_pin_field_lookup() uses a binary search since commit 3de7deefce69
("pinctrl: mediatek: Check gpio pin number and use binary search in
mtk_hw_pin_field_lookup()"), so the tables must be sorted by pin number.
The PUPD, R0 and R1 tables of MT7623 are not, and the lookup has failed
for pins 105 to 121 since then.

mtk_pinconf_adv_pull_set() ignores the error, so the
mediatek,pull-up-adv and mediatek,pull-down-adv properties silently have
no effect on these pins.

Sort the tables. Also fix the comment of the MSDC2 pins in the PUPD
table. No entry is changed.

This depends on the previous patch, which fixes the entries of pins
108 to 110 that the sort makes reachable.

No device tree in the kernel uses this driver, as mt7623.dtsi binds to
the MT2701 driver. The bug was not seen on a real board.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message. Only compile tested.

Fixes: 3de7deefce69 ("pinctrl: mediatek: Check gpio pin number and use binary search in mtk_hw_pin_field_lookup()")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/pinctrl/mediatek/pinctrl-mt7623.c | 84 +++++++++++++++----------------
 1 file changed, 42 insertions(+), 42 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mt7623.c b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
index bb8abefd6..b333e2eb7 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mt7623.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mt7623.c
@@ -272,6 +272,20 @@ static const struct mtk_pin_field_calc mt7623_pin_tdsel_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 4, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 8, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 4, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 8, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 12, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 12, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 8, 1),
@@ -284,20 +298,6 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 8, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 4, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 0, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 8, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 8, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 0, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 4, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 8, 1),
-	PIN_FIELD16(110, 110, 0xd60, 0x10, 12, 1),
-	/* MSDC1 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 8, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 8, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 0, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 4, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 8, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 12, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 0, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 12, 1),
@@ -314,6 +314,20 @@ static const struct mtk_pin_field_calc mt7623_pin_pupd_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 5, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 9, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 5, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 9, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 13, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 13, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 9, 1),
@@ -326,20 +340,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 9, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 5, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 1, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 9, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 9, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 1, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 5, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 9, 1),
-	PIN_FIELD16(110, 110, 0xd60, 0x10, 13, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 9, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 9, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 1, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 5, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 9, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 13, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 1, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 13, 1),
@@ -356,6 +356,20 @@ static const struct mtk_pin_field_calc mt7623_pin_r1_range[] = {
 };
 
 static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
+	/* MSDC2 */
+	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
+	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
+	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
+	PIN_FIELD16(88, 88, 0xdc0, 0x10, 6, 1),
+	PIN_FIELD16(89, 89, 0xdc0, 0x10, 10, 1),
+	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
+	/* MSDC1 */
+	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
+	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
+	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
+	PIN_FIELD16(108, 108, 0xd60, 0x10, 6, 1),
+	PIN_FIELD16(109, 109, 0xd60, 0x10, 10, 1),
+	PIN_FIELD16(110, 110, 0xd60, 0x10, 14, 1),
 	/* MSDC0 */
 	PIN_FIELD16(111, 111, 0xd00, 0x10, 14, 1),
 	PIN_FIELD16(112, 112, 0xd00, 0x10, 10, 1),
@@ -368,20 +382,6 @@ static const struct mtk_pin_field_calc mt7623_pin_r0_range[] = {
 	PIN_FIELD16(119, 119, 0xcf0, 0x10, 10, 1),
 	PIN_FIELD16(120, 120, 0xcf0, 0x10, 6, 1),
 	PIN_FIELD16(121, 121, 0xcf0, 0x10, 2, 1),
-	/* MSDC1 */
-	PIN_FIELD16(105, 105, 0xd40, 0x10, 10, 1),
-	PIN_FIELD16(106, 106, 0xd30, 0x10, 10, 1),
-	PIN_FIELD16(107, 107, 0xd60, 0x10, 2, 1),
-	PIN_FIELD16(108, 108, 0xd60, 0x10, 6, 1),
-	PIN_FIELD16(109, 109, 0xd60, 0x10, 10, 1),
-	PIN_FIELD16(110, 110, 0xd60, 0x10, 14, 1),
-	/* MSDC2 */
-	PIN_FIELD16(85, 85, 0xda0, 0x10, 10, 1),
-	PIN_FIELD16(86, 86, 0xd90, 0x10, 10, 1),
-	PIN_FIELD16(87, 87, 0xdc0, 0x10, 2, 1),
-	PIN_FIELD16(88, 88, 0xdc0, 0x10, 6, 1),
-	PIN_FIELD16(89, 89, 0xdc0, 0x10, 10, 1),
-	PIN_FIELD16(90, 90, 0xdc0, 0x10, 14, 1),
 	/* MSDC0E */
 	PIN_FIELD16(249, 249, 0x140, 0x10, 2, 1),
 	PIN_FIELD16(250, 250, 0x130, 0x10, 14, 1),

-- 
2.53.0



