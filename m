Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C3A606A32F
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lsUpZm5P;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O209TdEW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=; b=lsUpZm5PqeyHNy9MpALRi9V95I
	ZanJ6qKYNF67TY0l+tZMWrHwomZ5xRqs9m/crLsO2+Cy/aF1+pVrr2QGY1yxRGhV7FrJtwWSg8YjE
	C1D4X9h/QbSSY10sqlTIpTOwuoU0gkAAtetyeRW8pbqJMfG8/IlJPAgkc6irGZxXxTVCZwD9SDC7c
	dYjuHMngXp2JfzqZc1aZrpiBBnSjjcupVfWPd3bNItwJdNgj9lxbjc57ue1jcXH6zSccIWza7c14D
	yG9vFAIuKvJg2Vq5P5xMyhWpgEjfYDcIFdt6gF6JiDWrMqjEygI6VPE1LC9pX6VSNFD6XOK7tWVRG
	MJgrC9Wg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf4k-00000004F4V-1jAj;
	Sun, 13 Dec 2026 08:36:58 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf24-00000004B0b-3Xvg;
	Sun, 13 Dec 2026 08:34:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9239443EBF;
	Sun, 13 Dec 2026 08:34:12 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150852;
	b=vxme/suTDIrbtiTZQf0BEal6CnKsSGwANEWA1Eq4M3UVG1ohRYiJJIndGRMUfiOlpARa
	 RmabIVN0aJsljPvvP/EXfHtQ12xAYG+w6l+mYDRL3iu2NXT0XOvFmFUykrSHsX0gVBWy6
	 IBUxscjuVeNMj0BGWJa8knhonw6e3TLfOJe/4oCDyTy0utkseIh58WPeIpxOZl/xzTUjT
	 UKvXtAHP/IfnZIYbyaDamHWmMetxBs3QY1nrzOsKoWYDfqj2/yea7U34/5aXqB+NMwtpa
	 rRct+r3RVl7HuRETt7MmA/z8Oom3JrcQPBHvEuH+LW2rCgpGTWoPuMFGE7rWap2th0g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150852;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=;
	b=pUTxOQ6gKuccw/GTSS9PT1nbdHNznGJmL+JeQ1UM6Rr0oFCLDai93fVb3jaNR5dvA0rh
	 UkoQpol2fRQVIEEdvz5rnDwPXdRuYQkN++0+Udn0ASXt3wP75B/vGBOQl5dLTGsnVxDkR
	 fSVR8OlJ+Hku1rQtzIxCQ1aQf5PduO8leI/n6Ax8p53gcteX5vQZizOLgrpbDEgc6jH99
	 XGd6hGfgAG4LAaXcODEY6wuR2QUhDLY5s7FsWsT98wnAg6bbPbuUiZ19X4/nv0UpPnHis
	 0SZkm5M+CGFfmqi0+jIZSq9eM9Gu9HFIJw8ET2eEAxLZDB5M1fO3hADMSGPzPJuvLzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7F21F01577;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150852;
	bh=JhiPr3ZZLnnCwWImK/DhHIISOiQXYEsb+4zmAQV04MM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=O209TdEWZQCZ7vrUUvcyJ8oQCLqiG+pB8ufPru0z4PlVmvuaH6l6a92Exl+De4YZZ
	 RbvZ8ru3M28Q981z3CZvJyePL3mRwkDWh1a95HoeK6iKNHfnbPUJbdVDd1zRoff8L6
	 iECkVNNPWPqpejhSXYe4w3yqkiThHFXqWH4f8WmQIHnNpDozvtQyTQcdDycgaX8iv3
	 S2+l3laN8/yof1vIB4b1Xl1wgSQhyrjlOtAMbK9zZN+K7zQsJNu+MMChZwgF/+bVkM
	 QzRoDvp9VpXmXBmETkkmbfdNKyiAD5FcnaPVpW4OQ3KOx9IeZxHyyKnFTenYv0Bd3g
	 KYVtzgWlkesRw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 137615332D;
	Sun, 13 Dec 2026 08:34:11 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:10 +0530
Subject: [PATCH 2/4] dt-bindings: iommu: mediatek: Add MT6983
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-iommu-v1-2-707362ad3b10@yahoo.com>
References: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
In-Reply-To: <20261213-aries-iommu-v1-0-707362ad3b10@yahoo.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150849; l=4187;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=rnoW3faqkuSA7m325vWnrex5u/6PgakdAWjKeMNFUII=;
 b=J4L7zRipcyqjV/zwWjpVXgCSXNr8/lX/qId2mHYdIvzKoZmJoTWas9kNslqcpP7KZtvrLtKl2
 JzfIdziD1MODS6BgsRDp5dh/GqKFhKf/KYqyxb5/rY8Pd2xAAr4tlyb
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) has two second generation multimedia IOMMUs:
one for the display and one for the MDP and video masters.

Some masters, the VCP video processor ports, are connected to the MDP
IOMMU without a LARB: add a mediatek,smi phandle for its SMI common,
whose power domain the IOMMU then keeps on for them.

Add the compatibles and the header with the MT6983 master port IDs.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 .../devicetree/bindings/iommu/mediatek,iommu.yaml  | 24 +++++++++++++++++++++-
 .../memory/mediatek,mt6983-memory-port.h           | 12 +++++++++++
 2 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml b/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
index cbda221a4fc5..8f2fbc0520da 100644
--- a/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/mediatek,iommu.yaml
@@ -75,6 +75,8 @@ properties:
           - mediatek,mt6779-m4u  # generation two
           - mediatek,mt6795-m4u  # generation two
           - mediatek,mt6893-iommu-mm         # generation two
+          - mediatek,mt6983-disp-iommu      # generation two
+          - mediatek,mt6983-mdp-iommu       # generation two
           - mediatek,mt8167-m4u  # generation two
           - mediatek,mt8173-m4u  # generation two
           - mediatek,mt8183-m4u  # generation two
@@ -117,6 +119,10 @@ properties:
     $ref: /schemas/types.yaml#/definitions/phandle
     description: The phandle to the mediatek infracfg syscon
 
+  mediatek,smi:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: SMI common for MDP IOMMU masters connected without a larb.
+
   mediatek,larbs:
     $ref: /schemas/types.yaml#/definitions/phandle-array
     minItems: 1
@@ -140,6 +146,7 @@ properties:
       dt-binding/memory/mt6779-larb-port.h for mt6779,
       dt-binding/memory/mt6795-larb-port.h for mt6795,
       dt-binding/memory/mediatek,mt6893-memory-port.h for mt6893,
+      dt-binding/memory/mediatek,mt6983-memory-port.h for mt6983,
       dt-binding/memory/mt8167-larb-port.h for mt8167,
       dt-binding/memory/mt8173-larb-port.h for mt8173,
       dt-binding/memory/mt8183-larb-port.h for mt8183,
@@ -180,6 +187,8 @@ allOf:
               - mediatek,mt2712-m4u
               - mediatek,mt6795-m4u
               - mediatek,mt6893-iommu-mm
+              - mediatek,mt6983-disp-iommu
+              - mediatek,mt6983-mdp-iommu
               - mediatek,mt8173-m4u
               - mediatek,mt8186-iommu-mm
               - mediatek,mt8188-iommu-vdo
@@ -223,12 +232,25 @@ allOf:
       required:
         - mediatek,infracfg
 
-  - if: # The IOMMUs don't have larbs.
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: mediatek,mt6983-mdp-iommu
+    then:
+      required:
+        - mediatek,smi
+    else:
+      properties:
+        mediatek,smi: false
+
+  - if: # The IOMMUs don't have larbs or support direct masters.
       not:
         properties:
           compatible:
             contains:
               enum:
+                - mediatek,mt6983-mdp-iommu
                 - mediatek,mt8188-iommu-infra
                 - mediatek,mt8189-iommu-apu
                 - mediatek,mt8189-iommu-infra
diff --git a/include/dt-bindings/memory/mediatek,mt6983-memory-port.h b/include/dt-bindings/memory/mediatek,mt6983-memory-port.h
new file mode 100644
index 000000000000..5d2684fa56c7
--- /dev/null
+++ b/include/dt-bindings/memory/mediatek,mt6983-memory-port.h
@@ -0,0 +1,12 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+#ifndef _DT_BINDINGS_MEMORY_MEDIATEK_MT6983_MEMORY_PORT_H_
+#define _DT_BINDINGS_MEMORY_MEDIATEK_MT6983_MEMORY_PORT_H_
+
+#include <dt-bindings/memory/mtk-memory-port.h>
+
+#define M4U_PORT_L33_VIDEO_UP_512MB1	MTK_M4U_ID(33, 0)
+#define M4U_PORT_L33_VIDEO_UP_512MB2	MTK_M4U_ID(33, 1)
+#define M4U_PORT_L33_VIDEO_UP_256MB1	MTK_M4U_ID(33, 2)
+#define M4U_PORT_L33_VIDEO_UP_256MB2	MTK_M4U_ID(33, 3)
+
+#endif

-- 
2.56.1



