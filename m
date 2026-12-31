Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB54606A6A4
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=410ZihcF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dOsdXVQlla9qEX9d2QVM1Bogqgl9UrFWcy6ee2n76eI=; b=410ZihcFsYxe5P
	Yb10kdisIGmG5haEERZ3dCLSdHiZP4BOoQX9SDXe7BvtdC+IxVkXAlG5KxPMgYoNC9/y80GWJmOWn
	NzDnDjh0XvbqQy0qdCy/DT21mjFrSjdoqlGIQxi88ItkM1yBC3cW71LU/RvW3Jmp0Od2XVpfB7U7M
	xR4v1GLLbBkDLU3nkHykUDiYUE/coYOxNiWJL5NUC6tgwMwV5AQ6OED43VN1qLmMTBeteKunLl7L3
	4H737cU11bZK55WTbB1Tsz7/PQokfqpAn/XhVm84wjIY0qV90xUAg399KMVJfHwpL7LLn1pwPI6uI
	L9AkIDX8oL53wPRsNTMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPqv-00000000dNl-3FJ8;
	Thu, 31 Dec 2026 23:46:37 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPqa-00000000dDt-2hve;
	Thu, 31 Dec 2026 23:46:18 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 4DC1D20223;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Thomas Gleixner <tglx@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 04/10] dt-bindings: interrupt-controller: mediatek: Add MT6763 SYSIRQ
Date: Fri,  1 Jan 2027 01:45:56 +0200
Message-ID: <20261231-mt6763-initial-v1-4-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_154616_847950_7342310C 
X-CRM114-Status: UNSURE (   9.41  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT6763 splits its interrupt polarity controls across two register banks.
Require both ranges, as on MT6797, and use the MT6577 fallback for the
common SYSIRQ interface.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../interrupt-controller/mediatek,mt6577-sysirq.yaml         | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
index b94fc3cec175..15ac72556db6 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/mediatek,mt6577-sysirq.yaml
@@ -27,6 +27,7 @@ properties:
               - mediatek,mt6589-sysirq
               - mediatek,mt6592-sysirq
               - mediatek,mt6755-sysirq
+              - mediatek,mt6763-sysirq
               - mediatek,mt6765-sysirq
               - mediatek,mt6779-sysirq
               - mediatek,mt6795-sysirq
@@ -63,7 +64,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: mediatek,mt6797-sysirq
+            enum:
+              - mediatek,mt6763-sysirq
+              - mediatek,mt6797-sysirq
     then:
       properties:
         reg:

