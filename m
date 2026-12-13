Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80ED9606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 23:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mp+Ioc3U;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c5+yKqdA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=; b=Mp+Ioc3U8dv9C4KgCiPao4fqYQ
	f0wv8aBpb8NkcXNI3CKBvsCrEdPeA3nWXKu7TB3orcs2Q4twsDKghaXNg7K6nF2udho+WgJNopJ4u
	zfmYncURO2q3OsLUlm27Hp1nA3zmX2FzjMxh/uQPB5wjXfag1QdIw+k8FAuQ0UbGAQLDuKDp+BZ8B
	KQAlqNRew0AuNjDnwzYD7sfQEjlSyVgsS+/tE44OmJrimAaPhbtSe8OnJrQn2LHaGGEpyJcEDJez2
	gAayG6FIUWqE3VrU9sF7yYuDH/hFsMAAHc/k/OvjaGHFmvEsVaHFVANS6Uq51shN+MX9bkupJ9ttd
	ktl+o9ww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctFy-00000005s3M-0LhN;
	Sun, 13 Dec 2026 23:45:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctFQ-00000005rcn-3hiG;
	Sun, 13 Dec 2026 23:44:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9345244559;
	Sun, 13 Dec 2026 23:44:56 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205496;
	b=A/TdCIOE/TP3VXQYhv6AWI5Bw+rgFEUB87Q08MbLj5iAqQmRfZpG5b3DRm8aSOd4mJV+
	 6NnLlIHE2yC6CQ/sN3fDpV/ypUKQjgxWP4IJ7FKO4HJNjyGq2MH6oDSfYiA7HLddzYPb0
	 t3hHN3pGLTtaA2oiyLibUePcxgpZSoboWqEIn4MXLtTDN8faTmlLNwe3Lnm4khQNROunk
	 AGcUZYmdurWWB+UFsTxhVF+mNEWWq3hMz3QvV2XE1b5KhmWQw1VNmtj7vMbPnPKeJUj/S
	 QBiwOL55lPxR/qYeIJW2V9NrwXHpVgVwDVOUhQnupvv9Bk/zYPpJGlPDNAH4XArBhbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205496;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=;
	b=P6wNFrBJlPLnWGjqGcyE8SvocJ2iSZeskhRRnesiMnvRb3GJS3eFdYFzsk4xcaH8++Sw
	 9v1hJiahEnsBNKrqnizw95FqZ2xwL7g/S9yfGXLQNFhZUseDtd+eHptTiuk+qlqB1Bi79
	 ZbH0P7Vn1QQ+cZvXKbsyDoeZ1I8hQHI0kGZbwBM0XeS2GWI1sl22yTU/81ypNtn5NkT5A
	 UvYFcYIpB2k4LOPVaDHKJ1XXsMOzPONt4YBRqrtJBw6ovH67F2wu/MJ9Iy0o28OocKAp0
	 p5ENMS26N3SinV6DFHsGTR/YKIJefmPvccTbe+n7kspW55wRQB4c7a9uqimtfNCQzOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1D9851F01566;
	Sun, 13 Dec 2026 23:44:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205496;
	bh=ucgdWLb2n0oZ61ufrTxa+Q2vruzCJGKCacsYEb70Fro=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=c5+yKqdAxFjPeo25noz4YelWUE5h05eJEFNl7Hrd11b8iAgARsvoTICLhpZr/Ho7p
	 EOUFF2RMbLWvrxH9MLgIs3SJzxu29OytjEkATmcJWgRWAeAb/yrfKzjGcLaQZE0XBO
	 HHTmufjxAYUeYz4SHMV7TWwdHcmXk3I8JygdGg8S+8yWv1UlFxroUtO0TX7O9MR5bM
	 QkIZh0dQ1zOpj9Spt/slqR6mCLbPU3/uWdsandcfnedTz9otgD7m/r4M4qbl2l9o7T
	 UfPJAsIcgadzlHuFJVZunZOhRnbC1PFluNMQUV7T8Q8gJb7xVed/79YpJf4Jd9T5EP
	 giqYlLUNL1FeA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 992D653792;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:53 +0000
Subject: [PATCH RFC net-next v5 4/8] dt-bindings: net: dsa:
 mediatek,mt7530: add the MT7620 switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-4-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=3813;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=aOc2tC+GTSFIiQtFIne6Zz5TK6QUrYQsQJ/uPHBzdhI=;
 b=Xv7zmlrBagXcpwRzH78ur4DmLtgrrU5KdvuFkDkvprq2urEEBlgCxT8TsQel4Q6wHCFybeEFw
 sYuNfRgzWovBowwN53FuV+GTP54mrwc8RbHJXLFtNMBERkdW+5weY4M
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

Describe the switch integrated in MT7620A/N: memory mapped, five 10/100
PHYs on an internal MDIO bus, a link interrupt, separate switch and PHY
resets, and a system controller phandle for the pin and PHY mode
registers. The other compatibles keep their single "mcm" reset.
Reject GPIO resets and GPIO or interrupt provider cells on the
integrated switch.

OpenAI Codex (GPT-6) assisted with the implementation, tests and
changelog in response to Sashiko review.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../bindings/net/dsa/mediatek,mt7530.yaml          | 58 ++++++++++++++++++++--
 1 file changed, 53 insertions(+), 5 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml b/Documentation/devicetree/bindings/net/dsa/mediatek,mt7530.yaml
index 80cda7ec5cb6..43f2c9aa8376 100644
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
@@ -156,6 +160,12 @@ properties:
       Used for MT7621AT, MT7621DAT, MT7621ST and MT7623AI SoCs which the MT7530
       switch is a part of the multi-chip module.
 
+  mediatek,sysc:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      MT7620 system controller containing the integrated PHY and Ethernet
+      pin configuration registers.
+
   reset-gpios:
     description: |
       GPIO to reset the switch. Use this if mediatek,mcm is not used.
@@ -165,13 +175,17 @@ properties:
     maxItems: 1
 
   reset-names:
-    const: mcm
+    oneOf:
+      - const: mcm
+      - items:
+          - const: esw
+          - const: ephy
 
   resets:
     description:
-      Phandle pointing to the system reset controller with line index for the
-      ethsys.
-    maxItems: 1
+      Reset lines for the switch and its integrated PHYs.
+    minItems: 1
+    maxItems: 2
 
 patternProperties:
   "^(ethernet-)?ports$":
@@ -273,6 +287,40 @@ $defs:
 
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
+          items:
+            - description: Integrated Ethernet switch reset
+            - description: Embedded Ethernet PHY reset
+        reset-names:
+          items:
+            - const: esw
+            - const: ephy
+        "#gpio-cells": false
+        gpio-controller: false
+        "#interrupt-cells": false
+        interrupt-controller: false
+        reset-gpios: false
+        mediatek,mcm: false
+      required:
+        - interrupts
+        - resets
+        - reset-names
+        - mediatek,sysc
+        - mdio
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



