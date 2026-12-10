Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78DF606A690
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MkbxnZcY;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=p4yegid+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qbIFKeZOpS4RFk0g85pUc8h5MAu/5JnEEffmenVqzd0=; b=MkbxnZcYaojYc/
	Kq4Vb7RnTrHG6ACiQs0dyU87BXT84lCT6C/yJ7FUQvmNAOvUX5cw3WXFKV/0CnPtNF/Qf53uKg6sX
	ykTe+5iYqvo+kxtQCQf6QZxcxtD/3xwBNIlgCUX85RXkBcOWKPUkbSjeWv2QCyQ/SmNPrwoUgNe1Q
	oChhBj4IJnKig5Ja0o3GwnmrZpZbZUuuVumus4wgyIsehgVYFG8/RdHVWQkDplCTXhk/U1geKXVj+
	E0BkXl2TAg5NazuLAcfrwdHCpxvxcRqmfQi921YGVnPrRM2/GpqlGqEB3KgwL42X6EFy9UiQe4Glf
	aPRbSBmCcK6yneWMAk7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1Y-0000000EUzk-2mCR;
	Thu, 10 Dec 2026 10:05:16 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb1Q-0000000EUvB-1o7E;
	Thu, 10 Dec 2026 10:05:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897105;
	bh=DhJK0hPOLE+H6MQlILfr/9RORVRtdJ7LPls9ntisDCw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=p4yegid+XcsY5rdeVnEWuZ3Lc3GT/gyJtz2fXXLLs3LZxniZq10pdHFI9CqmBBiQ3
	 eILdav/aBm3W0Z9xYeph/XBhclYu8ni1iCa3V4A+KNq7uzUhffz2pTe5A8wrqwDzg9
	 2b4EqBjNuVV/D7A1CJFAtc9tJpEWm+GRFYozb8IZk3EVeQcauebZqMk3pELtn8sg/5
	 7oUuwtdDhoQcxqDJR6dSCA/W+ZONkhsksqA5EsKBasO0poP71aUbDCG/5+hCcGoaAq
	 P48/qtHyUOH1YaeqPU5ouqyQLF/vjrs+Hg/G+I9bxF56EJj1Cfm36zzEM/GpuEN5pM
	 C19r86OuuubXQ==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 025C917E0B59;
	Thu, 10 Dec 2026 11:05:04 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:50 +0100
Subject: [PATCH v3 2/4] dt-bindings: usb: mtu3: add support for MT8189 SoC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-mt8189-add-usb-support-v3-2-c013073fe561@collabora.com>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
In-Reply-To: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1449;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=DhJK0hPOLE+H6MQlILfr/9RORVRtdJ7LPls9ntisDCw=;
 b=kegGt1Z3kK0hD70LUUn/cwhG7O9i3GTmKIfQ7IMqywQkA1WqCWoP7obw7FZsQyajTnJVW+vJE
 9GHk7W59bBSD7ZX1qc4LPm4rssdL15b72Y8Nit44zVokvE+JsN8+49O
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020508_627210_3F7363EF 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Of the five USB controllers present on the MediaTek MT8189 SoC, only
one (0) is behind the Mediatek USB3 DRD Controller (MTU3).

Add compatible and wakeup control for it on MT8189 SoC.

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index 5de41491f060..1153819cd871 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -27,6 +27,7 @@ properties:
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3
           - mediatek,mt8188-mtu3
+          - mediatek,mt8189-mtu3
           - mediatek,mt8192-mtu3
           - mediatek,mt8195-mtu3
           - mediatek,mt8196-mtu3
@@ -206,7 +207,8 @@ properties:
             107 - used by mt8196, IP0, specific 1.07;
             108 - used by mt8196, IP1, specific 1.08;
             109 - used by mt8196, IP2, specific 1.09;
-          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109]
+            110 - used by mt8189, IP0, specific 1.10;
+          enum: [1, 2, 101, 102, 103, 105, 106, 107, 108, 109, 110]
 
   mediatek,u3p-dis-msk:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.56.1


