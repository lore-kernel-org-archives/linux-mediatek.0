Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D32A606A687
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 12:03:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aVHTH1i4;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjNDsWez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=; b=aVHTH1i4hI+prj
	wiWjGaX2t0wtY9eRnc4SDTQTHTkxvM7DzUEcaC4nhFKACr2ZSOOl8Im+Ov/VXBC6j/fMWdRRAKLmP
	5yHITA71ii5lKBgCkUsGdHKS81VVuMY63hnNoO7t6Ui9u239Nm4PpB8553G/h0cJEBUwqojO3Chda
	XckAuIF4ZjJTqYsUiAIqzS+gDCk+aC1bJKEjlanfylwCUSMayU3jSZNbr46IMqqMsO07G1bhDut6u
	r/GrcRcIY2m4H7y/eyVwa+wYrrR4s1JzYXNNUMSuDUdiPy0fGqqmF2eGMDoxLczCYSQkHGnAXobWm
	00pkDUN1ZdFi7geA4nmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XL-0000000EVXV-0w1p;
	Thu, 03 Dec 2026 12:03:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ5XJ-0000000EVVd-3n3m;
	Thu, 03 Dec 2026 12:03:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C2D4D45963;
	Thu,  3 Dec 2026 12:03:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796299420;
	b=2i894WS41VwfzZOptlM4yIztV43X5rBl9l3FB1zPbJ4kGJeNhEGi3YW07V2i59lUD0bT
	 Ypp8OxmtLQ0pn+Zu21sWg5cFmaLTUY7fw4RxhaAnzhrpeBYB9zwwArM4fgt1ur/Dc4mrb
	 DIfzTYViLMRZYdjrKHsn58MnAe48av7Zrg66LnCPh3u+sTP9F+qfBzOOnnLfWD7ZUh75V
	 QCth7ErtTWQg3AMQnD3HnTZEocyWsvkf6Z+Fwz1UbscFz41b/MLmr0HqS8/QE7CLydn4o
	 EoOuLcEA5AIjjlZvA18H4egKNAKWnkN5vEL+tDO2NaDQNdCCrtaOZdf32UdGI1Xe+Dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796299420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=;
	b=Jj5BkKwJfpNZLXaxo/5hmihuy8uIJjaHDPc+Ao9a5xXSkvOyRuZb/caFx/QcC1i22sdQ
	 fGozslcNM7sKlFD9adIxMbT7jUASSHJLNIgYliPltGQegBihHg/hJUxk5FXx/lPfWsAbw
	 9AwRW8WPw63Q/HH4bRttlPYj7u1nsvVJVSO6wLDApXF/M0COne/90HAyJqsKt/Tw9UrWU
	 TcC61wwU6PsKz5mK+dnRBxea2e7FLLwffDBXhbNLhwsMXCRIV+9q7eFa56YY/ZrGXLKc2
	 3JwIOOktumZn9Yus471EBsXi6FUhUbWIg43jZR/0pW+mCbjUYnMBobz5uDyuDT3r5zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB88E1F00899;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299420;
	bh=1Ap+svRU+01GwyfpNXcj9HBLlyy5WUNxlxJdGRIcFhw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IjNDsWezaEjr132D6uotKYKigQeE0Dgka9BwiDtoJ8WSDdtCVxZ5qpFtr1W7Fag71
	 2Lpk7z7F7diXOh/eLulqogK4FJ0x/N9puocM3cOiAspmlSYVfpvXH73jlGEAhLXm9e
	 UZnWyd7RL5LIoJ9oPdB+DdPNxFMsgqxfnbqHnn6k2plKEZYIJkm7v0QbsNKeSZ8tzl
	 SVZ3MU76kGm9W3uWNJwpqhA74Gq7J/6Ssikz3MKneYnvYT86/Jl25YXlRRRrdq3waU
	 aLQkWYHFZ4aj7dS20TdeJrSvG/yPQMR7H/CGE8T1qXURYU+unXxOW+6booPeLXBeXD
	 sazNes9YGw6Mw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 789404F964;
	Thu,  3 Dec 2026 12:03:38 +0000 (UTC)
From: Ben Grisdale via B4 Relay <devnull+bengris32.protonmail.ch@kernel.org>
Date: Thu, 03 Dec 2026 12:03:26 +0000
Subject: [PATCH 3/4] dt-bindings: thermal: mediatek,thermal: Add MT6797
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mt6797-thermal-support-v1-3-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
In-Reply-To: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch>
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796299417; l=885;
 i=bengris32@protonmail.ch; s=20261018; h=from:subject:message-id;
 bh=SXkGpfqus55aOb1UqSNBpYNN8GSa2EUojXpyUybQlt4=;
 b=7TgxEuzxihDNKNC+1KUMkVmyByqhhSPRj8dvkw9j7L4cAVbXXcMh79qhPlIdXF6fBYManAQMK
 6wYacTB9exBCxa4HOOoBkeEV/yaOCcAzeND2IwC+dU0VJaJAF66oh6U
X-Developer-Key: i=bengris32@protonmail.ch; a=ed25519;
 pk=4ewFRC2yNph/tXokHVzIDlgOA9Hxecf1AlBuD4eOnaU=
X-Endpoint-Received: by B4 Relay for bengris32@protonmail.ch/20261018 with
 auth_id=1233
X-Original-From: Ben Grisdale <bengris32@protonmail.ch>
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

From: Roman Vivchar <rva333@protonmail.com>

Add a compatible string for the mt6797 SoC.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
---
 Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
index 7bd0955e6d04..9f85d37d925a 100644
--- a/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/mediatek,thermal.yaml
@@ -24,6 +24,7 @@ properties:
       - enum:
           - mediatek,mt2701-thermal
           - mediatek,mt2712-thermal
+          - mediatek,mt6797-thermal
           - mediatek,mt7622-thermal
           - mediatek,mt7986-thermal
           - mediatek,mt8173-thermal

-- 
2.56.0



