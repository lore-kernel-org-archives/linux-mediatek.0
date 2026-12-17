Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABE7606A339
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 05:22:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IxlRx9lA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H1p+uLeL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LDW6nshI5gBiYkhWJAmPs8OUOWWtDwur4/wEo4DABAY=; b=IxlRx9lATgYERSPZHmxZNUb/cS
	Pz2L4wSOmXsUC1xJIJfOwg7DQ2VvsU618UmSwfHvgHNRF3ekdM7+jIOOVmy81lTU/yIZxBrSKYlmt
	eQCy7aV+DK3bowziHRus7vjvAWbmp8NEdJWYk8cqpJtruQVBL4/2VBJjxVDEk/EkieeTzOrbFV3Lv
	KyKYq60GM+6/bJrUFGtD59jTZDqBBn0p5f4zR6LEUOwobsO207PnsadVKVWpfRjorbTYFjJ5REcYd
	WIcgSsToRqr9Ce5UIFA53zExW/VtlCuqsdI95HAtdZR8XhHtvh9RUcQv3s6ST+TgeaYLI/xVUC/GG
	9JqKomGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3x2-0000000Fj1v-0LTN;
	Thu, 17 Dec 2026 05:22:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3wz-0000000Fj17-1b1s;
	Thu, 17 Dec 2026 05:22:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B04A846815;
	Thu, 17 Dec 2026 05:22:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797484964;
	b=mIXVU2Vgf2m6VSks2CnGurSIge78m3e3XoBr7dO42bfI7jQBp0V0+Qa/cYWwqk+SGiOf
	 Qdj9ZnGKLo8H+kEeBIbzHJLuejH0eVyW8DTdMAHnJ3sYBPQrOhh7JOnVrVDRpJXXKCPPu
	 g047JgUV6XobQrBPXG2AnsVFkwyMB6L+BMsi1tgTWTUC6ky+O+z+yRWwgqudEC9Hv+v9A
	 +ltOcnBWWU4CaM4IquIxyxDCRTi634gHt3l8jL/vawsYO3WRHP4cCM4+EVmzmFw9h4bl1
	 MXbylesy3vUbgG+M2SBrE3wv0zhOrFqODMMMV21e2kJgLjFmg9NekrAusH2TjMIqP+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797484964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LDW6nshI5gBiYkhWJAmPs8OUOWWtDwur4/wEo4DABAY=;
	b=h6jvsvh0Q6a/U6+UjqbTqh1tJQ2bLnSxRNSFiRwWolvbzA0qr5CV5U5fpmJOszitqQLr
	 7iC4dB/1fT43dGETQE+v/zL94QXGSuRnxxt4keKEJvnCs4WYBAzJbs2FuIak6QkkDxBxR
	 isHoMJc/z7fJ5T8oNCYEd8gNf51abWdT/nhbX87v5TeqNHQVUvnTzThoc2DI2BIBWPHy7
	 8HsdPjzcWUJDsAsDdrBg9QxJLfMEITcU2Y3K+fTf75tfRyHBINFnLZe6yxRJYs+K+83SL
	 sxrj22rm+kKT+JBmYHt98/SXnJt93mXAmcwcsvQrlegkK4xaHVYLfw3+Yz15rg20ZDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C77F51F01564;
	Thu, 17 Dec 2026 05:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797484964;
	bh=LDW6nshI5gBiYkhWJAmPs8OUOWWtDwur4/wEo4DABAY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H1p+uLeL8Apeq4yqT9KozvqPPynmcIFkLO6b1u8bO1JSxwjHBfy+mvp56ijgBBF4W
	 X29WiGJKTMb+h4n5JI0FSDI5Fjbj39M0A67rk97KysRdoE9qG0Mt/EQhY2035+vzjo
	 GeVImuKE9y5m0tMuMU94qnN9xRurbvctnp2oqzI81VfBUr+c28m0t+tXGbWlvczdSE
	 v3/WuBSp1u08fCikxBNrQT4LhAtRUydw7v01NcEAQ9/aTjhiEA3k4ced2n801jfKeX
	 efLPdHhsig67a11QvwC3IR69+dPbJWnvHrtm4RaPW/B875aZLlwkQ9uSVkWBkYIUZl
	 VABjI87mdC/+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 51FDF54A82;
	Thu, 17 Dec 2026 05:22:43 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 00:20:20 -0500
Subject: [PATCH 1/3] dt-bindings: pinctrl: add MediaTek MT6835 pin
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-mt6835-pinctrl-v1-1-d20dbbb65f03@gmail.com>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797484962; l=7012;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=4/toswU0QCokWbiOj5EYKqGD3QPiDd11/iNkZXbvhtI=;
 b=ZDBXlT6n8o80T/Yc6r6d2ngxXNTKc0MP4waMt7v6aaT15oXAHjRzAJLZJSVFzwmK1usKArNyP
 iukvem1WwZwBTZnMxTphM2ecnsbO9fr24NMVygZ45nZN+Z+p47TBH3o
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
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
Reply-To: jimmie.lin@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haipeng Lin <jimmie.lin@gmail.com>

Add devicetree bindings for the MediaTek MT6835 pin controller
covering 193 physical GPIOs and 20 EINT-only virtual GPIOs
across 9 GPIO/IOCFG register bases and 4 EINT blocks.

Most pins use standard pull-up/pull-down configuration.
31 pins use PUPD/R1/R0 pull configuration (MTK_PUPD_SET_R1R0_*), and
the 20 I2C pins (GPIO127-146) also support raw pull-resistance
selection (MTK_PULL_SET_RSEL_*) as on MT6858.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 .../bindings/pinctrl/mediatek,mt6835-pinctrl.yaml  | 199 +++++++++++++++++++++
 1 file changed, 199 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pinctrl.yaml
new file mode 100644
index 000000000000..3488cc9cdb1f
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt6835-pinctrl.yaml
@@ -0,0 +1,199 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/mediatek,mt6835-pinctrl.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6835 Pin Controller
+
+maintainers:
+  - Haipeng Lin <jimmie.lin@gmail.com>
+
+description:
+  The MediaTek MT6835 pin controller is used to control SoC pins.
+
+properties:
+  compatible:
+    const: mediatek,mt6835-pinctrl
+
+  reg:
+    items:
+      - description: pin controller base
+      - description: lm group IO
+      - description: rb group IO
+      - description: bl group IO
+      - description: bm group IO
+      - description: br group IO
+      - description: lt group IO
+      - description: rm group IO
+      - description: rt group IO
+      - description: EINT controller W block
+      - description: EINT controller E block
+      - description: EINT controller S block
+      - description: EINT controller C block
+
+  reg-names:
+    items:
+      - const: base
+      - const: lm
+      - const: rb
+      - const: bl
+      - const: bm
+      - const: br
+      - const: lt
+      - const: rm
+      - const: rt
+      - const: eint-w
+      - const: eint-e
+      - const: eint-s
+      - const: eint-c
+
+  gpio-controller: true
+
+  '#gpio-cells':
+    description:
+      Number of cells in GPIO specifier. Since the generic GPIO binding is used,
+      the amount of cells must be specified as 2. See the below mentioned gpio
+      binding representation for description of particular cells.
+    const: 2
+
+  gpio-ranges:
+    maxItems: 1
+
+  gpio-line-names:
+    maxItems: 213
+
+  interrupts:
+    description: The interrupt outputs to sysirq
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 2
+
+# PIN CONFIGURATION NODES
+patternProperties:
+  '-pins$':
+    type: object
+    additionalProperties: false
+
+    patternProperties:
+      '^pins':
+        type: object
+        allOf:
+          - $ref: /schemas/pinctrl/pincfg-node.yaml
+          - $ref: /schemas/pinctrl/pinmux-node.yaml
+        description:
+          A pinctrl node should contain at least one subnode representing the
+          pinctrl groups available on the machine. Each subnode will list the
+          pins it needs, and how they should be configured, with regard to muxer
+          configuration, pullups, drive strength, input enable/disable and input
+          schmitt.
+
+        properties:
+          pinmux:
+            description:
+              Integer array, represents gpio pin number and mux setting.
+              Supported pin number and mux are defined as macros in
+              arch/arm64/boot/dts/mediatek/mt6835-pinfunc.h.
+
+          drive-strength:
+            enum: [2, 4, 6, 8, 10, 12, 14, 16]
+            description:
+              Drive strength in mA. GPIO79-84 support at most 8 mA, and GPIO159
+              has a fixed drive strength.
+
+          bias-pull-down:
+            oneOf:
+              - type: boolean
+                description: normal pull down.
+              - enum: [100, 101, 102, 103]
+                description: PUPD/R1/R0 pull down type. See MTK_PUPD_SET_R1R0_
+                  defines in dt-bindings/pinctrl/mt65xx.h.
+              - enum: [200, 201, 202, 203, 204, 205, 206, 207]
+                description: RSEL pull down type. See MTK_PULL_SET_RSEL_ defines
+                  in dt-bindings/pinctrl/mt65xx.h.
+
+          bias-pull-up:
+            oneOf:
+              - type: boolean
+                description: normal pull up.
+              - enum: [100, 101, 102, 103]
+                description: PUPD/R1/R0 pull up type. See MTK_PUPD_SET_R1R0_
+                  defines in dt-bindings/pinctrl/mt65xx.h.
+              - enum: [200, 201, 202, 203, 204, 205, 206, 207]
+                description: RSEL pull up type. See MTK_PULL_SET_RSEL_ defines
+                  in dt-bindings/pinctrl/mt65xx.h.
+
+          bias-disable: true
+
+          output-high: true
+
+          output-low: true
+
+          input-enable: true
+
+          input-disable: true
+
+          input-schmitt-enable: true
+
+          input-schmitt-disable: true
+
+        required:
+          - pinmux
+
+        additionalProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-controller
+  - '#interrupt-cells'
+  - gpio-controller
+  - '#gpio-cells'
+  - gpio-ranges
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/pinctrl/mt65xx.h>
+    #define PINMUX_GPIO129__FUNC_SCL1 (MTK_PIN_NO(129) | 1)
+    #define PINMUX_GPIO130__FUNC_SDA1 (MTK_PIN_NO(130) | 1)
+
+    pio: pinctrl@10005000 {
+        compatible = "mediatek,mt6835-pinctrl";
+        reg = <0x10005000 0x1000>,
+              <0x11b10000 0x1000>,
+              <0x11c40000 0x1000>,
+              <0x11d10000 0x1000>,
+              <0x11d30000 0x1000>,
+              <0x11d40000 0x1000>,
+              <0x11e30000 0x1000>,
+              <0x11eb0000 0x1000>,
+              <0x11ec0000 0x1000>,
+              <0x11e60000 0x1000>,
+              <0x11ee0000 0x1000>,
+              <0x11de0000 0x1000>,
+              <0x1c01e000 0x1000>;
+        reg-names = "base", "lm", "rb", "bl", "bm", "br", "lt", "rm", "rt",
+                    "eint-w", "eint-e", "eint-s", "eint-c";
+        gpio-controller;
+        #gpio-cells = <2>;
+        gpio-ranges = <&pio 0 0 213>;
+        interrupt-controller;
+        interrupts = <GIC_SPI 239 IRQ_TYPE_LEVEL_HIGH 0>;
+        #interrupt-cells = <2>;
+
+        i2c1-pins {
+            pins-bus {
+                pinmux = <PINMUX_GPIO129__FUNC_SCL1>,
+                         <PINMUX_GPIO130__FUNC_SDA1>;
+                bias-pull-up;
+            };
+        };
+    };

-- 
2.56.1



