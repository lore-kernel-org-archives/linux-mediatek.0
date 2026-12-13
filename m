Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 856EB606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BcJWFJDR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJNyL8ke
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=; b=BcJWFJDRYZsqBl85JWgYGn3MIo
	36Vwj2WIGXXA4HtXNrbE5ylXoFXO6kvg2nJdjR/CIrp7eIhTve+xlzLIoplCjglYfXUfc5xmzWUHm
	pJ0wKyuO1KXEydLG+UvID09CYW4I6hhtrUPgk5521fu5AMRhTWD4cqzEz9lgOkuFR9YCqRPZvF4i3
	Wcn+wSGwwynrNInyZQiZKPMhZP4QuysNEvyqf0D9EZ+jbtUnfFAkYgAcRVvgs2sx3xHKTwTtew+q2
	o6ZHcsifNazDpZp0Fu9dBb8GXKSF9jFmr4tjfOVm07N9M0ITezi6MQ1QBlntA2WuwtM1XXowg9WsM
	5yhMNurg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf7H-00000004JM5-2J50;
	Sun, 13 Dec 2026 08:39:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2w-00000004CV6-2G16;
	Sun, 13 Dec 2026 08:35:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 43DB5450CF;
	Sun, 13 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150906;
	b=nhzeRw/xQmyUzDqvSQJ6SXdQdK0m63N+FRAkV0WoOsmo5fZa9Sc2J8u9+vTzVKdVlxGe
	 OFgXFQcLDEM+nYg36SYU16Lr5D2Hhd+xO0SxIVx52q4Oaih9TVS4/hNIg4+l+cnU0asZr
	 eNVorGEag8Ps4fDsYMHlVlOtz9FNfZibug3xf2sepjdK9l5VQiiMXIwad2vdhbJyGBJlD
	 sDcjC4WU8jXt07rgHd1DaC8wH80cHAxgiFT/EAQut4qF4XB0bSXiZjVYWX3OELAUUesLM
	 Y+BNwGdt6+SoG9uUN93a+8b8MlLxwBvUnC7TLTwGhcSaQXRzB/Y5ghNJLCg0wojCCxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=;
	b=E4vxRw6KMrSn/j9oMZKaIlQXNa3HBClmDZ2kqbOv9BMZX/r/cvPbsiVUKAyOCHpe14fz
	 b+IXwozIaBe2I9cQ2UApJ4iWivbcLb+c/NuFhecptLLP9b2PD0XjXERLd/7Byrbt1TzHe
	 VakrpY3SXJqmfZ0WAkTi4hNqa9lBhpZ2VpUy72+5iDpjGwvRM62JkYON07PVl4LhLJPE5
	 Icksdzh52LKaP8LCpO4I0pFKPigqhOADF69dfVhId/ECAgyCO7fz98dIO06N00hN9LLqA
	 vjXoQZD4r8KeokEUqGbL8bhWNfn7+J6xVBvzC+TUhswuj5ipHggqdv1RPY3I4TkyhtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 160691F01D5E;
	Sun, 13 Dec 2026 08:35:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150906;
	bh=mEWypKuf8vN6Cnfjz8CjI0kl6q7Eo0c6lGW8nt/H7VY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NJNyL8kepcSvqi4B7mVhZiDJ3N4IYkzG9A9OjmHqYU1QTUdtXP8eFMime4z6UGp4c
	 Gahwx0wIzqcc1mSpLzJIUA6AJngBgLgXjVjOjNHRQVf1LZINeQ1YDT1WqX/BL9VutV
	 OrEsNlvY4fZ/e/O0AHvqIpFsZ2Gs7x4q1Tu6rNzpX5iDIGlVBasWyHpfMT8c/tmkej
	 wkUQc64cy8Rbf6rGNCZqyX81p6yb2bvDnJ0qMBzATkfLHibDXDItSxxxvbRacpgrrj
	 THnxc4Pg2oqeRBF+zKIT0RCF/xEvQXgw8NFuRCHcwEun0Z0tnihQ268fertKyo4Umx
	 Z0fkUUWUmnD6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AAF4533DC;
	Sun, 13 Dec 2026 08:35:01 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:05:01 +0530
Subject: [PATCH 3/6] dt-bindings: media: i2c: Add SK Hynix HI1336
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-camera-v1-3-88d84cb310dc@yahoo.com>
References: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
In-Reply-To: <20261213-aries-camera-v1-0-88d84cb310dc@yahoo.com>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150899; l=2232;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=MqvPB9pyIyG+XPSKB6yCW6bRfbuOKMQtidgJ9baeAP4=;
 b=edMTLLsmuav072oQzQzoZe0s/kjDBX41r+rUT1Q5ZFDE1YUk4yARQ9/vikOjktM1PAnHzwHWY
 xYAVRdZPB/gDnc5dNjY8bEUdt2zY72yWsF3Xmu3qCUY63kiunUOIukp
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

The HI1336 is a 13 megapixel Bayer camera sensor with a four lane MIPI
CSI-2 output.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/media/i2c/hynix,hi1336.yaml           | 73 ++++++++++++++++++++++
 1 file changed, 73 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml
new file mode 100644
index 000000000000..6fd0e36a88b2
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/i2c/hynix,hi1336.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/i2c/hynix,hi1336.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SK Hynix HI1336 MIPI CSI-2 image sensor
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  The HI1336 is a raw Bayer image sensor with an I2C control bus and a
+  four-lane MIPI CSI-2 output.
+
+allOf:
+  - $ref: /schemas/media/video-interface-devices.yaml#
+
+properties:
+  compatible:
+    const: hynix,hi1336
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description: 24 MHz reference clock.
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low reset.
+
+  vddio-supply:
+    description: Digital I/O supply at 1.8 V.
+
+  vdda-supply:
+    description: Analog supply at 2.8 V.
+
+  vddd-supply:
+    description: Digital core supply at 1.1 V.
+
+  port:
+    $ref: /schemas/graph.yaml#/$defs/port-base
+    unevaluatedProperties: false
+
+    properties:
+      endpoint:
+        $ref: /schemas/media/video-interfaces.yaml#
+        unevaluatedProperties: false
+        properties:
+          data-lanes:
+            items:
+              - const: 1
+              - const: 2
+              - const: 3
+              - const: 4
+          link-frequencies: true
+        required:
+          - data-lanes
+          - link-frequencies
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - reset-gpios
+  - vddio-supply
+  - vdda-supply
+  - vddd-supply
+  - port
+
+unevaluatedProperties: false

-- 
2.56.1



