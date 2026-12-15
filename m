Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CE1606A321
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 19:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cFJo9BVg;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVDhJtaQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=; b=cFJo9BVgVaz2w2veIGSwCCmJNS
	WW66aXkinESumHgTC4e1Ia6UPjQBxAyfNXGUeOmH82W0JTP1DvQAPKjshC3f1dfXiYKlRc8xR/UuW
	L9F70EuAUh8KiK+zxreAVo+nF1GgcsDO9uTaaWCCgwF7E7zPJ1hQsiUCdYA/Y0J3VndO30sW6/bGG
	uU6SByd8p+h32ytKYKR1TeKri6rm/nC4uSfLObgJdxffiV5iwNG3uN0MY0d7UZgkVn0V0rnoGnuZK
	pu2fnYLnYuXPRA6XoXkMWMtOYWoyBJzoq1LxWd159aYHzqfg7GnHxH0FfPPvvN4nbz1K9gkVWr8UM
	Dk3/pQkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYb6-0000000BW5y-3Voi;
	Tue, 15 Dec 2026 19:54:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdYb5-0000000BW5e-17P3;
	Tue, 15 Dec 2026 19:54:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B4B84414AF;
	Tue, 15 Dec 2026 19:54:02 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797364442;
	b=LvQXM3pHUqiJJJV0F7qeT9+Zo4/V+u+GQgujguLP1GdtE8nd/zcKHr0qdnVslYGHhLXh
	 d/+pqXEHFjl5Ba57q8ZkKMU9L778mjxAs1pmCYnJ7YHkY7gohTgl4lCypbvIKSaT5k15I
	 XGomtICpShENvWbKLehuJsDMOVecZRl8dFBTocmcl0QkgvyQnPZerPbGDuHO8O0QiKs75
	 iVf8uJ70d8WD3d7NqJPwo6UJj89HvTVURNyPISvSUel9M7DnNDxiWykc8AZox86QLmE9r
	 pCJeBEuFWaEN9xZeoVvHIoQC/4ipUflJcdm/cX3iryic4D+qzLhJjiN5hQnNzkqs/nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797364442;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=;
	b=etjwVjvY41rB0MmUFAeuABKJNLX1ndjias2ucB8yPOB8IsFGae5+IJ///nj4kWVeiutR
	 qol9VzGvKJ7iU6GnOL2pVhqcj0uB5wO6qZLLAYI6XHFIaYTdvszh9CV2ArLxTPw/1jyL1
	 5zwOrLUBKLVvbQhFFQJS6jPWAWG89mamb1oKCLQlXuUPtInWXWILgrcrsMGIYrouINV3A
	 DBLfQOSUZPe4fOg/c1/eBYqJhl2xAUGhSg4m5lBZ2dBYpo2UyxUv44e9yT1adgw7VqsV5
	 vrZisSEIpe5HavddEDMFTX6IN7BrzwEhCLh8nT+MDTIyUBp/V2fxYPZjClPdVG+ArEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04DD01F01565;
	Tue, 15 Dec 2026 19:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364442;
	bh=GMBHfQVtj9vDmC+B4xGXT7D01tAjvdOeHq5F4TmbE3U=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=oVDhJtaQRug9LVbKFnuhKXX9J9q7VRabDBWEPhuqmUvwWr0YRY+j9uvYraY5o6Fj9
	 QIBIiidvLMOWwbZt/BifX7eOAiqnzuq4LtfSP+9hona1rqeDtP4RFGc6YoTmboRAtq
	 GwrEkvlyW+Nk1m3ipSgp/wG3I6uV2mL2CJ8aqkc1kF6NEpKDdxOzDbZ+6m/iImmGWa
	 X76GEWrJSn4UodCFOiEeG5BA7zCTa6Leya5oXHYzxW2UJg70phRz1hPVob9BltciUZ
	 vZFBtigihja+dSLzNtXFzyysV5FoEuMeAZHido8j+LIJ6ftqN0yUpxaJk7WXrWvFOI
	 MihXbQccgS6TA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 862E75430E;
	Tue, 15 Dec 2026 19:54:01 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:54:00 +0200
Subject: [PATCH] dt-bindings: mmc: mtk-sd: add mt6572
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-6572-mmc-v1-1-70bebd084917@protonmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NTXTNTcyPd3Nxk3UQLw0RjMyPLZEMTUyWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQC31Z6VbAAAAA==
X-Change-ID: 20261215-6572-mmc-a81a3629c145
To: Chaotian Jing <chaotian.jing@mediatek.com>, 
 Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Wenbin Mei <wenbin.mei@mediatek.com>
Cc: linux-mmc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797364440; l=1736;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=+cmjTcDbGU2bKD29312zZqi20hNeMFNPfFpX6uSOwtQ=;
 b=S83mlRdbAVZkF2XqVeY+gCEUhsPieiz34THkcaQnhx9W3o6WHVGDEBKjFTC+yAArsRaxVucCj
 yguX05yJ8FJCu3cmj7RwFU0FKsRyAD9TsQPFAcYsu3GjEUy2fxmfCO7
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string for the mt6572 MMC that is compatible with the
mt8135 IP, but doesn't have a source_cg clock input.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
This change was tested on Lenovo A369i and a few other devices. eMMC
successfully reached HS200 mode, while microSD also correctly
initialized in SDR104.
---
 Documentation/devicetree/bindings/mmc/mtk-sd.yaml | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
index f2687a1f4812..129a332c93b4 100644
--- a/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
+++ b/Documentation/devicetree/bindings/mmc/mtk-sd.yaml
@@ -30,6 +30,9 @@ properties:
           - mediatek,mt8189-mmc
           - mediatek,mt8196-mmc
           - mediatek,mt8516-mmc
+      - items:
+          - const: mediatek,mt6572-mmc
+          - const: mediatek,mt8135-mmc
       - items:
           - const: mediatek,mt7623-mmc
           - const: mediatek,mt2701-mmc
@@ -257,6 +260,22 @@ allOf:
         reg:
           maxItems: 1
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6572-mmc
+    then:
+      properties:
+        clocks:
+          items:
+            - description: source clock
+            - description: HCLK which used for host
+        clock-names:
+          items:
+            - const: source
+            - const: hclk
+
   - if:
       properties:
         compatible:

---
base-commit: c688a972baa90e00b3a1d0a58433cda484c885a9
change-id: 20261215-6572-mmc-a81a3629c145

Best regards,
--  
Roman Vivchar <rva333@protonmail.com>



