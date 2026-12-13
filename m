Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07ABA60716C5
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jbRWHrgQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjverknS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=; b=jbRWHrgQewV+NT2CqbRxSzgZlp
	U6Mx43JKw4OTxrafv9ZFH8j6IMp9Nuhr8ULt9pWCzV3kjlI1+Q+PfxM8WVysyI/QukTcH+IpxJCt4
	ctoD6oeRqTEBjsnJRBBHn7R+JUq+WOAR6KvUfhP2aXqgMlbtRkiMRMSa3BWDTRteTGL/zkYoITmAF
	MG0lviGp6cfVpmMwQEgEWsbd1laWbCmPkh8VdLPQiYp6u7B359L369Wh/yG6M87vQFhHylJDov29d
	F20d6+XnkG3OXgXwOulq8tGnEjc2z17+FoHgU0y1DQj0PdwfoTEocjFgLmkaH+FLl6drQ4Yhlu5ym
	9TKU+vKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf3b-00000004DJd-2WIG;
	Sun, 13 Dec 2026 08:35:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1o-00000004AiE-1fS8;
	Sun, 13 Dec 2026 08:33:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C9561612BA;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150835;
	b=iNuBQjuOl4zjcxAWB42OlXc3orjMhlvQpO26PWJHPvNayA0FYBSKkO3LJNIutTjpJdiL
	 y/FX/FWp/gx00JTGLJIH6dGdoyBCGrJT8bXT+/8rItPC8MDOOGUu07eSy9kAqJO39GO4r
	 L/cDdVsMFu9p4y/jGGk3DHC4BpC8Jp9ywc7w61wa6+aJ3N6M4ngHF7/NeJTtDtjkggV73
	 MWobWZSf+5iA4ojFEjMt96vxUuOxmCtuZt11uilMqJcche1htKas8Yzz57DxKF0f8lr7d
	 bihIUje3btTfekDQ3w0BTryivAb4UpeuNyBMkvZLBcaOYESGyFkZtql39Nyo6AlRgDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150835;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=;
	b=Ne8W0HGhJSOMFNfPpBH/1C9B1Dmcw1rpPPCFUjAbBelRbWK3/TQ3ti4B/riGqdstK340
	 un15oawoM00RvdZWeu9GQgAWVK4KQzaS8XdY5eeRAQHcvZ6xCzvp/uMvPpBIQlv8P5s8e
	 AkxgkuN1J2kBJOK5WEGxlt38GZxBV1Ksa1L8IY7978bptCEauIE/taEe1iZQMopf/MEfL
	 S9oNnL8UqcGwo3fODIHyvfsLXy1ul2Cfbf8/G0xO2iCKTj87xj0ycLyBXGXDjJHsESN2i
	 Cvirf+1cf1B6npel1x5FHMg6f5DyL62S3rhM/MhWapV0BuKWDDCpoRQ9WOj6GQlaDtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29FB81F0156F;
	Sun, 13 Dec 2026 08:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150835;
	bh=Xcw4Y5VnL5A3zaD0tcM/ca5oafQh1ktOiIfcVX6enTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XjverknSTReKo2gIZyR/b75bImBgfK+doThwuLg6uPl9X668kgSS5PNxofwajSDni
	 sRDGEp/kVX32caEeIAVBlFyjzu4dkG8ZuTKA7ROVBlqibeDumKV96jZ2KWRufF5t2q
	 juTIWWJwLETRYul12A8YYOOeE8lDYaCaH9vTce+c9DaMwUUie0u/HbXmBZ8tjjQqIT
	 GS/21XwVQgMirK7nsnHmAn7kwz1JD32FUmwbErcE5NF8d3ft07H530S1jfGtIWciuK
	 R8TxemBGR5PyrACkWVyDJ9TRxKaeKzm8+aKnP/dUMvRRM9FrP4D75VXIIaAKVcFYAP
	 oExg7jnQnWtKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AD07B53302;
	Sun, 13 Dec 2026 08:33:54 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:54 +0530
Subject: [PATCH 1/2] dt-bindings: i2c: i2c-mt65xx: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-i2c-v1-1-2fb1592c46cc@yahoo.com>
References: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
In-Reply-To: <20261213-aries-i2c-v1-0-2fb1592c46cc@yahoo.com>
To: Qii Wang <qii.wang@mediatek.com>, Andi Shyti <andi.shyti@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150833; l=1992;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=tj/w2jSE3+OzEdW6/v6ZyYs9AR7SEpAxeJwxzLOw1hA=;
 b=7A3Hrkda5DH9kcvRIVN8sxOo2Kqu5AF4lOjcvIBWCJhT+J+AXDqheELiS+WYBGvkIJX5RHb1/
 vMlZa7Aqt91CSFAra/CsA+BH0JvtAV0iDku6bOj0TtjXy7Kz2jJVobE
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

The MT6983 (Dimensity 9000) I2C controllers are compatible with the
MT8188 ones.

The MT6983 also has I2C controllers in its SCP (System Companion
Processor) subsystem, with one channel for the application processor.
That channel has its registers at another offset, no DMA engine and a
16 byte FIFO, so it gets its own compatible, with a single register
range.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml b/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
index ecd5783f001b..fd148429b21d 100644
--- a/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
+++ b/Documentation/devicetree/bindings/i2c/i2c-mt65xx.yaml
@@ -12,6 +12,18 @@ description:
 
 allOf:
   - $ref: /schemas/i2c/i2c-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-scp-i2c
+    then:
+      properties:
+        reg:
+          maxItems: 1
+    else:
+      properties:
+        reg:
+          minItems: 2
 
 maintainers:
   - Qii Wang <qii.wang@mediatek.com>
@@ -22,6 +34,7 @@ properties:
       - const: mediatek,mt2712-i2c
       - const: mediatek,mt6577-i2c
       - const: mediatek,mt6589-i2c
+      - const: mediatek,mt6983-scp-i2c
       - const: mediatek,mt7622-i2c
       - const: mediatek,mt7981-i2c
       - const: mediatek,mt7986-i2c
@@ -53,6 +66,7 @@ properties:
       - items:
           - enum:
               - mediatek,mt6878-i2c
+              - mediatek,mt6983-i2c
               - mediatek,mt6991-i2c
               - mediatek,mt8189-i2c
               - mediatek,mt8196-i2c
@@ -64,6 +78,7 @@ properties:
           - const: mediatek,mt8192-i2c
 
   reg:
+    minItems: 1
     items:
       - description: Physical base address
       - description: DMA base address

-- 
2.56.1



