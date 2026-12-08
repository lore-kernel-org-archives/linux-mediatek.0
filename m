Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76DDC606A33F
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 15:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PseLJez1;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbtvVpOC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sOjJPQY3HWskUbAARFebpPOr7tHHHj7JO6/yYgATmn0=; b=PseLJez1MQtLx/Zf8uVe4yenZo
	Um8BbNbZhqW4nneE2GvaANwTPULIBKuPkTzfmd/654/hSuvNWZidKN8yQ0zVP5sYh6EiD1Hrel6l4
	3CuCoqm6k4h8bBrVt4ubGC0h/C33ZLgvAtc9hA7z6nqTVfY667HPsU/l3JdSDJFMK0+FQ0xgxVK1j
	3dUt95zVo0IEjgAp3gbe4lHmCy8pVegQwb4ePd6fDI5DwCCgFRZZVRAr7/GEdKPm9Ine3guXUTepP
	I8u/cNWoKAYa83KrMSrRoPE13ou2mSiEitxKOYFfjgatdcqse1KmIhkM9q0L/KuwlBi7LMw52WAXt
	MHa8EsVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxOf-00000009TMH-0hQs;
	Tue, 08 Dec 2026 15:46:29 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaxOc-00000009TKZ-1ouj;
	Tue, 08 Dec 2026 15:46:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6462062683;
	Tue,  8 Dec 2026 15:46:25 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744785;
	b=twB7WrG83CnjlfymvahcS2Ws2ayvfw4IU46H0LoHJc/YmUymeV55gRpK1DZ+OZ75OqWz
	 zOp1VR4zwLFH0Q1Eo3jbxGB7QXfZrAic1FhJqre3q2+XT1JTzirok83mMriSxWcDYTqC9
	 uERAhmRXdERKig6gFkOiSXJwNwhGpAYyDn6WQE/XbEBDQYV2uaWSvg6snp67UIsKf4Iag
	 lRGfLHJpmt0OsQXMGvmIvYIf72nZkpsp0G+7d8Jl49KZmXeUOhEVXtC5M+fxEWh0Wdp1B
	 +wToIEmY8YkYqIgYAcAXquX1UU/vPaRfR4iGdJATvzQOk+D+BNv9Dyhs7LQyEjHlJeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744785;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sOjJPQY3HWskUbAARFebpPOr7tHHHj7JO6/yYgATmn0=;
	b=Jw3urPPnpA0PozTcLYTANUhRc0GX+99oJbgQYlN7JN7QLUG6MR9ItnzF9UmdoetYl93a
	 r0+JL399A+rfc2M69p/Z90A275LAKivRpu0cWdNgvyckkyIpz9yg/Qrt/9/Dlu/UGuoNF
	 IDjg9GWi5K0vGQIPUfIWZ6DUK0QN5rnhbKKI+9GB3zABZx9LcF+rr2wzstrbwsiC6tJ2o
	 YEVSQn8NEUE5OhThGqRxdCKywAaSJDvbFx7qU5OsLN4yBOJ3s6ltK4XVt/NeKBlQ13znG
	 eejk7V6t25cCrWzpVIzK/rcMIMKfaznzMKyoxYi2IQlYBCi2WXoXeDKrE2dPCQz1Dzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2866D1F00A04;
	Tue,  8 Dec 2026 15:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744785;
	bh=sOjJPQY3HWskUbAARFebpPOr7tHHHj7JO6/yYgATmn0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YbtvVpOCQJ7r1e+2zjDmteeND2VqmjugUbol617fLnoVN7qzYLAhZlcIuAuIXvzxP
	 inKJdSZEtZitpoi8Oke3wu7zXgto7ZF/b/vz26nXhzlmaOgE6p97mvGo1FMLlH2QpL
	 5zZNeyeWKcDS0a0k+pvCiHfuJ8QHtmEq76wA+cVKXhSurfVGf9fUHdoKVB7HjtSJ4v
	 v5hUCpduw+on0S6Ra9nXbtXmH5xY79mqCWvZqHhQdVbRBLtgzU4y2XGo4nqVijXqfh
	 V8Ib3Ndj1oVf4yVmIgpDTa0jT0fiJKTRNSQGtDT467tqEuCgI4lbu0QrcF2RV8vpcc
	 JTwBzwfj1oYCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AB763513D2;
	Tue,  8 Dec 2026 15:46:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:46:07 +0000
Subject: [PATCH RFC net-next 1/3] dt-bindings: net: mediatek,net: add the
 MT7620 frame engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-ethernet-rfc-20261208-v1-1-44b4251d6e6d@gmail.com>
References: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
In-Reply-To: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744782; l=2747;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=xGW94g2YmGUv7fZmGj6Io278mserQqtsKJpTQFnijjw=;
 b=81vbo5FCynv2CzpGjzXzkswAaesxBWByljXgcQLylj4sYrqIh5Fxwogmqpk4YVoywUiXX9WQt
 /n1o2BwxKO1CKphhZOt+xQgsWVrCsCQZC38a/0XTE0usAmV1LtmehXg
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620A/N frame engine has a single internal MAC in front of the
integrated switch, one FE clock, one FE reset and one interrupt. It has
no ethsys syscon, and its MDIO bus belongs to the switch.

Add the compatible and describe these resources. The single clock and
the single reset are allowed for MT7620 only. The constraints for the
other compatibles are unchanged, and they still require
mediatek,ethsys.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml      | 49 ++++++++++++++++++++--
 1 file changed, 46 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aaf7..ef8e98f3e914 100644
--- a/Documentation/devicetree/bindings/net/mediatek,net.yaml
+++ b/Documentation/devicetree/bindings/net/mediatek,net.yaml
@@ -19,6 +19,7 @@ properties:
     enum:
       - mediatek,mt2701-eth
       - mediatek,mt7623-eth
+      - mediatek,mt7620-eth
       - mediatek,mt7621-eth
       - mediatek,mt7622-eth
       - mediatek,mt7629-eth
@@ -31,11 +32,11 @@ properties:
     maxItems: 1
 
   clocks:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   clock-names:
-    minItems: 2
+    minItems: 1
     maxItems: 24
 
   interrupts:
@@ -58,9 +59,11 @@ properties:
     maxItems: 1
 
   resets:
+    minItems: 1
     maxItems: 3
 
   reset-names:
+    minItems: 1
     items:
       - const: fe
       - const: gmac
@@ -137,6 +140,47 @@ properties:
 
 allOf:
   - $ref: ethernet-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt7620-eth
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: fe
+        resets:
+          maxItems: 1
+        reset-names:
+          items:
+            - const: fe
+        interrupts:
+          maxItems: 1
+        mediatek,ethsys: false
+        mediatek,wed: false
+        mediatek,wed-pcie: false
+        mdio-bus: false
+        sram: false
+        mac@1: false
+        mac@2: false
+      required:
+        - resets
+        - reset-names
+        - mac@0
+    else:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          minItems: 2
+        resets:
+          minItems: 3
+        reset-names:
+          minItems: 3
+      required:
+        - mediatek,ethsys
   - if:
       properties:
         compatible:
@@ -473,7 +517,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 

-- 
2.53.0



