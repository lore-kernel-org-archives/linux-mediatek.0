Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEB9606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3zZOtnZk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiJHvLvP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=; b=3zZOtnZk/Y5cG7UnWUcs/1goum
	3c71ceRcsJpfYANIWukN/ZZRysZsPxUZN3KI1UKBlUr9T+Nz4WuN71chV628Bm7dgOiq+9RsVuH5Q
	Kf9d5jrCZtQGeabPWhl0lrZS5Q0qcHnYHHqE5+QiLQxbAh/fdGGsRlq6ugGtstTnG0/0Chfi2kW6Z
	F1B5TCRSwpkppWqKUPty8aupKmRWi633e1K2HeeEKWP1eqiTcnNdfU3h3tyQJ5cLNQATtwhyFp2/Z
	k7+l3a0XojrX4R4Xa2GFiRUUxlxE4Gyy+Uxoy1ivez+bbN+zuwArfL5qAzLZEaizLvgHIsSj62wSs
	hiDfFSOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf5m-00000004GVe-1XIQ;
	Sun, 13 Dec 2026 08:38:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2Q-00000004BUj-2bdd;
	Sun, 13 Dec 2026 08:34:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 445CF44FBB;
	Sun, 13 Dec 2026 08:34:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150874;
	b=h79pWH1uAlYq65hTZbDTf4LAPU3Uq02g2pIHAvPVDq14zOe350JQS9an5jRI7LQf5vgt
	 MNW+lRxpjTnJ+DeLrd2tcyKDJlIuf7MKkJAqpKDhmHSI4HzmKbJC/CPqFucVmiX4PPDUl
	 XUuHNbziFHu9N8pa4z2+qWbTsZJQwN5HP2tocGZCpZXNNDkCCP8t6wGE8gkJnzAtVlK3L
	 2G20blF16w1HJ8ay6A1SQzUK1HC9E8rQ7oaguVDBlJkbjdR1aXU+6iNYYXTJKCK4IRdrS
	 IGbVAG0BJOkyBI5VUkkq07neXU9AWEqdus178ot+Rfb1UM9jy8yF9x7HFtXT+NFRW7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150874;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	b=agFj6YDexP+zyIZAgsCqeqYvadc8XtH/B1bjeXnOPW1Aj3CM9qQmAw7anKBMj5g/L8w4
	 fr5uxeJPOjFPxGeTSvYELaQZIV6pQXIXVZbK+SZhSvaGvOlw/L6eBdv1PTCzZ/uNzwn8T
	 twbpp1PBoJVIpHoMeI8Uit1MxINvyTgy7pgXD2tbA5Fmxr1qQaW0uufXD5PWEaamUNN5e
	 84tDnICXlYphxqFdAgcpV8iEH3d+tQ1zsICSIO7WXTExpx3tN7PGYHPZ/KfhCMAB9fKym
	 Pjvirq9f3/GNwdU31mtKrSykZUoFMcCbK0Y6c9zpLMd50d1DfjZcw1TttXHwIBkyckg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1D541F01566;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150874;
	bh=tNLcWmIwX5ktMtbudti5kOJFu8bfHLf95xUFssAuTX8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SiJHvLvPsl1AlvnWdQswdXj8mGOKZgTcC0nT76oELf/fkxXvtUXSWc8cF0u/3DBc6
	 2/rMQFNMqElWFDz626yphD1/RP6bwWpZqEIVh9AAxvINtM5TMWIel4XynxXFw+754y
	 DwG9i7NZNDOThy8GOXNQmQahwJ1msSLuqs/poKbUdJUsuLOZMpWzKfhpx5btpuBBzz
	 jLd6QVvLJfO419+m8JHUEN972LpxoHG/T9CAkX11LHm+/RlDXUffZRrI+LkXdXpImQ
	 bmM0wyhmUtWp41+Xs4k2aTGdxIw/oY/kLyTUXfdPTjSnZCRlBaiZUVEh+TcgT/wgl9
	 Sre23qjSgb3Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D4E85335F;
	Sun, 13 Dec 2026 08:34:32 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:24 +0530
Subject: [PATCH 01/11] dt-bindings: power: supply: Add MediaTek MT6375
 charger
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-mt6375-v1-1-ec9d2d66f980@yahoo.com>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Badhri Jagan Sridharan <badhri@google.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, 
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150863; l=1795;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=ZRvLOM9kHPOVVeB+3mz1OqsAzz189axSfcRCA5LlsAw=;
 b=ropdtbpnv6G0E/NLt+bTIRplDxR8U+WnESP8eoBR9OtO/WFIUJcvz55nTWVfqESvg6H0rY9IR
 fpCiNyd46X5C1+CApbxfhNU+62Xwm7SZkx5LOGJjFekpV9ZNCkCtXUn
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

Add the binding of the switching battery charger of the MediaTek MT6375
SubPMIC, which also provides the USB OTG VBUS boost.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../power/supply/mediatek,mt6375-charger.yaml      | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml
new file mode 100644
index 000000000000..cd192c587efd
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/mediatek,mt6375-charger.yaml
@@ -0,0 +1,47 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/mediatek,mt6375-charger.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 battery charger
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  Switching battery charger of the MediaTek MT6375 SubPMIC, with a boost
+  supplying VBUS for USB OTG.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt6375-charger
+
+  interrupts:
+    items:
+      - description: charger input power good
+      - description: charger input detached
+
+  interrupt-names:
+    items:
+      - const: pwr-rdy
+      - const: detach
+
+  monitored-battery: true
+
+  usb-otg-vbus-regulator:
+    type: object
+    description: OTG boost regulator supplying VBUS.
+    $ref: /schemas/regulator/regulator.yaml#
+    unevaluatedProperties: false
+
+required:
+  - compatible
+  - interrupts
+  - interrupt-names
+  - monitored-battery
+
+unevaluatedProperties: false

-- 
2.56.1



