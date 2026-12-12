Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E237360A2611
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 21:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMNuzhJI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJUZ188J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=; b=tMNuzhJI0VBUqXQoTqPyhezSDg
	PqIBG42op1c/WXfVVf4wJXN+y3wil7lVG3TKnaiTBc+78wyj/rseUUaZfi4kSnF03hj3gfsketEpt
	ENikqEYLtnA1KvA3kvi0ByYvwZ/4N5ymbRUhwsE0qI72yM6bK8LGShLYSX7jTLfLGoOLBeWCv/SjP
	AEM6KpYRcYt5O0+rDWtV5je90pIU0UBCHl/SVne9ed/PaFgA8M/f8JVW+/dvDaqX629jltIksn5wT
	IzLB8v3UxM93Kz8+06nzYnYioMfREj8GamfL/3HAcedjuLqN5slsd9PXJoarvQm++eO3LFG5GEuUm
	TFhSp4yA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUnZ-00000003fR5-2eWR;
	Sat, 12 Dec 2026 21:38:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUnT-00000003fMX-0WCL;
	Sat, 12 Dec 2026 21:38:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D7E7452BE;
	Sat, 12 Dec 2026 21:38:26 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111506;
	b=tUctR5GGmxvvtjQMe3Abo0G4kC5kk4pJPV6fiEbtSBASCZrEIiNPU9DEByp7DTrqrEis
	 zSjpVB65R3gQNmPyzJkJ7RKKbJATtFEnnpkipVoAujCdXxcX4SXhTeCo0An5VZ6TKkS9n
	 oK8LPfTOJUQ34dW3YQz4Ewu/0Oa1+lIIoapcP5jWD4d0Qh2ARoR7Gqe2n/frwBIdsxb6M
	 d8OdPW5kkpG8DhHqFMlx3LzjSnbaMapwY4fXdh43lJo9MulHOI67upvcxo+Dfy7FZcWQc
	 E+ImlfdSY9TFdSy0GK1IzSfB3XbBP9bKQQAAB1SANkVyDiIDvHS3LK3WXtnYvHieZCg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=q1QFfIPQYXv7lsgQb/Hh+GLUlEqMyD+7j9OhpIi0GWJT94QpIfTxs6BLwleoX23MQDCJ
	 xXa1Ri4RIeGoc/Ep7xZ43+Rqtg/9gF/5JzXBBrStiseIE8aa1J6ei+ocfonWMBvNfkYGh
	 7+I9R6VoL3SK+V/n5ucSjBU5qj7K8/L1/4LMVlFSreAdzGP42yYp36vCLUmaYj1FwemFM
	 DmiK5ySYk0OW3VaR+UTByrkoR8vBg/2xiMlXYyDiS28xQSYv6A5RH9eN4l8xTjymKw1wP
	 4O085e2hCVJbQ0Bac6cT5IWyOLxczzKo7KP5EQmgE4dagGSIZQD5THmtWeY92NjR5+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33E501F0156D;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111506;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KJUZ188JIqqrXkJSDP3PcGvpxIIJljyE2p8fNrddllL62ew6r5h66p53TsX2CWd7I
	 Kz50+6/N+srZCKJEv8XNHYTxuMKx3Y+GksSCw9VvwxudfnB4qcY9glNCcprCPV4UMc
	 yiXQ/DgE7+ZQ9lWyw40WOAcq/THi7mlZTTRNcTd19YTlVgq3uiBX7E4bgby3clzcPP
	 NeGyRlI0ZlHwXYGCYfifBV0Erg6trO/8UidMKKx/dfWPu0qGS9gfsEP8u6ZLT+7VAP
	 RMrcsAiggFuZdwajIb8lxyAKBPXxigJrl6WuVuucIc9Wv2ZN9yItti35HNfC5HEXqT
	 +PVyRYFl0K2yA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B391E530D2;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:21 +0000
Subject: [PATCH RFC net-next v4 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-4-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=HK+0eRZEMLmTqjnwgBGoEJNdpJm0MuyDeOCrB1N7qZPGabWIzJ04CU/6rE6c0W9NjCs4SfJoH
 gmx0eC8srIbCPbR6HAUpURG/hkEZuVdkH+xQSVGZKpV5GG6toMdoNk5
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Describe the switch integrated in MT7620A/N: memory mapped, five 10/100
PHYs on an internal MDIO bus, a link interrupt, separate switch and PHY
resets, and a system controller phandle for the pin and PHY mode
registers. The other compatibles keep their single "mcm" reset.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../bindings/net/dsa/mediatek,mt7530.yaml          | 50 ++++++++++++++++++++--
 1 file changed, 47 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
index 80cda7ec5cb6..41cfa3fa87a8 100644
--- a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
@@ -27,7 +27,8 @@ description: |
 
   The MT7530 in MT7620AN, MT7620DA, MT7620DAN and MT7620NN SoCs has 10/100 PHYs
   and the switch registers are directly mapped into SoC's memory map rather than
-  using MDIO. The DSA driver currently doesn't support MT7620 variants.
+  using MDIO. They use DMA descriptor metadata for CPU port tagging and have
+  sixteen VLAN table slots, one reserved for VLAN-unaware bridging.
 
   There is only the standalone version of MT7531.
 
@@ -76,6 +77,9 @@ description: |
 properties:
   compatible:
     oneOf:
+      - description: Integrated MT7620 switch with five 10/100 PHYs
+        const: mediatek,mt7620-switch
+
       - description:
           Standalone MT7530 and multi-chip module MT7530 in MT7623AI SoC
         const: mediatek,mt7530
@@ -164,14 +168,25 @@ properties:
       reset line is used.
     maxItems: 1
 
+  mediatek,sysc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      MT7620 system controller containing the integrated PHY and Ethernet
+      pin configuration registers.
+
   reset-names:
-    const: mcm
+    oneOf:
+      - const: mcm
+      - items:
+          - const: esw
+          - const: ephy
 
   resets:
     description:
       Phandle pointing to the system reset controller with line index for the
       ethsys.
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
 patternProperties:
   "^(ethernet-)?ports$":
@@ -273,6 +288,35 @@ $defs:
 
 allOf:
   - $ref: dsa.yaml#/$defs/ethernet-ports
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt7620-switch
+    then:
+      $ref: "#/$defs/builtin-dsa-port"
+      properties:
+        resets:
+          minItems: 2
+        reset-names:
+          items:
+            - const: esw
+            - const: ephy
+        interrupt-controller: false
+        gpio-controller: false
+        mediatek,mcm: false
+      required:
+        - mdio
+        - mediatek,sysc
+        - resets
+        - reset-names
+        - interrupts
+    else:
+      properties:
+        mediatek,sysc: false
+        resets:
+          maxItems: 1
+        reset-names:
+          const: mcm
   - if:
       required:
         - mediatek,mcm

-- 
2.53.0



