Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE79606A681
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 16:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L3l2wVtp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGTA2Cf7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=; b=L3l2wVtpjtnfsuMqdPLbongSoV
	oRUVMikmitelx9st/tgBvoqN+VuspfV/aK0UxsMzjBG5Vs/5J2nxG5BGnfWduXbdpJreAClvhF0LL
	rdnva041il1THTVQZO74423aKI7n7tz7EG+ZnSI55714Ft1PIe0EHcme0/NzwHbfI9uJ1jR/LKpUB
	yWE1lHS3e6wqmO1QmHSUPtbw9Et90KoRm3k1c6P3szrHV8PZ/aKDf1K7J2vUJfuLlkA868tqgC6eu
	tv8Xfu/Nd2OtfPIVTLF7iC4Y210Tu1L5XIx42VkjDZedXIFAYSgXVGzX1YY5KwPlNiv26zY8KSy8b
	tcR8Y0Vw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUO-0000000CGGk-0Ysb;
	Wed, 02 Dec 2026 16:47:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUK-0000000CGEP-0eY4;
	Wed, 02 Dec 2026 16:47:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 343D262905;
	Wed,  2 Dec 2026 16:47:23 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796230042;
	b=SSbvFGKaPoTLyM1v+tRIVspaGHvdITG7ZDu19PrmLXCQVBt80AKvaYgLFJusXHIKKU34
	 K9XpFj87aOf/C+CkGjHLMYCbtskUvq250Q+fE/KlCH3ToIeNu2z7M9macOcO6RMJfczCv
	 72tKZW3aD5fBVBYeexjQJBfx41ZjNF291EIvlWONucuzxpxaCbkO9alk9GIp57WDhBYwO
	 JqmNuqTl1MEtOjW8E+71HtsI6WvhSHnIwOzBiZ08pjXt4NrEmzsQmenAjxVh7OWP2Gc8g
	 P4EuRNbb93zbJqsvuBe8zmbGbZM/SaHWv9q1ulr1pOExajcqK8N7s/by6Fk+/xWd2Fg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230042;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=;
	b=eszNMguixHiWKoWLNuN6VqkctfSAPLV8WPltjcDRnJ5sDFeylStoImOd1eloHVyDNllQ
	 xmb0S+HDP85cu8DpRcb6WFbC/xHbCxVBZ9YOoZ9UH/CyWzUBQ7VcolKyiB5wmiyIU3pbb
	 RQwgSpvhfxQWCYRC2+4lZbb+1NO/612ECg9JLeWMDkZqkn2m0T7qf43IhguW8w924OVZV
	 x4kSGUSaIZcTVTCYBkVu+eAwscxJ5aeIQgM1Y/J/KfIMu7kCnD/KnBjiUTPeMbPEtOchP
	 ZADxYYipGiJ04DC6VeAGnIJ1rtvSn1TDvT/rjrM8ahyXwQTYW8l+lSu09X2CLLl7YRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2B2F1F00897;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230042;
	bh=kjIsSWo6SVrJJup7FdM5ANXTEJgCuodHukDPOq5IyAM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GGTA2Cf7ckqcVROwFvExBd1nG9PFLn+EW5KR4PT4AS0EjdkhBNpNfw9Fe0SZj9/WR
	 +v4vHsPar0XJYG/JzAYjQHvNNhqh6MvqH1xwy/ec4jHTZ+MDuqeoYYY1He2kzQw3OG
	 PaRVx0ltsBV1rWVR3QbOhMrAahStH5QqStDwFOfH4sf4UxJ9WghFVHGb2w0qsesieT
	 cips4TVj5aTicTCVKumUQkQXic+Yif8lvLEfOhCnA7FXbVjNCho8ZXf7fKLtqfpI17
	 HULh2DSaq+JKdLI4qjxxXB/tAFhsgW8rjkS0Rpy0NTXorTY4mCqBVoEDwASgWdPpGt
	 ZCsh0dNjYDmKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 258924F535;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 16:46:59 +0000
Subject: [PATCH 1/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Fix
 MT6797 drive strengths
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mt6797-pinctrl-improvements-v1-1-86e87235fcb8@protonmail.ch>
References: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
In-Reply-To: <20261202-mt6797-pinctrl-improvements-v1-0-86e87235fcb8@protonmail.ch>
To: Sean Wang <sean.wang@kernel.org>, 
 Yassine Oudjana <y.oudjana@protonmail.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Andy Teng <andy.teng@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230032; l=937;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=pFT25F36L6TuzhAa3cZKmQ4gagQT2ijh0awZp30XDRI=;
 b=sKvUNg7nt0uJO1DgQbwuqGHsOTiVvyz09d8jWbaNuRgDfwTp1mVznj7DSWE/FyRA4zDPs4GSF
 X8ZKJvHnjZcDsTzbAR3QhlNzyx71l6nxrvnq66cfvV5j8E72YJ1v80E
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ben Grisdale <bengris32@protonmail.ch>

MT6797 pins support 2/4/6/8mA, 4/8/12/16mA or 2-16mA (in 2mA steps) drive
strength, depending on the pin. Allow 6, 10 and 14mA.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
index 5b61da80da8b..2d394c7f7341 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
@@ -222,7 +222,7 @@ allOf:
             '^pins':
               properties:
                 drive-strength:
-                  enum: [2, 4, 8, 12, 16]
+                  enum: [2, 4, 6, 8, 10, 12, 14, 16]
 
   - if:
       properties:

-- 
2.56.0



