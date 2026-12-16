Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FB49606A6B5
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 20:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NYCeNjCF;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyTUl4ma
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=; b=NYCeNjCFQ82AT7ggC3r81EzOjF
	X6ekODN+uwN72ZzcUcULENq+1WJxxD173kHiXTDgAw2wYikZX1pXHDVjxzDBJ4WaCgs+zpm/FrBtu
	yXx6tVp7AgrjUB3+w8IxpG//cE51vE8X39NCzmtGWf0m+FhM6wnzgOqGOVmLbXmNQqmbQXuTfRemu
	yFccF5lO66L1N/vDe9EnI7m2PznOUgvUbROSpYvJWkHZznm6DsqwiI9UXM1oT7oAMEpX727ggG1sK
	N6eYimuJ1hqWL0o74Mia0rmSF+Y98BcSFN/Ty+v+LHdDKc/x020+V1srMkk9vaIOfzHpOdhkaidw/
	TY727aXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvfB-0000000F6E7-38tA;
	Wed, 16 Dec 2026 20:31:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdvew-0000000F6AB-0I9M;
	Wed, 16 Dec 2026 20:31:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6AA10622C8;
	Wed, 16 Dec 2026 20:31:33 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797453093;
	b=hr+2YoeB6Ucl6J3WIKpvZxaVLnu1x62FSs+uJQrW7U3OYJzR5lF3wpHiutGEUYrll+6H
	 8B9fX05Znx3eKRWKraJqPrVnT7LbPXPWqgYISEYzRbxE/AhbDe2hBwzkrdje2z7nkvXVY
	 p2Y+OgCtWkkD9Aia9Mw8oaYsJdgm4enNXtnv3tIUaS43DC9cDyLO+nzrlFMhO+bNB0ftc
	 ikTbb2tlGeH8sn2631CQQV5JhbBbuuSr210BbfWaE9Zs7FcLK8A6fJr6c/UvDE/Bx391I
	 89fyJxBg17i77r5+ceYlcLG9Od5iP2QiWXVmHZ0rPNlsfqyHb/yysMWeTOO7sdA2q4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797453093;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=;
	b=JOy8J2vU5vfJk9LrD/t3Lb/a6XcDJ2z9a2LWOPsMtR0Lkal2cMuzVa/yFZXKBHAbIwgx
	 fRDJ48c/xbovX5haYOSaPUmIc8zccLgrrh7squc3oKMmP+0CpXoyB3NQdhmWH1jll61/O
	 hHhRwuxis6EsoGKonMMH9BjqgEXmTHYomANxcmxeoI3UikvcRupCCbulsmSP6+mSvf1ai
	 9KdF5G678w94zV9vQxvv/LGgB9kQNyDL6az/P1t5MxmfD0/YnYhevNCuvLSmMY+x3g/Ql
	 JGdqpbq/NAzx6lPhNukDTQltVAqUZI20UcYTWy1MjTxpAGvNH0mV0Prw9kw1AUMbaSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D4951F01568;
	Wed, 16 Dec 2026 20:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453093;
	bh=UchYDcEtgrB/wFi/8JGcIHSnFPKakDTmWXMJwRcyT2s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QyTUl4ma/XIhYxPvvr2DRfRdbwZf+rawLWevGzmINfx4OR+5N3Lc1ffOM6HQs540S
	 PHIcFVRMkmh+VEXeFmcNQoOlttHquPgbpErKU/x4yr6qfB8CL36XFI8//eS2dBV4QC
	 ikE83q12SWUpqFXePW957KgfkkzUgCjcL0k9jB1J58zompiWbBRtZkXMPWxb3IOC5k
	 8ykXMKcvY8jCosvji6VUX0qwTXSQfpzvA0hB/ktBlzF1CJupB6+OJbG6rgSyAisylE
	 SbDz1qqCjIjDZ6B8Nm+v4POSiM/lcOwNV4txHVDsmw20ixAoPjmrE7uP3ztRFLVUkX
	 hSRMjyk3Ruydg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DC579548E1;
	Wed, 16 Dec 2026 20:31:31 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 16 Dec 2026 22:31:13 +0200
Subject: [PATCH 2/3] dt-bindings: power: mediatek,power-controller: add
 mt6768
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-6768-pd-v1-2-290fc3556bfb@protonmail.com>
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
In-Reply-To: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>, 
 linux-pm@vger.kernel.org, Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797453089; l=2769;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=uHvcpmrdANvGbdShpHnHEUongNAOJCyT2xKM/HIT/6I=;
 b=weIglZEHOf/9/qeJ2u9/t43ZAz2IYyFNzP7idoVBADxg7ja0Zc5+kv4j4hwkFe9xirhKD4Yo6
 0kWZsQDPbEnBV9JakGBXv1JCznFkdxc3SzX5laa2h/gk4p1PC6AYuOx
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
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
Reply-To: rva333@protonmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string and binding header for mt6768 power domains.

While here, convert mt8183 to explicit schema with INFRACFG and
SMI_COMMON access-controllers order and group with mt6768.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../bindings/power/mediatek,power-controller.yaml      | 16 +++++++++++++++-
 .../power/mediatek,mt6768-power-controller.h           | 18 ++++++++++++++++++
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
index d03e4a925163..182037331dee 100644
--- a/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,power-controller.yaml
@@ -24,6 +24,7 @@ properties:
   compatible:
     enum:
       - mediatek,mt6735-power-controller
+      - mediatek,mt6768-power-controller
       - mediatek,mt6795-power-controller
       - mediatek,mt6858-power-controller
       - mediatek,mt6893-power-controller
@@ -158,6 +159,20 @@ required:
   - compatible
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - mediatek,mt6768-power-controller
+              - mediatek,mt8183-power-controller
+    then:
+      properties:
+        access-controllers:
+          items:
+            - description: handle to INFRACFG register block
+            - description: handle to SMI_COMMON register block
+
   - if:
       properties:
         compatible:
@@ -180,7 +195,6 @@ allOf:
         compatible:
           contains:
             enum:
-              - mediatek,mt8183-power-controller
               - mediatek,mt8196-power-controller
     then:
       properties:
diff --git a/include/dt-bindings/power/mediatek,mt6768-power-controller.h b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
new file mode 100644
index 000000000000..3dd89154c496
--- /dev/null
+++ b/include/dt-bindings/power/mediatek,mt6768-power-controller.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
+#define _DT_BINDINGS_POWER_MT6768_POWER_CONTROLLER_H
+
+#define MT6768_POWER_DOMAIN_MD1		0
+#define MT6768_POWER_DOMAIN_CONN	1
+#define MT6768_POWER_DOMAIN_MM		2
+#define MT6768_POWER_DOMAIN_ISP		3
+#define MT6768_POWER_DOMAIN_CAM		4
+#define MT6768_POWER_DOMAIN_VDEC	5
+#define MT6768_POWER_DOMAIN_VENC	6
+#define MT6768_POWER_DOMAIN_MFG		7
+#define MT6768_POWER_DOMAIN_MFG_CORE0	8
+#define MT6768_POWER_DOMAIN_MFG_CORE1	9
+#define MT6768_POWER_DOMAIN_MFG_ASYNC	10
+
+#endif

-- 
2.56.1



