Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F563606A697
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 23:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R4At53o3;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TdG0U8Z7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=; b=R4At53o3N55GvK
	YQfA6bR6jkH96A0tke5TwqfbgF28WuTPcBlKbnsrA/T5PDkhecw+ZNPYU4Tmv2WAY2rqdLbSK8+3W
	mUuoPO1UyGyV7hXMY/BkwAOECk2Sypc1t3l/YfF8a2DXDvjaTfIA4+60FwcUconhMt8tSX2scsSCs
	I3T93VuvVUGX7nKVXOOqof3t3RxVGWzL7RCawjV6q6L+fC7Ls2J/wYmYb7ihAK8bSkXXeQiI/e8U5
	vnUzGnSoRdw0XGVpGESccKZeVhD3o7DT2W9jmxKu9t2vrcCD35RoB9uM5ZRBeASKU7AVxq7vHEe6H
	ehd2vFelMBQETXyyM1sQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxM-00000000jhQ-1KnX;
	Thu, 17 Dec 2026 23:32:16 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeKxI-00000000jfD-3c9w
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 23:32:15 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1068234f8f.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 15:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550331; x=1798155131; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=TdG0U8Z75iojXR3d2AO9yuRd2ZYB2jkerOJg/KYMwaKjUkiyyQvhwEjTk1xzwtY6jg
         kiKB5Oj0M4yLS0d762/KULoR3IWyU1agA97BCubyx9CUBFwQ1Ic2eJWPvulFgCYDT8go
         E4i3Z8tLAU8JEuYSpBhpfQ5zgF46u8xQqBhbx3nadDIvB+eiPe+tn1G1gcDWW/Q+5mRJ
         pnxlCRY26Tg+9ZwsCbUjhwwYScxMQDMmcD4syE2vnfRzNfHXDHpDb0wD066LHc08/Oe9
         2BYhwdf/gEAHgvQck3oVxacs/35m9I3n5JckmZf1sWWKt83vYjAI/geIHgSOItgN5cC7
         UUZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550331; x=1798155131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MP9csQuu9CaxsXiuvr+3YhC89jaPUCmpanYtjHpxfA=;
        b=PDa2gp/ooKxkRfrKL6K8KIk15vdKtMTnfW1qRohuWmuLDRg3hjGq5/yqi7NZ2yc0TD
         +J3eroFOAhHuUUM6x7XqhuJkezXfl7shHOtP9Zds8d+a4qWsnXdthnYOzmpeq7/kMXe4
         4UUXzj/OPGnzSmwzARUYE5eankaVNEmnoxQyi7PU2SBXQReao7ujYGXi3zWxrMnF26g+
         s4Sp9O23xd8FfMldEhm5fDujxTxNR6sbSE8rZRWLHRSxzr4DzhvwzEWvFHorTUTEXHMe
         7tLPS+G41nO7KcPvfd+8swLk4R6RAyYXeEZNqLkiSduKV4ZZ60S0w8XUQH5iCV54NPyx
         XjJw==
X-Forwarded-Encrypted: i=1; AL+hErH8pQ4+E55p3BX5Smfgr/LiCjGGzgxyfiJ0nGOUtQqWvNxBIYPkk3q+gtKG/uiQbL2d0rMzPXAzR7CKZ+Q8KQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGZuF0dNuUqYTAu/lr0dEG31pukWuA4+GElsbxnSRPEaAOpK2nG
	3dN7yL1MkQAcFh8vH6FRM7Mj6BbiDOhjIrUhO8CJKmwqYFMofOdmu+vHHeER78yhMPE=
X-Gm-Gg: AZFdTZdOdv/QfQEcDu0QFP948+y6niKjTh3TfLUFNJf2gb93ATYPnaE7BjuoC3ZcFmL
	i5+zfHX/SfnWVgo0FQaG7eV0Bin6rAFFOM29UF3PAsFQb89gNNAIMez0FlK5/BUisjjgEbr0pb7
	YCKbVEX7w4uQZuOBIXXFd6326J4NHLeM8CN8ueJY0D/pDE8NZNqY/OgtAYeQRJc8bHF603mKQSq
	pNeEdF2zrhBTH0cZ3lmNDxuZXiGYQAyG5ehKiVxniDq0fSX3iNkthPj5VJ0OUxIg6felhj4BbER
	T0YN95ozOJqplQY/zJ7tRS73dsxISzu7rvKZEnc6BiK3QSH5atkWJiDHX78wG7MNHWsnfAF4gz+
	H3r/BfOCE8s/LqXv6LhSJeqjWSrimeexkYWcexX173K5eju+/DGneQF7uT6VyTH9D0+EW1sfQXM
	XpZkFOUV94ywVVKSSSgN6OjbSPXbqBC0kuPxJa/tB2MSt+q8KuodHSb4YJXFxr29p1I3xeSBw46
	d+VU6pUaW7Irb9H8GTBPuKStSa4qWv2XvEOjsT8lpwty3iZYps1awn3P45D981eWDNdvT9wWfC3
	sh4mxJVcL8TrJlPRzMJjLXePym1NiS848QQKDVy7O26eUV80zV+oZX3s792qwg+eAhMkqK0pxRn
	P2Q==
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4ec1efbf6e7mr6681927f8f.51.1797550330943;
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:10 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Thu, 17 Dec 2026 23:31:58 +0000
Subject: [PATCH v2 1/2] dt-bindings: interrupt-controller: Add MT8196 SMMU
 wrapper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-mt8196-smmu-wrapper-v2-1-d96223b83c43@baylibre.com>
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
In-Reply-To: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_153212_944791_100CDB1B 
X-CRM114-Status: GOOD (  12.76  )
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

On MT8196, a MediaTek wrapper holds the integration settings of the
multimedia SMMUv3 and merges its interrupts into one GIC line.

Describe it as an interrupt controller, in its own node next to
the SMMU.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 .../mediatek,mt8196-smmu-wp.yaml                   | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
new file mode 100644
index 000000000000..b841d9d0e3fc
--- /dev/null
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt8196-smmu-wp.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interrupt-controller/mediatek,mt8196-smmu-wp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: MediaTek MT8196 SMMU Wrapper Interrupt Controller
+
+maintainers:
+  - Alexandre Mergnat <amergnat@baylibre.com>
+
+description:
+  The multimedia SMMUv3 of MT8196 is integrated with a wrapper block that
+  collects the interrupt outputs of the SMMU into a single interrupt line.
+  The wrapper latches each SMMU interrupt and keeps that line asserted
+  until the latched interrupts are acknowledged in the wrapper. The
+  wrapper also holds integration settings of the SMMU, such as clock
+  gating and system level cache attributes.
+
+properties:
+  compatible:
+    const: mediatek,mt8196-mm-smmu-wp
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  interrupt-controller: true
+
+  '#interrupt-cells':
+    const: 1
+    description: |
+      The SMMU interrupt source:
+        0 - Global error
+        1 - CMD_SYNC complete
+        2 - Event queue not empty
+        3 - PRI queue not empty
+        4 - Performance monitor
+        5 - RAS critical error
+        6 - RAS error recovery
+        7 - RAS fault handling
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-controller
+  - '#interrupt-cells'
+  - power-domains
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/mediatek,mt8196-power.h>
+
+    interrupt-controller@309e0000 {
+        compatible = "mediatek,mt8196-mm-smmu-wp";
+        reg = <0x309e0000 0x1000>;
+        interrupts = <GIC_SPI 477 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-controller;
+        #interrupt-cells = <1>;
+        power-domains = <&hfrpsys_hwv MT8196_POWER_DOMAIN_MM_INFRA1>;
+    };

-- 
2.43.0


