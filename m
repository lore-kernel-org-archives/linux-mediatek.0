Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B894606A6A5
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 15:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iaUcoMuh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Thfr2AmQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sKo9PWbMNgojxN55F4Y6j2TUbcuE2VQSobYIr1CH5m0=; b=iaUcoMuha+EQhHySHifEgfb/SZ
	nv2rPK0Soun7I3rwSIZgt0NG8TgWZ3Lc5lyy/WPzp0NAOVish2aw7ttzJc8GmFVV41I32195+bSjJ
	AZ8f3cjYEKg/IyZeEy6tITLSH0Wzu4mjRyHG37KiJj5Y3XQI9QgkNUL4yas5wWxQv80J5bdj5qQAd
	lH9hnrsgxg7eZG3OWzN5COAk0xJNFYzeJXlumnnH6sNmqtUNnMiwzkBRoIpXXXwcbW5U3gXYaxvcM
	wTnSjnY6DN/LQBPZUhcSChnOSyN5QgnRtU35tbGDBxtjGxijCHU+LYUdK7KWqT0temCh8tdyMW+QU
	KS164zuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK06-0000000CX54-31XD;
	Wed, 09 Dec 2026 15:54:38 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK00-0000000CWvU-1n9n;
	Wed, 09 Dec 2026 15:54:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D477862618;
	Wed,  9 Dec 2026 15:54:31 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796831671;
	b=AUmvWdXofgMYauQlbyuV2Gg3fCEi5wF8EgXCj13dcvUtnh4fkmoOy2STFLQpYMWdROnt
	 AJA0P0wcBRhAllg1iKyCy8LVXFaAtXEbG8FFfbxxha+HEPV4JMR5DmVT4tGg/wwcvLhQB
	 u6t3EqzwUcLQj6TvalacuhnqFjn5G9gAWjtKtOiGWBGcup/LvvAJk6DebIi14tPHUaVl+
	 B+9rbKUzjUZZM+TNbfi9Smyncw7vvrw7pA4+UPWA8SDXDqQ9VPKeOVgvKFANUBRl7AtXm
	 H4SSuTNuGoWdbHLO0ecEgriXC9hB/JFXWOZjxgpx1xEGsxvwrxbEIpIVCU0nA4k87fA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796831671;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sKo9PWbMNgojxN55F4Y6j2TUbcuE2VQSobYIr1CH5m0=;
	b=fxEfEXjeBTB2qvOqEwIU6aYQW2m2fBJiy4vPajhQup99ZLGIXWt/HCS7EPEwBO94Zz6r
	 93aCYJzeOE2nVMnueLRw7ck8UR7Y3oRKdUcbeSFV8zChTlXo9Y4PqDROD39MKIbXc4Atc
	 apCw8o+wIU4TCy/7kKzRESbPE7SsUSPXGqqYnBZcB4Id8UpU+HozzVlhAyZ+ZTfFZ1IdA
	 7mmCyl+pJ9sFL8yzfvllUguJPvKdkxCEknxDAWqqBy92Ui9y60exd271WXRVMMK32768j
	 S3dF33Cg//K4uon16wPzFOd+1aPRB8bKrJTLijZahHek3XKimoEBRdBDEKyGKS1XOxA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E8A851F00A06;
	Wed,  9 Dec 2026 15:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831671;
	bh=sKo9PWbMNgojxN55F4Y6j2TUbcuE2VQSobYIr1CH5m0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Thfr2AmQ9iQKPLQJ5ok45YRjyBS5bhllKJqy2Cgsug/FobVgMIo9Yb4sdv1jD+Tdz
	 Q+tleGK9dJt1IKINoXBu0k+v9rsnjCVSsgKdOz41wPnhgVSjlvEk3e+xAHr0mTgnBM
	 H1YfP3pas3HbgtLP6QRaeA77mPx8w7p+wphG00taHsEPLRjV3xfalmzemdP+4N2cpn
	 KjFRJLpx4H/fuDXC1tv6HcDCY69PKKeN5V0+1Sp/7+ci+tPUfsPKXmGQhqaxT0XggK
	 aEzlz4Rdk4mGcVq9epT8Ypr0W/qhSvWTQ3h0oLn0Jn7iuBUEZbmiUlOMoO8qAcUl++
	 TDyhI4v4T0OAg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73E8351A0E;
	Wed,  9 Dec 2026 15:54:29 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 15:54:25 +0000
Subject: [PATCH RFC net-next v2 1/3] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-mt7620-ethernet-rfc-20261208-v2-1-e714c1853dd7@gmail.com>
References: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
In-Reply-To: <20261209-mt7620-ethernet-rfc-20261208-v2-0-e714c1853dd7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796831668; l=2726;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=Zp8cf4fyHTBtPpog2aL9c6Sk8iuw3oftA5vxDBN47Qw=;
 b=d3C/9/ni61JxODK4g7Ir1wIbLoIYudeenxp78niIxSMomZBooDBaWPGtNqipSYD3RlGODe0t3
 48uopWS6CrQAxrT8kEJotmlBsay1ojTzuVEiDimFyPR+Xfkl10FVJgb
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

The MT7620A/N frame engine has a single internal MAC in front of the
integrated switch, one FE clock, one FE reset and one interrupt. It has
no ethsys syscon, and its MDIO bus belongs to the switch.

Add the compatible and describe these resources. The single clock and
the single reset are allowed for MT7620 only. The constraints for the
other compatibles are unchanged, and they still require
mediatek,ethsys.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 .../devicetree/bindings/net/mediatek,net.yaml      | 48 ++++++++++++++++++++--
 1 file changed, 45 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aaf7..2854cd06f448 100644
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
@@ -137,6 +140,46 @@ properties:
 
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
+          maxItems: 1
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
@@ -473,7 +516,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 

-- 
2.53.0



