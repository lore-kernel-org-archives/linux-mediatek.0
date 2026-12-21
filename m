Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04628606A338
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 08:10:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K98YB05x;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7w+0qWA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=; b=K98YB05xL0UGTbK++FrVec4Ei5
	Kj7B7gsIlHvMC+XA9sUbVMe8//71WaqEITbXlLL20Aueu70GT6T358T81kTWlzZDNjfEH4pop4KcH
	T2R7R4Ii04lRqPW39e01lVVDFtPS1ggub+pQBt04HUOXu2BeetfRAW9MSX3gAr4lhI0miBWOraBw7
	VQY3HQ79rq2QuvgxufgHqqpo7B+4hSA1iCCGUCOrFFiD6Es3osZqzRXyaBfQmkArczq+D5/+Rfqye
	e79IPj4HqDoqvrCMabUVZF093jExIRgPuFtP//WyE8MEOjNmbC7tc7mtuuA4ZBXk+T8k8Z4Jas9RG
	sknCCG7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTg-00000007QRm-1VN9;
	Mon, 21 Dec 2026 08:10:40 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYTe-00000007QQL-1y7M;
	Mon, 21 Dec 2026 08:10:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2B81C4482A;
	Mon, 21 Dec 2026 08:10:38 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840638;
	b=ED/NxnugGNbeYP5V09bEUSOwiH7p9mYBdoI0Ka0etxQGLczCDqErvp2ZWaUlXQD+GYfR
	 p0WW+WNFZiIlwPaLNHEq0z8skeJ5FxfjgIYnNqIro7nDSFB7KfmNSLVV1gv9QAKDaY6HV
	 Q72spQXfCKYsYzYPJP1dcnWtJLY2guGxMWGv51Sd2ODoa59k87cOL9tyj0NRVE2/1tLRf
	 tfofibw1qqT0+NNAYcWBfQfdt94nHmAFeE7APBAeaB20fRG+a6jSl8tI3iceoEpTutPxe
	 hQcGP3E1UMeZ3vorE5RJEn/Fu3H9aUYgFt5T5NUBFOOwkx4PN9O7W/5fxOk7pwjPF3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=;
	b=XgUJNFKuUj9a2kyf04X9651kl37H6UDvExpdizK221Cy+lpRwRf+W/pP3RNXGGdxYGWV
	 gkAqbucLEt50u2UiXRn0xL6599iOdMEi13B9TOq68IaYAk/Tu7s92odJFLz2qu33qRdz6
	 rc8LzxwH73nI7XbwZD48jHBdqgpS7wAdKFe6Gpu++EO9unJiHulVkqZIaaakcJCNmfIlx
	 owz1iCA7w2zfatTYtQF0nbbYvQKhfKxKcqwqf4wFuckCGHb1f1t0hPSN4jMqd5ruSSuH8
	 20LVGNKLIt74J+n60gdUb7EM87kq7Hj6diVwTJ+ZiDi+nt1QKPe69rk4kzDvJG4tc5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C3A91F000E8;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840638;
	bh=rG2j7JD7Fq+XsPrSoYIdJn24SHGzxsq0C2t2j3LV4rQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I7w+0qWAsFDkH9bfoam2/3VEIzYdBGFYKdNNoCcZRGDCT1eU6WjAz9wRouUm7G4Tk
	 apKaE0Uy75crTXrQgi6kCH3xYcBxewhnC4jhvEAlMvxJjGpKGe2XmN3rGl2+N7MMqC
	 80SZjXxQ7cbGitzg90LfGcgS3x24Y2QKiJsxSQOJ1ieV77V619J18ipQoE9NJHDu3L
	 NsfQH1Bj/ahq2w0rOl/7f8zQoRSwsCnoB+jjffCWH9xWsLkAiWEbob7TRy1PZU5985
	 qmKWA+SdqB5U65QR0K78fVxDQ/QcXG6VOWHCW6aAv4/zFqOhEEWpqJMO6xaD5S4GRT
	 9r74WgnENIOAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1E10A56069;
	Mon, 21 Dec 2026 08:10:37 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:26 +0000
Subject: [PATCH 1/2] pinctrl: mediatek: common: fix MT8135 input-enable and
 schmitt bits
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-b4-mt8135-pinctrl-fixes-v1-1-054e384f8299@enser.io>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840636; l=2304;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=b3pQ+ncLWRca9kaiYEL92Em8Dk/ievjRN3DOX1WjwEk=;
 b=vZ19Ij0qGsr0Y6SwtpGVR4/GJKMS3mj0wrC90od16DV6KOmrn5NI2em6tOzmn0PhgEZ2xOG/9
 FjOoP8mbjV+AYdj2mX/Xpz+IiBlLGdqaIUXTVTXL+eM0C3wLl3r2U9L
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

mtk_pconf_set_ies_smt() has two bugs on its generic path. Only MT8135
uses that path: the other SoCs set spec_ies_smt_set or do not support
these settings.

1. The bit is derived from the register offset instead of the pin, so
   every request changes bit 0 of the port register.

2. The bit is written to the "set" or "clear" alias of the register. For
   IES and SMT on MT8135 the "set" alias stores the value instead of
   ORing it in, so each write clears the bits of the other pins.

Derive the bit from the pin, and read-modify-write the register.

On an Amazon Fire HD 7 (2014), the eMMC pins request input-enable.
Without this patch the inputs stay off and the card fails with "Card
stuck being busy". With it, the eMMC works.

Prepared with help from an AI coding assistant.

Fixes: 9f940d8ecf92 ("pinctrl: mediatek: don't hardcode mode encoding in common code")
Fixes: a6df410d420a ("pinctrl: mediatek: Add Pinctrl/GPIO driver for mt8135.")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
 drivers/pinctrl/mediatek/pinctrl-mtk-common.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
index 9b642d3a2be0..88bca5966ef7 100644
--- a/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
+++ b/drivers/pinctrl/mediatek/pinctrl-mtk-common.c
@@ -138,15 +138,16 @@ static int mtk_pconf_set_ies_smt(struct mtk_pinctrl *pctl, unsigned pin,
 	else
 		offset = pctl->devdata->smt_offset;
 
-	bit = BIT(offset & pctl->devdata->mode_mask);
-
-	if (value)
-		reg_addr = SET_ADDR(mtk_get_port(pctl, pin) + offset, pctl);
-	else
-		reg_addr = CLR_ADDR(mtk_get_port(pctl, pin) + offset, pctl);
+	bit = BIT(pin & pctl->devdata->mode_mask);
+	reg_addr = mtk_get_port(pctl, pin) + offset;
 
-	regmap_write(mtk_get_regmap(pctl, pin), reg_addr, bit);
-	return 0;
+	/*
+	 * Read-modify-write the register itself: on MT8135, the only SoC
+	 * that takes this path, the IES/SMT +port_align "set" alias stores
+	 * the written value instead of OR-ing it in.
+	 */
+	return regmap_update_bits(mtk_get_regmap(pctl, pin), reg_addr, bit,
+				  value ? bit : 0);
 }
 
 int mtk_pconf_spec_set_ies_smt_range(struct regmap *regmap,

-- 
2.56.1



