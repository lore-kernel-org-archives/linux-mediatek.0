Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1F7606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WYFwM+Fq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BFQaXfLu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=; b=WYFwM+FqXmWWhWaOsw8fsIyyYT
	+Tny7L+g0DmcrWa+vPf8GdUn9uKiDDeVovaopypWFqS5gURZFKKU1/dH7C5NL8SQ2iKX+urJBvIqa
	7A/IM9RQxiaGI44Mm5k+TaT25IgxWMXSjgRB8kWsJmhd8ANJkt8EZx04fk1vXUl503ejLa8e4F1/B
	d3gWWQXmKPlqIHUtUjXijxQebsccEX5Iz3wXb+y8xW6ukLzrVJ1V1dCF60fkRFkGUpvtGYLbjHYB1
	1qFYAuGO73fPryNbxG3n+Dj9G2xRXXxpQOdxIYUFm7tksArq8H3snOHAH8GCbcDTCt1Vm3Q/thFic
	gxqrUxwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf5b-00000004GIr-1tVV;
	Sun, 13 Dec 2026 08:37:51 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2E-00000004BHe-3WxD;
	Sun, 13 Dec 2026 08:34:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 760BA4507A;
	Sun, 13 Dec 2026 08:34:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150862;
	b=egF/RXWhAxz2nsivTZ4YHrKsqrVWpC68yiVIohdwO97f58ildN6R/k4klOCt98zAk22v
	 mrz3HxMtEGZ6ILfuh/tEW/PaAnt6Q2OTvhOTfrwNjXmeGvI7WKPqYsycv2iWzjgyy1Yv6
	 QJTL6nFT9fS4VXIpS7hxaaGGZ1XtSuuG9HEqzvMiswRg8C9X17ivJh3t62WsO6J5BR369
	 L3TZflzx1KLJdBkiEKKs6FkfptQRx7nQvYd8WVu1RtZByeSbRSe63O+ar1l+6PVwt+08L
	 +5BOMYylSrCqNrj1V2JvZ06ys6DQr+JXZ4y+mCOeHSIF6l9dd/cJz8TJICis2YQd6Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150862;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=;
	b=ueKBCI0mpK107mvq4q/kdnCkbR4sBqjHEFuqY1zPGZgKiD4B3jCcwckfBF5bVxK+ztnv
	 Oh5dqJU8ZBoXvH6/Fkaa6rYc2egnvDi5X84xfyyjmr3CJO3Qu64+qIjWHUazDq4oR7Xiv
	 3mM8UX7BZbN7ECvoSjf+oAUFwMzJsMtyNbk79yX4kjthKW3x7S7y0PtOn6BXVczq6Yh14
	 II7sVv4MIpNNgqw9Vy2ZMPwk0uGZHspjOTiyelziAgmasTzr3/eSvr5JecZIC/utV1SKv
	 ZhXD8NLCYW6LdsEbVKkTtuQCj5Z9NFwwl9JO+G+TTYu9JgS1yIqbFZgTlq4YcXNq7Bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1028B1F01569;
	Sun, 13 Dec 2026 08:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150862;
	bh=2SwFxMSCeHIWCFd4y3cop0dECvcJqL/gjz1oS5+OMNI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BFQaXfLu+4xDUtt67PSdJLVAoOHt5qBlWdwIm8qNmzX34DoiTQJgwNfnHVJmc4Kfd
	 C24jIC/OZbUFGiSF2cqV8EFcQK2usu40WlBKrGgBRGojvXEO/hE9A0wAsNkJ6EpVyt
	 f4i1Pw48VeiMxAbYyXy553J3jG0nS7g6roYv+/nrQykRFNbbHQilzJ91Pt6Vm8KDxO
	 lV9dmqfN19+xKKJp5qyK2zUIT6Q1ZshbT9i60ak5bYuNQElfs7XT1dDUt9d72fGhX7
	 nvopnyW8M1dYSqFXx4+LMCC6k2ZGcQEZFPVgbHWaX3EWE1285EPM22H6TOrameHUna
	 CFm1+RmUJw9Rg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9226F5334C;
	Sun, 13 Dec 2026 08:34:20 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:20 +0530
Subject: [PATCH 2/3] Input: mtk-pmic-keys - Tell press from release by the
 interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-keys-v1-2-1ba26a95e838@yahoo.com>
References: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
In-Reply-To: <20261213-aries-keys-v1-0-1ba26a95e838@yahoo.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chen Zhong <chen.zhong@mediatek.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150858; l=1599;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=2qgfb/up7q3jxQpMeiff6R42qLPLYEwYo7XVu6lQ+xM=;
 b=DG8ZqrUn89f4z3W0IRcVdDaAc6t71Yxi0QmZ6YIYHi7z059HKku0Iy8exIidjGn9wTH3IAqzK
 bnAbxrjIcc+DvmHhsCiJOnQP9RSnNu2/4fu5zp9GxpW4/JSARB97VXd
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

With separate press and release interrupts, the interrupt already says
what happened. The debounced status read back may have changed again by
the time the threaded handler runs, which is likely on a slow bus such
as SPMI, and a quick press is then reported as two releases or two
presses.

Use the interrupt when there is a release interrupt.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/input/keyboard/mtk-pmic-keys.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/input/keyboard/mtk-pmic-keys.c b/drivers/input/keyboard/mtk-pmic-keys.c
index 6f14318f3b87..401e7143185e 100644
--- a/drivers/input/keyboard/mtk-pmic-keys.c
+++ b/drivers/input/keyboard/mtk-pmic-keys.c
@@ -207,11 +207,18 @@ static irqreturn_t mtk_pmic_keys_irq_handler_thread(int irq, void *data)
 	struct mtk_pmic_keys_info *info = data;
 	u32 key_deb, pressed;
 
-	regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
-
-	key_deb &= info->regs->deb_mask;
-
-	pressed = !key_deb;
+	/*
+	 * With separate press and release interrupts the interrupt tells
+	 * what happened; the debounced status may already have changed again
+	 * by the time a slow bus (SPMI) gets to read it.
+	 */
+	if (info->irq_r > 0) {
+		pressed = irq == info->irq;
+	} else {
+		regmap_read(info->keys->regmap, info->regs->deb_reg, &key_deb);
+		key_deb &= info->regs->deb_mask;
+		pressed = !key_deb;
+	}
 
 	input_report_key(info->keys->input_dev, info->keycode, pressed);
 	input_sync(info->keys->input_dev);

-- 
2.56.1



