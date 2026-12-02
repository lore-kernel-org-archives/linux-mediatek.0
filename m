Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360BF606A33C
	for <linux-mediatek@archiver.kernel.org>; Wed,  2 Dec 2026 18:14:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YF3qZWaY;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzWSAWeb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l95b3FMo45KNGaYUd+aO0zwbdm8eLO0bbOTZUX6e55Q=; b=YF3qZWaYO6KnlBeJtzngHUM2R7
	QbSFpXDvG0Xu219knfTo9cTz/obZXvJ1QaYnB2g/MoAaz+Z+oA+g0cQPbcdfuu/SIKqkGrXBVHqPX
	ZgedgaDumpMActuRjQUWBga2XGF92Pn/+i/UgeTf0SeBchXltyl/nyWw+BXbiuHVB9JvPMxf/pG+g
	CYI49xZjt/bOIX8cwRelz6Tls/9Ll7SG7VluW+l56R8Fj7Zcnx1YTxPLhE+K+CNkh+uh/16qAZJBU
	P4cQJ8qjXdswrPQSvxgBm8iv4J9eNf/XuQa+DWWTFrQZgV0KGGB7A7J+W1Tg5nTTrOHRiuYYFPoqM
	ahIN918w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqY-0000000CVJS-3pmF;
	Wed, 02 Dec 2026 18:14:26 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYoqX-0000000CVIR-0mE0;
	Wed, 02 Dec 2026 18:14:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92B20451FD;
	Wed,  2 Dec 2026 18:14:24 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235264;
	b=XhZ95VzULyiDRcncRk/VwCfoP/OHUILDDGazQpVR+951jiq72wpZIxZL45WZXK+oSz8e
	 zQ8Zp+jh7QrTPj7GePEsoZbDH43+wsUDEME0Gce8sdGkcwwsMnAJ9uYAJBe3pyq2QTmPN
	 Jg+pLl3Ojkj13kEOQsKfmNCW5FF+Z3Fz7/GrgvqfPSrZiGVFuK4GhAXYed0T6pkyNdgb+
	 Z3TgJYzBKGmbkmSsnPgH1jlYlQNZQc2LOWLWbUcS4ihx3qdQ+UaZQCgQNl7TOCt/Zk0Eu
	 I5gK61NWm8I+I8fUMomv0P3yu7UfDfBQ8xc6kWeIS4WilPa2AlAMNuhObJM8yu2Uo9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=l95b3FMo45KNGaYUd+aO0zwbdm8eLO0bbOTZUX6e55Q=;
	b=FHBmRkHZiI66DrVntXQ3xb/re6Eq7MZLEUOm2cyfNOK8rURR/aAwmj6U0QKysvkQ3QfO
	 56gUgZKdS1T1r8+5qZgnIiqrJfkUeekrG3fmI1Bq2a2QF45FXyItlRb1mQ3xxGJf4TXSQ
	 KFeL+k315UyTATVSowL81hX+C5P9iRAwMIH7zxttcAz/p0yLOy8UN8if6oyoNhvMyPtkB
	 Pb0FPg26Gw5rTwMuN01bjtbkir+1M76kipy9qWcedtGICEL1TBkCwVRJvmeflcjjQmupx
	 5t9i4pbGMU8boaGfO6cWzlKj1qujf4siNQhRkP2HlkQ6nW1ENQf0hOu/zQmOh10YUBQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C75201F00897;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235264;
	bh=l95b3FMo45KNGaYUd+aO0zwbdm8eLO0bbOTZUX6e55Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CzWSAWebqLBbAoL4uPtod0p4Gb/nSO/o57ZV0KhMulwwogIbYazO8QqLo2EPRmLzW
	 38hQeVXLe/Ib7A+Y/Nlo8ZPVk0+icysI0fC0ST7pp8jQs7fii6+Fjhb3YNRKtQqUzb
	 Vs8zHuU7BlRmNVsOwaV7pEUyyfo03Z7siZFuul+RwIg/nH+4cHp1ULhEJRV0RaJ+y+
	 GxbAjS09d9GXtuw3hMAfGjfjtFGYa3P0HSkLWGy3DJbdqzPXtSAU6Wg2D+dDa9CJpS
	 DtIdeNK1ZptBvnmu+p6Vhk2GsNfTAPAZbv+CFnlyaJ2PXK9x0AvGWUnzIf+rguhWMW
	 D3OugdYfPlR1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 504674F5D4;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 20:11:47 +0200
Subject: [PATCH 2/3] dt-bindings: memory-controllers: mediatek,smi-common:
 add mt6797
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261202-6797-smi-v1-2-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=1873;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=vT29FxRb2bruhD8lBC0BZ6ySRlecdDCrcNOpKUzyf5o=;
 b=ieLWdjc0z2amFxg7CDCpiQH+xMKtuPcLkzDeaiQdtZZgN4scBe+rJXopLsyDBGvOiPuSQn4Ww
 V9P3kxTV5iyAUWhNmd4cdxgeFcRqg1GxPcsV4YZJqgeZUOSrKfLpKfS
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Roman Vivchar <rva333@protonmail.com>

Add compatible string for mt6797 SMI common.

While here, also wrap 'generation 2' list to 80 characters.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 .../devicetree/bindings/memory-controllers/mediatek,smi-common.yaml  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
index 65931adcc6fc..a2544f5685fa 100644
--- a/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
+++ b/Documentation/devicetree/bindings/memory-controllers/mediatek,smi-common.yaml
@@ -16,7 +16,8 @@ description: |
   MediaTek SMI have two generations of HW architecture, here is the list
   which generation the SoCs use:
   generation 1: mt2701 and mt7623.
-  generation 2: mt2712, mt6779, mt8167, mt8173, mt8183, mt8186, mt8188, mt8189, mt8192 and mt8195.
+  generation 2: mt2712, mt6779, mt6797, mt8167, mt8173, mt8183, mt8186, mt8188,
+  mt8189, mt8192 and mt8195.
 
   There's slight differences between the two SMI, for generation 2, the
   register which control the iommu port is at each larb's register base. But
@@ -48,6 +49,7 @@ properties:
           - mediatek,mt2712-smi-common
           - mediatek,mt6779-smi-common
           - mediatek,mt6795-smi-common
+          - mediatek,mt6797-smi-common
           - mediatek,mt6893-smi-common
           - mediatek,mt8167-smi-common
           - mediatek,mt8173-smi-common
@@ -175,6 +177,7 @@ allOf:
           enum:
             - mediatek,mt2712-smi-common
             - mediatek,mt6795-smi-common
+            - mediatek,mt6797-smi-common
             - mediatek,mt8167-smi-common
             - mediatek,mt8173-smi-common
             - mediatek,mt8189-smi-common

-- 
2.56.1



