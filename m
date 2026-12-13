Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AA1606A32D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 16:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a5NPUP1u;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M/FzUDgG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ij+ZEAE6uLRkDnUUg9MLGWHhR2IKFsV1pWarKpXfQhY=; b=a5NPUP1uhWBo8PyosZTuhHRKl+
	dXhRb99z1ijXnAxsa/at0vct8gqD8xVWXlqegwR02DNf4R0EAZNsrNH3C34fkPrjQzstT3A5ir3yK
	BRZj+/IXzPkYG6TC3qi2HihBnFtkExSnrZX4NiyMAzJZxrKFhO9IaLMg1J6OOwcJAz1AYvqAJrrUG
	j1jNod+0MmQ7KPTjUhmLZo/SIitXoL6nNWU6yA92Hdg4cLP+aIeVexJlR1Nj6NASQvYmj/GUEXCRf
	/t1cBCG1hk0JWfZ//hCzROuwKHV6Ci2FAh7dehq2rlGAjIuYoLN4ftqcgLs+FBPkh5ozMkf1nPCOt
	ZGEidHBQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmnc-00000005NEB-3187;
	Sun, 13 Dec 2026 16:51:48 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmmq-00000005LwQ-2wa5;
	Sun, 13 Dec 2026 16:51:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5991F61E9D;
	Sun, 13 Dec 2026 16:50:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797180659;
	b=s74LPyWUFHAyUVHJJf0U04wOil+cBPPC5Opj7pTpLCSBL69gs5A4ukZfsRjS8aKIZtg9
	 abC6as+g8cFWE4gnyXnGuqajH3X0eRpNh2P2Tu6RNGd02pvSFhy62CNQ0yJMP4vWYnagQ
	 ovdIBwmMNSfTmV+bTnVlIaEkBU4D7J81loLDuU9tVF9Zuk+0c6aXJXIUvdmXt748cYPKp
	 rHBPeEfvvl0OoB848FVR9qlqVGAAwJvaKjhivKep/+68hyRznoKs5qzR50wapjLI93ZXL
	 zZNDveWmcoTmV6HNesrWLTlW9Q65l8cBYpJP65GO2G9dK8wrrqY2xkttWV4uxBA5hwA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797180659;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ij+ZEAE6uLRkDnUUg9MLGWHhR2IKFsV1pWarKpXfQhY=;
	b=PqGRXoClfGHo9swxh57wfqwencK5y+rT00FjayjlHd975tdOu8gyY0dJ9wOQ7Ss6ZqR4
	 HDjatX8dCa83QhD3+hsWJOB3elVXNaBkrJXMgX9o17aiJ12vWyLMpu0ldtBexqELzeNfr
	 S1pv78HE2OtZ4hF1/bg0srimMun36/RhXDVsn21rvhdyAseEQBVmu/3XDt+ZPNCI7pArW
	 Xshw+qyYyhlAd2suUfJ+za42XUjgNwMgGHoX3vtFAfp4P7YgHSDKj1+hZ3we1TyujV2CB
	 rG+U67zS8MkEbZnqU/8My/K2sGGT36ySbrrd6KxKWGh+xDc9BTfBg9LOZNOL5o2KF4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00CAC1F0156D;
	Sun, 13 Dec 2026 16:50:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180659;
	bh=Ij+ZEAE6uLRkDnUUg9MLGWHhR2IKFsV1pWarKpXfQhY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M/FzUDgG1k+OkWsiFjYsIhdvbY2p7bwGQrFJofimz5CfZVaAxMGQVVzU2cSSa5JTy
	 zN0rRHybcP9EnfN8jy1FljPKZ3ahbh3rw89c0MGmCiRrKbifJoKOX5l/vGFQFQFo+O
	 xyZaftXOI1PaFmq/U28LDiw7Qz/A08Muqh8PJa2Hve1h42/7DLyqoHDjr7cOrusJ2u
	 4s5aKYm+tW+FPz87e5e9At3+zbwTXfT4HipFcuWElv5zVQs06N3VO5vkSexDrf08/R
	 u+LSHiZTioy0ayzGox82416LZTqoO2dClpCcnLBKp/eYbDq3I8pi+dT7pVD75aMLzV
	 /Utrt81IzoOLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7FE8B535CF;
	Sun, 13 Dec 2026 16:50:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 22:20:54 +0530
Subject: [PATCH v2 03/12] dt-bindings: usb: Add MediaTek MT6375 Type-C port
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-mt6375-v2-3-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797180652; l=2244;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=GssE/gNRULLqLzsxE/ekZ0QCUEU70wib+Ins0H/qs1M=;
 b=zo5CmcZxxLsFL1nrxjbcmmnLEPM4pNq3c4gK9v35dFCxyDN8ntV1U5w8yPHYHxCaoSgE4kpNc
 H6AJ1Tmla/rAS/I8hGsUax6CFkxR8i03pdeW2zDq+2bI40mlZ9UvyTy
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

Add the binding of the USB Type-C and Power Delivery port controller of
the MediaTek MT6375 SubPMIC.

Its BC1.2 charger detector shares the USB2 data lines with the USB PHY,
which has to hand them over during the detection, so the PHY is
referenced from the port controller.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../bindings/usb/mediatek,mt6375-tcpc.yaml         | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
new file mode 100644
index 000000000000..94a3acb35e7d
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/mediatek,mt6375-tcpc.yaml
@@ -0,0 +1,66 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/mediatek,mt6375-tcpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT6375 USB Type-C port controller
+
+maintainers:
+  - Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+
+description:
+  TCPCI compliant USB Type-C and Power Delivery port controller of the
+  MediaTek MT6375 SubPMIC, with a BC1.2 charger detector on the USB2 data
+  lines.
+
+properties:
+  compatible:
+    const: mediatek,mt6375-tcpc
+
+  interrupts:
+    minItems: 1
+    items:
+      - description: Type-C and Power Delivery events
+      - description: BC1.2 charger detection done
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - const: pd
+      - const: bc12-done
+
+  phys:
+    maxItems: 1
+    description:
+      USB2 PHY, which hands the data lines over to the BC1.2 detector
+      during charger detection.
+
+  phy-names:
+    const: usb2
+
+  connector:
+    type: object
+    $ref: /schemas/connector/usb-connector.yaml#
+    unevaluatedProperties: false
+
+dependentRequired:
+  phys: [ phy-names ]
+
+required:
+  - compatible
+  - interrupts
+  - interrupt-names
+  - connector
+
+if:
+  required:
+    - phys
+then:
+  properties:
+    interrupts:
+      minItems: 2
+    interrupt-names:
+      minItems: 2
+
+additionalProperties: false

-- 
2.56.1



