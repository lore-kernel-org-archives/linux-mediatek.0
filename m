Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC3606A333
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 15:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pcGkFM3t;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwKXdDrs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wUMSnJCZ/y49xxOM2IfkKzKKb/VlA1oG7l27QE54AKo=; b=pcGkFM3tIlqVMLdKsyY8pAXgBr
	ChxLgvabJgAUYZp5V9g0s14bZzV2dNON4+8fdVDoPgtLeSd2PbuJc/zfj7JZ3OpRoOZHDz9KZfufj
	vn60kP61UslzgLvejVVl+QPh1zaI9ioo28yOzwexzKesJNvZaxmD1BGjDL8+1v3rXOEiSiKX9gnG2
	SSIm+GlXZb2yu7DWXKsTvctMKwiFf9ju+y8fNDTVuA/dvFw1ocSwcbb6sKttDNtMQMVNCk28VSTmk
	KBhnp/blgIJbJ/HXR/fpqGJ23RoqCBXEccMfj0x8saqs3DaOPWRl1+645/pcjkVIA9nv03rxXMPDv
	oYLOrz3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0y-000000050f7-1lUp;
	Sat, 19 Dec 2026 15:06:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0Y-000000050Vy-2PAt;
	Sat, 19 Dec 2026 15:06:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF21860F30;
	Sat, 19 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=nQWYNz8HQ39GW7EV5PFWvRSsQ6guZz8M3hmrMs/ofQg/X/R/J3EoT0vLHzghyEmegaaE
	 fOJwVHBpnmgxBxMjkpxD/IzIpQ6ul+5WuCTpRe9nW9F5jIpzVGlGIEi7WwEUUys3lDts7
	 sgDzL7RzeT6N6ukI44K43Hc5L3rtjgAoyOS/GpJ6sn2ZIZVfvP1/UZ1Oh6zU/KqG+v3e0
	 Jflxg21N8rQ43OoonhQihNteqrVjc1qcCi6ftSmESZjYs0lFDFUthViiKAzNFsDxOUeW/
	 CnO0u2UrUJ9IfDXL2UdhFSNrf4EbZwKbbsHOWI/6z3f+UPfxCeS/M73+m7hBCSbQFHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wUMSnJCZ/y49xxOM2IfkKzKKb/VlA1oG7l27QE54AKo=;
	b=BlQMd4Volq9JEMlSw52/hHLGGLOKX+m8/AbgNC3j94QvIOVBgz1adN86i5C8x3tKxIqs
	 kMVayh6/fw9gEd0dM98urD08UVJC0NHPRBBg3E9IJQrMEwsdQu9HQNDPiXEc6pzw//g1m
	 af7sOzKsL9pSKIZIADldRC1XHQUftdyNA/HqjzlEYhxHe+4TqEktzYscT+5Fj3UqVfo5W
	 Y4BsI1aV8fRUfyP4ZLYMb3VPHGI4dXxNiDXMh9znKjjQmu8drFhWKy5ARnDI7zkkieYkb
	 CCjBgaddYsz9Xwyy8XOZG3FYbENeut/AG7a4Wshgcx4o2NcJgjwh68oo/e7cfeUqKCQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5BEBB1F000DC;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=wUMSnJCZ/y49xxOM2IfkKzKKb/VlA1oG7l27QE54AKo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OwKXdDrs8R+leipLUlWuNIg3BfiYq1ULhZyUqJpdy3V/0aF2kkno78g0XOQfNYbWG
	 MXFnraFk+0EXUYKPKSFLKElXUUwGy1JGpycQA3qPNz9ALo19b9hlcUwjkaFAkeZ/0d
	 ssAfBpkSbRgzmc+09DybeGnrVEz6Ubyri+tsPpFTE1bg6ihfCX6iQEMglzx6NtcQCC
	 7F4ntVEFVtywe96D6XFnC/OOZ+5unALX9h6X1vTTvP8CUf376xL1c4Em9WwrA0Gbey
	 zTcASn62WZJdjYWPhheq798OKhUM+2R1gUBRjeIY+8Q/9UIymf27sJrpzDCM1YEDQZ
	 a79+72N4s8SCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D8B2F55903;
	Sat, 19 Dec 2026 15:05:59 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:04:58 +0200
Subject: [PATCH 2/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: add
 mt6768
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-6768-adc-v1-2-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
In-Reply-To: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Zhiyong Tao <zhiyong.tao@mediatek.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=966;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=AaXBoF77QZkuNGvn5XzDWSJw9Ye8diSKfmSAQ3lZsgY=;
 b=cYNmdGqPmXrMA7QWC+esDBtbFAWzysvyRqfY35Z3ZjXTynxXJQfmdZWuCf8p9zhSI4iNyRSbm
 UAH6bx1ol4fChpcc7X5pYmggWcOpkkJYZKAB7ag2Hi/6YKszUEQOXRJ
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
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
Reply-To: rva333@protonmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add a compatible string for mt6768 auxadc that is compatible with
mt6765 IP.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
index 7ca7a8cdce51..a5533643ed8a 100644
--- a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
@@ -28,6 +28,10 @@ properties:
           - mediatek,mt7622-auxadc
           - mediatek,mt7986-auxadc
           - mediatek,mt8173-auxadc
+      - items:
+          - enum:
+              - mediatek,mt6768-auxadc
+          - const: mediatek,mt6765-auxadc
       - items:
           - enum:
               - mediatek,mt7623-auxadc

-- 
2.56.1



