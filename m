Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05EC606A332
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 15:06:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RL8knWlu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ftk9xILd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:
	References:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=; b=RL8knWlujWdaRw
	MoDzAIIwtGDxkS3nlIofZWbMp4/u5FmC5An+2VYdr/wmBjhZzPidkMRvBnrE+A0AeHy5hL5LUpPDc
	EzFNMPQlVzu6g+VIy2lG9J3vfembatCkgckq9QTiogLC42V7hRM5DNC+ktqFP3c8Vte/YnFL4iA1F
	3KqhXzPs6L9IDOA2TxVd3gteU3/nZddMQ52lF2Id5MeyvOE0pJZJwNZH3p8k54e/RzYt8Fjvfl8ni
	KPUggwVHcz71ttGSRokMzkdI/NmgPTn+ICFcJQYllPWk9NGwYLuyf0krGJKw8Mgg0I2af1+GlvP4O
	H/mDr78MBK/haCntDG4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0x-000000050dl-1hd1;
	Sat, 19 Dec 2026 15:06:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xew0Y-000000050W3-0uif;
	Sat, 19 Dec 2026 15:06:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EEFAB43DE8;
	Sat, 19 Dec 2026 15:06:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797692761;
	b=qs8eLF1K9MDk3xmWJJfLbPJyDK+jeS8ZNPK6cIqEq+0Sy4v78iuv3zX5WH4q6MqkbFpP
	 el7LJDlDDMKAfLDMZPJNboeKpbAlHV+rbj5n+8pZ2QqiKeQZIADmwo6wgb1AA3/bZGuJy
	 78Xpw3XbHSH6561Vy59V0HdiAFNw0GOlPq505OM0wsIJuqMHrTjwcw4zUKWxLx2FuK1fP
	 qL2pSIMgJH3WtfySoMfeiTkt8+FaDQYGkT4ZKFNPuyMLlESiOyc0SMbjKCy5FnkTcpmTV
	 CSP55yHRW/VE/+2oN8C/aXGvK67ELTielDSHKveOSUdvzSNlYvl6hxkI7Vp85QirMdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692761;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=;
	b=qrbNReJ2pH2upkV+bqDGjMkofAc+kJhX+CJ9Vvcek7ytWdsp6aGTGaZy+IB/cQa6+Lni
	 C00DZxw4n1DUseTSbn57wd0rWdO6xXkaodw6PwLtK7jhFfB5wDuU2L+b9hh4Tqdge36Sq
	 eP0CLriHBv/e76RoSSwJ/L5uf8tyb9kGNIwf8CCpc2qN5l9Y+Y0itB21T7YQ6d1YsNpHJ
	 WmJkKBc+L0/YVLBISSxHBvBkJD02ZqFu0NhJrbjAwyEeIwOY6JCVclBy3BCui1jVjw2XE
	 gw1qt3b9hQi3dhKYp974Ob5OX/HaYdYB/aLW3jocSxU7rt9H91jqv9LlfNNxf7DTi1g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 210E11F000DA;
	Sat, 19 Dec 2026 15:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797692761;
	bh=qbXNF4VUdxQ5HXYPchIfIhBlxx5WpaOqTpGCI0w53Z0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ftk9xILdRSCcCRbd0FTNW68oQNVq+o00b8TKNn/QDyvuoMzhpSTBZAY1Tdylm6QTw
	 x/s+V7HlPl2ZlfjFwdkExEJS7oJ+Nb14X6uXrOCXLgjTcu93MRErOTKh4fv4meAq7q
	 Bvj4yDguULhssYsTgG+MW10txqKWggX2mHRL44KvqzROWEUHSxjgOOhFEWZIXqHptL
	 8fMSnPd1f5k79V2gnfSeJhvZpolkUYgElvLVrxyKnsNq278R7psHk5F+56BXIIw0PO
	 BWvlAJCDUcvLkYaUBb1XKe3MT9jd2UPrKGcAs/CJuMAxkDMasJPj2H2p1MhYoBhHox
	 mqhdNhKPVrxVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FF86558FC;
	Sat, 19 Dec 2026 15:05:59 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:04:57 +0200
Subject: [PATCH 1/4] dt-bindings: iio: adc: mediatek,mt2701-auxadc: Add
 support for calibration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-6768-adc-v1-1-6f05e5eb6d37@protonmail.com>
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
 linux-mediatek@lists.infradead.org, Roman Vivchar <rva333@protonmail.com>, 
 Ben Grisdale <bengris32@protonmail.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797692758; l=1448;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=ZUl33UmBp5XUfyD/O4oqcdi0M4mq20frwNYaJlyaXu4=;
 b=xBetmNRlYqQhzQGMskQeiP5HnwM6qWVHLNVEk3Mbw0AvLdHoHTYvmUxNF0UNBLqztWzXuU1rr
 XjBbX618bUPA748IQ7jUyQjDloP7jtGox8HtsUZAI7sD4a+aFXx4/s+
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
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

From: Ben Grisdale <bengris32@protonmail.ch>

Document nvmem-cells property that provides calibration data on SoCs
compatible with the mt6765 auxadc.

Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
[rva333: drop nvmem-cell-names, add nvmem-cells bounds, reword commit]
Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../bindings/iio/adc/mediatek,mt2701-auxadc.yaml       | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
index 750e1e837fb8..7ca7a8cdce51 100644
--- a/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/mediatek,mt2701-auxadc.yaml
@@ -60,7 +60,10 @@ properties:
   "#io-channel-cells":
     const: 1
 
-additionalProperties: false
+  nvmem-cells:
+    maxItems: 1
+    description:
+      Phandle to the NVMEM cell containing the AUXADC calibration data.
 
 required:
   - compatible
@@ -69,6 +72,19 @@ required:
   - clock-names
   - "#io-channel-cells"
 
+allOf:
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: mediatek,mt6765-auxadc
+    then:
+      properties:
+        nvmem-cells: false
+
+additionalProperties: false
+
 examples:
   - |
     #include <dt-bindings/clock/mt8183-clk.h>

-- 
2.56.1



