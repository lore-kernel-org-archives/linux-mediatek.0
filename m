Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B44C606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fFE0NGaY;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OUgmbWeX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=R2yXUsaVm5pO/zIpHAMRSlGh6YqceCbREMqFXPUhIcE=; b=fFE0NGaY2udhAJ
	VIece6jmZYsHu1zls7mytEeNIw7r7WmU6YkrEKD5/Rc8JqzNoOLlLAa8lOal8/MoK/dnDR8Umq3p4
	T0DhCkvvFFfAVtde62VleZdjavfB9A+fmzkaxlP/NaQ7dXiOF+wlcMylEkT5UAcUdOMp/U0HFKzpS
	YuHpO96PepRouetLIpMu2RV0c0gJxbwvvzVTN7puTLGwfKInpYzSkFqyebnRoQgX1/pZzpckspXFo
	eICHlVRn7Eyvwkcou3Sf42qhhGExkNcnR3zdGmHS30W31Ww6fzd48VdWSOoazvWEvu2PGIwJNgWGj
	eH/i2QYqir5pcFawM5Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4i1-00000007RFe-0BvR;
	Mon, 14 Dec 2026 11:59:13 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4hy-00000007RDu-0tHO;
	Mon, 14 Dec 2026 11:59:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797249547;
	bh=MjyiUvvKC4GB0cFDPKrPUEeZiyuBIDKZQCI3J/5Cpj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OUgmbWeXYqb+NAqRFavgQTcean5VOv9hG2kxg9xF06OPaRZ2KBW9WTdWqgyFlBYV/
	 rYu5tUHhG6JIWTrhV5mSRY8A20NTlGCMPZr94ZcfHpwSSBluCG9ByCchXgldGAMeoR
	 poUKgBr3+rgsB7Z0cw/k/hT/QnLhXP2gcFHZ75zxYZqj/VCBhu7QI8/h+SyWX7S1gy
	 KTAjGzn0+WpHlfhoDkFTbPuE8q6fS0hOXCoVwM4fYEGQPHFCAjsealkUnn9mPK6+VI
	 tXJapCzLGbSPVSKhR6K+oJpPvIM97/8oGCYuExeZrDcQuVn8D0XSBixIKjIMLSCFm+
	 DPCBdtTIUaxLA==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FC6217E03FB;
	Mon, 14 Dec 2026 12:59:07 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: tglx@kernel.org
Cc: radu@rendec.net,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	kernel@collabora.com
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MediaTek VDisp IRQ Crossbar
Date: Mon, 14 Dec 2026 12:59:01 +0100
Message-ID: <20261214115902.1974147-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
References: <20261214115902.1974147-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_035910_419579_B6562AE0 
X-CRM114-Status: GOOD (  14.32  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the MediaTek VDisp Interrupt Crossbar found in MediaTek's
MT8196 SoC (and others).

This is used to mux a selection of hardware interrupts from the
multimedia hardware block to the main interrupt controller of the
SoC (usually GICv3).

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 .../mediatek,mt8196-vdisp-irq.yaml            | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
new file mode 100644
index 000000000000..c41f8ed5efb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml
@@ -0,0 +1,55 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/mediatek,mt8196-vdisp-irq.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek VDisp Interrupt Crossbar
+
+maintainers:
+  - AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
+
+description:
+  Some MediaTek SoCs have a large number of hardware interrupts in various of
+  the internal subsystems. One of those is the Multimedia Subsystem, which has
+  more interrupts than the available lines in the main interrupt controller.
+  Luckily though, not exactly all of the Multimedia-related interrupts would
+  be needed for correct operation, as such a requirement is dependent on the
+  SoC, board and actual software implementation, and that's why this Crossbar
+  does exist in the first place.
+  The VDisp Interrupt Crossbar, located in the Multimedia block of the SoC, is
+  therefore in charge of muxing a selection of hardware interrupts to the main
+  interrupt controller.
+
+allOf:
+  - $ref: /schemas/interrupt-controller.yaml#
+
+properties:
+  compatible:
+    const: mediatek,mt8196-vdisp-irq
+
+  reg:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupt-controller
+  - '#interrupt-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    interrupt-controller@3e800000 {
+        compatible = "mediatek,mt8196-vdisp-irq";
+        reg = <0x3e800000 0x100>;
+        interrupt-parent = <&gic>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+    };
-- 
2.56.1


