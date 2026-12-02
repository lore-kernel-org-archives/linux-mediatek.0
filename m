Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4404A606A327
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 16:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vh57wjcH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+Dg+jTV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VPvU5jiP8kOylQXr2loa7D7GYv0rLi3nA5o7aeTxKpo=; b=Vh57wjcHZz9lDLBwYYC/UKUpit
	ybkXBBlGwtk1hrGCd7rodv57kB4iFvvbb+QxsYjKLuAeHsX+sCnZG/D4CHWnUa8nsXozdmNCfvjzP
	RDbKBySoaf9r6Jv3eonl3emdmNtzj66Oa9U8DlA9FrkhZY432uBgpEKQ3TgH4zrXrDsTTVy7AdeUA
	WW16Kfra/rCe4TNcKfGVIe1eDhTRIIm9/wrkKDWbobF+dG9BUkQxGeO58Q6eEJ/qE5jnOTB3FnQlq
	wucLCpjHHEqD6QnGwxaL9mkcGggy2ltgIDqWCZ/5EZuBus42bvxKQhq3dGORDnp5D32FiHiueAvU4
	V1i4Kmcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUI-0000000CGE8-4719;
	Wed, 02 Dec 2026 16:47:22 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYnUI-0000000CGDI-0VUU;
	Wed, 02 Dec 2026 16:47:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3FC52628EE;
	Wed,  2 Dec 2026 16:47:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796230040;
	b=jAQD4jzPSnjiJg6MUbQzyuL4229wHY9ocl13Fxa2jBPRf+RPuAjf2qUjrFN+kNoHkwgi
	 cNJxo7XTNwVQsgm3p3uCPLQLGC25FIMHzVkVcp6JzPsqFkDIY8RJqDKzWOxezufGbg8B+
	 6o/GMiDFhdNvnwA6WxnPv6bYnWAyCRDkhJl/M4xnrorkWimeIW0CAJ5n7hf461hBieSwH
	 8S50+Tbxy2BHh1yVmHkqqW47NmVPogk24ok6YunkiMSdRqrFB/gKJjd7wDaCvgmbWKv7Y
	 eL9mUtyRcasD7zDw9QLTIxs5XlUdZLQs8Nh0F+P0CQcyz27LIoPQLtZaMmslghEMxFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230040;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VPvU5jiP8kOylQXr2loa7D7GYv0rLi3nA5o7aeTxKpo=;
	b=O2FCiIfMMC1yaN6WPe6XDInodNzP+hcYSbbsfj+8EgqFeGg+uAnW5u5Sl/U/sWLYThB0
	 NJsrITfuK+UESqJ5vVUWxdTVPZpDlhiKXcRiiEgemQUEm+5Af1ajjYw9HrU5TLTqHjIZd
	 ekrqxRKOgM0zraJ72TaBTLocy5oHmI+Du/ElE2eAKr08UaKKd9wZafgXzuAo3YP+Nyh+o
	 GeY9sKv1KCbyw4LKudJk1iETkzhM9U7h++X01GT+NnZxSe0tl+zPok9mOwrv+GJqdTuS0
	 eCUHF5awIAxIZlKyvJhrKAEUGtrfWxx3az5v7F+XNfcMW4N5J9fqrWG+2QS3leyh0vg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F19571F00896;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230040;
	bh=VPvU5jiP8kOylQXr2loa7D7GYv0rLi3nA5o7aeTxKpo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l+Dg+jTVUpByzAVYt9ta7Td9Cc5Tw18eWRnTXZLKKEr6LpNEIVxCTd9rZQ+bbn53D
	 V0chTZgJfwQ1/dyWrjLa1/j/eQRUthdBaCR7bcYLkCDjCCOfDLvp4laqc7EQs7YzH3
	 WbcmmXusVVJjSkgvSc8vI18n1VQ1ywpxc7k8Dykfvim1Sdy5zvsDgbJc/TicXZ7zjX
	 ONCrW057t+OZ7gCM7YZ6BEZiTLoz19pWAN+2Jv7eavOTZ1Ro1zROuhhf8X3tDrf5BJ
	 STWyPKuvYpFUdpv0DOXFvTCdPxvNckovSnYKmWx93BQ/gh8J9zZexTF+fDNThxYNic
	 5zmfzY5KCySFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78E1B4F539;
	Wed,  2 Dec 2026 16:47:14 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Wed, 02 Dec 2026 16:47:01 +0000
Subject: [PATCH 3/4] dt-bindings: pinctrl: mediatek,mt6779-pinctrl: Add
 EINT registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-mt6797-pinctrl-improvements-v1-3-86e87235fcb8@protonmail.ch>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796230032; l=1186;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=VLVZWOCIB9YIe3oNrfe0VlTAQOdnt87mc1TlBV20RRA=;
 b=R8xdSEXfEAkIbtlZkP8pOW3X62NDuRBwXRgPOrHfuBOShmBwVl646YKaT7v4FNgisLEiQk5vk
 A6P+RPGTms5CxdE98r198d4+GkMSI+ysE94bSMAcfjxlmMqiU+UUP3/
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

The MT6797 pin controller has an external interrupt controller (EINT),
like the other SoCs covered by this binding. Allow its register range to
be described as an optional sixth reg entry.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 .../devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml          | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
index 2d394c7f7341..57e1f4e832be 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6779-pinctrl.yaml
@@ -206,15 +206,17 @@ allOf:
       properties:
         reg:
           minItems: 5
-          maxItems: 5
+          maxItems: 6
 
         reg-names:
+          minItems: 5
           items:
             - const: gpio
             - const: iocfgl
             - const: iocfgb
             - const: iocfgr
             - const: iocfgt
+            - const: eint
 
       patternProperties:
         '-pins$':

-- 
2.56.0



