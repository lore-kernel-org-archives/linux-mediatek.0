Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35CEC606A32F
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 22:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yoqUVz/9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8K0MxPx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=; b=yoqUVz/9niN42PntjfAlB536sj
	pH2p2sMUgaQjCxdjfVfE84Fcb8ZIrfkEGVIrJ0rM2AIF9MUlVhmb0RPhh4k6oMIIhL+gHZeh18RCY
	xzuVNtP+flNq4N9FCORW2FMMZA5nzcfNn/X67os7YqIGQfs90WY7JGaurP8ipj6QGrULGrPMGXE/I
	btUXmui9BHNyIdjw8jbYNDVZq12sIh17Cv8tlxtsM557h3mg8pD6Sbdh3PA1v6RioEsIEZtLM9elQ
	PWe9s1teeH8XuD9SJDBwwd+MJpqRvqa1IvUqt4aJoEbRnlzgQ6DvHc5EOjBI0U+MNujLKGVJOzw5U
	5AV5py/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc96f-000000025IY-3xWc;
	Fri, 11 Dec 2026 22:28:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc96X-000000025Af-4AYe;
	Fri, 11 Dec 2026 22:28:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 56CE3623E4;
	Fri, 11 Dec 2026 22:28:41 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797028121;
	b=1zet+3yirTds6TelImceVXxidU1EVCywXkuNURtQDSvbLFJQFNx57cvFVa8B7Q8fvdFe
	 agIzYJRJ5QHxMKZmZ3gKfmMjziquONSta3ShWiTnmMJdjuYFXOp/iu/T5p7PuCFeVTV6s
	 s83Jwgt1/3eF5YQb7p069Xlf51GTT/HA35wbBRB8OTmB01QM6vKwDAVBKkmQNViwNO0HA
	 vdGaRH4dJTE5KfuMar4ZEWdYEOSIdbPvXPeAmKlWPiRwPyPhxlmPU/hmHtgUkGHsswP5R
	 aOp/mcJG7uxgpd1jVXo20IieryvwQX7zzTC1wazq6r2MYwDtLTjgS5BFM/OWUkqQ45g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028121;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	b=IRbdZgFT2IBVeY5YAxN8E8bs8J4rwX0zVxJtUnISx9YBUtfveU4NxRbEBtFhQlFlu9+5
	 Ol8D7iobAcHPByWXCpWCFXZV2Hd2XL/s0F+nRt028J2lOUHGY3gg7swTIeqo7b43FKHcQ
	 7386gqhKC2Gb96Co914yINe/JyeZXDrN+BEOyvh/2oX4YHFlvBwwLEIZZ1rLfMMZJrM3h
	 yMzPMEcisv4dzkrjKsLXi+QZ9aPjvEIomLNRgZMofsj0tq1fC1H3xJmy1akaomK2V5ZDo
	 BxZgSXM2oScnpoGsb8L27X26urZ1OtLOqsJLpUuqXDlulJW9N/GuXp5EBP/pHOCMLzg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E5FA1F01566;
	Fri, 11 Dec 2026 22:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028121;
	bh=M3em/F4uGSu4W+IWZGxUNKVTRDfeK3y+QfJIzTUKiAw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A8K0MxPxt2Qz79SM4rNXiwd60sGLeYT9/jOKL0vjD6WVi77OCN2V0CArS1b0zbPZ0
	 BD6GcLSEUK9/ib5SRVuAEWEJVNKeKjo1+o4QISN74NqGS1v1QejbhdZieY7SJpyzW6
	 OkRK9reKvokXOh5ZxDTLTDCx+7zhY7sgTTknCm/tlm6l4ONLkuJneRUnlM1yPjlLCK
	 W6H3C4/eWyHyMJU84tGiM8klesJwd6NBXOksVzSV7x9VVOrmlX3bt7ElV/ffIJEnuj
	 OYnVJGIDb6u0Vlz5kAW8mEZ0l04EEbPREbkKQtq7M+W37oTCbFCE8riwWYhHoTrtkZ
	 dEuw60+jU28rA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8B9552B3A;
	Fri, 11 Dec 2026 22:28:39 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 22:28:39 +0000
Subject: [PATCH RFC net-next v4 3/5] dt-bindings: net: mediatek,net: add
 the MT7620 frame engine
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mt7620-ethernet-rfc-20261208-v4-3-9c7c415f278f@gmail.com>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
In-Reply-To: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797028117; l=2945;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=6v7BhAQJDkXu/v3k35CglhvpeDgLD4/iWpS7SzylbDI=;
 b=mbVVuuZFJGbT6rU7EN7wyiZAxMdbR6t4EUGd3Si1be6GYVZLrDJvhi+ZLYHfht/Y0yJ53yvkM
 ni/5HphjYobCRjCsQEosedscc17O7Cr64saJ/TA3UqwkLSUDu1j/5+j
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
 .../devicetree/bindings/net/mediatek,net.yaml      | 55 ++++++++++++++++++++--
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/mediatek,net.yaml b/Documentation/devicetree/bindings/net/mediatek,net.yaml
index 6bbd83c6aaf7..856922178d19 100644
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
@@ -137,6 +140,53 @@ properties:
 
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
+        interrupt-names:
+          maxItems: 1
+        power-domains: false
+        cci-control-port: false
+        mediatek,ethsys: false
+        mediatek,hifsys: false
+        mediatek,infracfg: false
+        mediatek,sgmiisys: false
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
@@ -473,7 +523,6 @@ required:
   - interrupts
   - clocks
   - clock-names
-  - mediatek,ethsys
 
 unevaluatedProperties: false
 

-- 
2.53.0



