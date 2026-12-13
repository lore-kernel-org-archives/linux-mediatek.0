Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308CD606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=viyXO5Xb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJ4r9Sop
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=; b=viyXO5Xb/vwlSK2/tFswZKug5e
	deqWJ4FemclFS88LVwKDZjVgOvFaxwEegk04h1++cncwmiVRkLX9mKnYVp+tm3//rYEmcXUM3wPJs
	3/8U6YSKFdC3OFwL4J5fm7GmYdC6LvIoo1PoinPQferRGyffnyKhV7N0vxu9s2iJfmKjNy8S4aXHb
	MKAjH52Oc+OGC6bzvmc3eUY93RX4YD8UToZTCVSXG0xz+peTxjKR+/sZBOMcP1adO+xwbcysLYSmi
	mie0dEUJncRjNTZ4EglMDvE99DPTE3G6VMLMAlM841avy10NJg9B7cN9XittAl7p43ennhtGSB2YM
	Pe1gudCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf7T-00000004Jsm-2FWw;
	Sun, 13 Dec 2026 08:39:47 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf35-00000004ChK-13YN;
	Sun, 13 Dec 2026 08:35:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7EAE618DD;
	Sun, 13 Dec 2026 08:35:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150914;
	b=yKJnq+wAvu3KSHUQ8nsysNgovQ6lIqfOopnoLN5sn0vSi2pLfIm5Z+qT1GaKL86pJLxz
	 qIh6J1vQNrpPphZNviO7nmBu9yeBdR2O/EQ+kUrkDUWM1XFpiL9CfGGupHCNUB7uEkTDn
	 9iPezh5Na7S7lqmplf7p41EHfaSSGiMZyI2XSZvQQ+f0qrON6Xy7yhMlPm6WPqhvvvAJw
	 YR8zvw02UT+Cr18CTeW06gP6hvRCBR5Hf/ThoKdfGAXgwSXPt+czFCcXYRa2O+8AK8fX+
	 TyoNeFmtsdAmhT17Qt5wqIbdpRlFMvdYZxrmaujmM02DAMJLGTCU3pESUhE0b8VR/dg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150914;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=;
	b=zjxc68D3/d+W3eL8wbaEHLQ65PygNfCWXqO24lRdaiviUhv99cDekEiKZPMFDiW3Xa9Z
	 KoNxD2KMAI9NBSkG4NAxVaxAh2WWgYAe2G97izm6/GSPzceG6Ci82zf/jRW7jNqfXcNW8
	 SIyrVi7N4qR8eeOtAzNcOJHqGVJuTqfV2SGFQH+AVVkcfq6vIS0yYp/E9qFIcZBlLfKha
	 lzU53aq48WQJfFAqNk+NULkNcSqL/fV1XCnGNg3Bh1iXQa4RP4dt5T/gCM4SoXHco11iO
	 DFvgrk8O6vL/TjQRBeqQz6K94dk/vwObTcfdE9fa0CG8wr2kCnxuzeEobrMwYBx2/WA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 984481F01566;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150914;
	bh=I0OvlOKDKTef+afK8RiCzRf497rAg5hbxDOxQJ9jM2M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hJ4r9SopPtXGcqnHk5R/VOc38jWL2SzWV0sOQ206BG3XP0t3dGVFkwlGPQRVBqn/F
	 qRWf8v6qKOm80VVDcosmHK7qevLUBuv1vFnNmgCAfeIL6ttDyUisCPZxxoO4UlVmNn
	 /icPADqkVQKvX1ULBCWPhx+2T76PSUp9wY/KwAhbTk9Qp0wZMGDPFRHqpspjy5dtwV
	 eqOoPLooSxTgQY+wq/bv8Bf+LAXkov60m0JKUGtCJFq950D/PAQiL3Hs9WnKAlQFZW
	 xAiIpoyLgvaMY3H76F5p0LZsvHYEQ7pKbFiydBYOP3OW+uHHl6d4dIfUZrZ40FgPH4
	 BEPuyXxVi34og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29378533EB;
	Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:07 +0530
Subject: [PATCH 2/7] dt-bindings: media: Add the MediaTek MT6983 video
 decoder engines
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-v1-2-29d691be3039@yahoo.com>
References: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
In-Reply-To: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=2946;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=/0R3K5Qf7ywVJzO9bVHC4TU3RPGk0KR5exdsMJ4ZPXg=;
 b=0LVjGVwr+Dk0dmB6J1veA8HQ4e9loNwRAjVFHAblMvl5Oyc3aLLOzhrqnyWT7xLPOA42ON4KE
 tmOXDGUAf/yC2eKJSlQrDnIRJe5ywBymY4t02uXk739VZ8W4p9mde6o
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

The video decoder of the MT6983 (Dimensity 9000) has a latency engine
and a core, programmed by the VCP firmware.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/mediatek,mt6983-vdec.yaml       | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
new file mode 100644
index 000000000000..b421a24b65fd
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/mediatek,mt6983-vdec.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/mediatek,mt6983-vdec.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6983 video decoder engines
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The video decoder splits decoding between a latency engine and a core.
+  The Video Control Processor firmware programs the engines and the host
+  handles their completion interrupts.
+
+properties:
+  compatible:
+    enum:
+      - mediatek,mt6983-vdec-core
+      - mediatek,mt6983-vdec-lat
+
+  reg:
+    minItems: 1
+    items:
+      - description: Decoder engine miscellaneous registers
+      - description: Latency-to-core racing controller registers
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: misc
+      - const: racing
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    minItems: 3
+    maxItems: 3
+
+  assigned-clocks:
+    maxItems: 1
+
+  assigned-clock-parents:
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+  iommus:
+    minItems: 9
+    maxItems: 11
+
+  mediatek,larb:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: SMI local arbiter that supplies the decoder core.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - clocks
+  - power-domains
+  - iommus
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: mediatek,mt6983-vdec-core
+    then:
+      required:
+        - mediatek,larb
+      properties:
+        reg:
+          maxItems: 1
+        reg-names:
+          maxItems: 1
+        clocks:
+          items:
+            - description: Decoder clock
+            - description: Active decoder clock
+            - description: Core engine clock
+        iommus:
+          minItems: 11
+    else:
+      properties:
+        reg:
+          minItems: 2
+        reg-names:
+          minItems: 2
+        clocks:
+          items:
+            - description: Decoder clock
+            - description: Latency subsystem clock
+            - description: Latency engine clock
+        iommus:
+          maxItems: 9
+
+additionalProperties: false

-- 
2.56.1



