Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22E4760A2606
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 20:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=br/HVkOu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zvig9jw0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=; b=br/HVkOudTN1FCqvkf81EPs02s
	n2sGgk2mcmQKlXZCihoV+CfzqMwUP0gb6k5uyTh7EWmXYCzLE9iC62n84B5hqWBWYlHIR0p+/2tNm
	QEupj7BMs2cBYu7U+L+JBnjmlniF4jSvhFdR68P3y4sHiV7cNI7uZ9Gobj33gkJEcFaVOD4WXWx42
	zfv2rUXapnulUe1Xh6+IK9uEiKWaKZkcFns+zMR6HvRYOaUl7KR2w8sVsx9PZJGjQWXzpfSsuiI9E
	+H+EDKGj8281IH0XAyH+LF+yAD7lIqkRF+kD0Xh5iEXPBskMcCa+1F360U9nU+bRRzeM00sgrs+8I
	bvLLauQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yM-0000000AHim-3N5g;
	Tue, 08 Dec 2026 20:39:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yC-0000000AHeY-1FCQ;
	Tue, 08 Dec 2026 20:39:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E85024198D;
	Tue,  8 Dec 2026 20:39:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762367;
	b=XjS7vK3g6G/3TXP6CwX3IUmApxjfVSVvtBzx6ZwKIwx+EZPjbhbW6k13lIKDq7o4/Cj+
	 t2ytE0w2EyRIA+e5hRsPr3SzQApNioR+CSDeFOHOGB/Xyg4lYP+rqqXkHikO/Mc1Ae1EY
	 c440RNOzLHxaf7giGJXiFHe/aN7cMauEPxrul6xUTQ0zbNFwp1b7RshqeVlzQpsMrPm/f
	 OzIG/zTT8XG15GbW79Na2iB+ctkFZeQnQOwJxqdY085VT1DwhH0XvHfqoUAHWtxURHnuK
	 iwRzm8Isb6ltp9RJyvETkU3wIZGGUQTvOpnpkJwL5UUPFW02ssWtlfZFDJmwpEiQ8og==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	b=2O0NyMT6pRkYuf+ijnV2R9PvVw6Fy8o8IZeXunqRBH15ZwoW/HIC+/i1Hy5ycgblNQt5
	 I2sVyeb+GGzp1kfCeOIzGW2jcfCgQo9yTe5444lYbuZyp3V5BS4S9gbljB+gOi4cEbnuE
	 FNumT60IawXaax8oJtUO51l+mZZ0j5GA20VqjQUPbj6IVnrhtGikEKl/Y62E7y8RG8Bey
	 EeiHokGLHmonoBuisyfJkmfCa2EjtNXdR/vzbvhOGy5piF10e845XwjYhp+RHP8z1QXRY
	 m3efBb3a/LPnFC6qo4QJdUAM5TTzAz2QnPMU7fNDrFtgtyc7SyquIjlgsNdCjeQ/M4A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCBA11F00A07;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762367;
	bh=iNG7+RicuaVgs7FVtiZ4QkNiVbEhRmNCfMAUbA6qUTk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zvig9jw0LogBPX07huOtQu5IUBZI5nRJ96dtpa7+G+l21UXwNNaH3IzyhpbYyvtkc
	 +WDzdm7Q779kzdlzLVXR+75h1ZZWmkzPpqYypZpRnoI2ScBmwwPy+rtR/krU+4Y8Eb
	 pjUoCs1uiSgDw/5TlOGT1FpJgFf9VC8A9Sjhx3LKcqzw54HVJouNCIg6KC7D+SquVX
	 x5ZNh1KRWZ5k9Rorn1CvnjbbZSHNtG2gB7UsJ9gJxbcd8gu9rL5MF1HQrv7LHARur5
	 awiIGEkJadVD8dpFw6z2EtKQNISD0LvRLVD54fSwqfg/o5pjG/N5WdIztbIxOiy5AU
	 fbetcnHfpKBbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 487EB515A4;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:29 +0000
Subject: [PATCH RFC net-next 4/8] dt-bindings: net: dsa: mediatek,mt7530:
 add the MT7620 switch
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-4-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=3097;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=CFu5owSIQvNS1/MgJBcjyaSDN12WfKBcWdY3Mc/1lh4=;
 b=rcYaQCNnNtl4Z9lbdlkqoMPaBrxgSz0HG4v1vaq5OdEkOYixZknNFgiXs5LEoaNCHqbVxNyzF
 uFSfdZg/Tv+Dz+AyhbsTNW03w4vuw9scrweGTbbF1/Yi7RX8fgm+jCD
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



