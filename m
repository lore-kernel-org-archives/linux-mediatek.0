Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878AC606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jnMpZnj0;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMgRLbf1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=; b=jnMpZnj0DOuwgijTxGJEyNQzTU
	r0bYPJYAdpmuSKBY+gXNnIT6+Iu8XHEz4PidakPkxrRZh9vQoSjC1Db3s+ELtN3xKM91obiuquNEZ
	5D5nYOyLdwqDiTox+4uvGcJG26MzWugRlVCbLVhxTxCn/SC6C1cjdxHwGS2/0NMN2vbMLY9M67TRT
	3zLlDwZDru7NZhtnftXCGJOrZgtetSMbtDqv08FL+wNVJasQVEzzwJIv3unSR+7M/FVSr6yOI3Kil
	Cfsh05Kpv75iLOURjVUJp9ySowbKNnbgD0YeZnmzhKZOnlrqjMkN8z/pfYRZzlW1Hb31Pd96SOvNO
	xGsfXSzg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcHK-00000007yHq-14fI;
	Mon, 21 Dec 2026 12:14:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcGx-00000007y7i-0zzq;
	Mon, 21 Dec 2026 12:13:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3191E44835;
	Mon, 21 Dec 2026 12:13:46 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797855226;
	b=MIByuGD+cbflF7vdXsUW/KGSNF7QyLU19q7kT1i88QX9vJAcSuWUNlHgQK8MmXqEBmMq
	 uQnzi6tqtKgQHERaYO9B6lEVGMAiYM1C+vvD2tKOSzfBQjBwgPAXxAh53OzLGr2Ph6eMS
	 mHY1+A+eGqH96pRXQGlC14tlqZ2QIBzBKWZ56yitWx27+MOtIgFxFhO8efWauJcIt6jyJ
	 o26p4U3cXIlUSIaYKyWkyh7+o4FJ1QyXWv7K6eF2kroillnOzohTxfg78uxkFS3HS7HmD
	 loq0dQC744VfXyaxWURphmPyg8i/D9O+av9uOkDOTFAsVPEgtsM1oAkSs2AwvegvgbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797855226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=;
	b=zQznIm+oA8C1TPFmS1/+Zx+ANBdNl+iUi/bma/sIo4iLiE37VRlesuUzz37W2q0va3aH
	 yFzpRb2sM9NabRPrPJ/Nq7A9msEax5L7V1KrVcsQoH944cQE9W1a2otXz48G+8qv/2w5W
	 8USwt6g0JuUwuXSWYHk0RGcNe1uRFr3ROfkZuYnGbDT1PgZX34aVWVvMI2+w1oWLk6LBg
	 U1d3s3yG2X8JIPOTbUS6b3oUSUkjT3+0DH5DFyCItkXT7GXiUuXZ/zo4Lf51BB4LvqQ5r
	 vINXrDCRCmouevMSSYql9NgjpLjZymljlLlA2Mnsju6MsmAigXHBJmDGy/pcmFg9Atg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 001421F000DA;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797855226;
	bh=RJRpw++h8UeyCT2avK7fX/5c+NrEW3g4K7pUy3/gpDM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YMgRLbf1XYg6m6e05N0lvTNwuBVK4aJv6FXtYyhE1x2fgzRmxpepto8vVRaUok1gU
	 piVMf8a+Z2KDroNQa6+8/Sn1hWMpLUSRofTu0/fI9zqVd8IYAsHzuraQDjLmFtsCG8
	 i+A6wzcOFV7H7rix5t2YD7x0JIulpwsL6YV6WDeExFrRG/9XVWKFJQfuAV5u5fKqwW
	 f8dUbVrhZHx7cg9jl+RcKcfmZrCEKU2gAveYzKy7mR+LxEoa9acnAcXLubmXmjEdgw
	 xAAfVbPHp+Y10c1r9SVN7PRxN0vZkkx8qxfBh/ew4XLEziYgBnRpkgCpHlhtPMHb0E
	 dup96izibGlaw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DD555622A;
	Mon, 21 Dec 2026 12:13:44 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Mon, 21 Dec 2026 12:13:34 +0000
Subject: [PATCH v2 1/5] thermal/drivers/mediatek: Return invalid
 temperature for raw == 0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-mt6797-thermal-support-v2-1-3ba853f2f264@protonmail.ch>
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
In-Reply-To: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797855223; l=1187;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=kuxh7DevnWRQ/hyOA5JJDf59SwLQ+q1i5S+TXCxTlSY=;
 b=Q5fTuUjE9QPUhu3I7YebepmrfdbmTNVpu2ydqGK4BoadxGH1DK0hTWG+j39OCxSr3+6xCGyYx
 9cEgLOpIa89BautZn2cTvOQZ7IPv2cv4qplCM/ko5rjQRJsK74n7Olr
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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
Reply-To: bengris32@protonmail.ch
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

raw_to_mcelsius_v2() returns 0 when the raw sensor value is 0, which
can happen before the first AUXADC conversion has completed after the
controller is initialised. As 0 lies within the range accepted by
mtk_thermal_temp_is_valid(), this is reported as a valid reading of
0 degrees Celsius instead of being discarded.

Return THERMAL_TEMP_INVALID instead, so that the reading is filtered
out like any other invalid value.

Fixes: 89945047b166 ("thermal: mediatek: Add tsensor support for V2 thermal system")
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 drivers/thermal/mediatek/auxadc_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
index 434f856c0f04..57a067dc4a94 100644
--- a/drivers/thermal/mediatek/auxadc_thermal.c
+++ b/drivers/thermal/mediatek/auxadc_thermal.c
@@ -734,7 +734,7 @@ static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
 	s32 tmp;
 
 	if (raw == 0)
-		return 0;
+		return THERMAL_TEMP_INVALID;
 
 	raw &= 0xfff;
 	g_gain = 10000 + (((mt->adc_ge - 512) * 10000) >> 12);

-- 
2.56.1



