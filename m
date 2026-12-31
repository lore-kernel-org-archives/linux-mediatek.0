Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7E1606A6B0
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zw2GbrTD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=16ENwQQTL5FzF6ZxH5l7kG8GCKFAqnICkk88lhVnx20=; b=Zw2GbrTDSJw7Jz
	2CaTdCwTumrhmhoIOm5xkKfdRULxAzayh9RWZodLTeuM3TojvjGEUrS45EZO4Y61Km9Yl0ShU0l7T
	SLh8HielIIlfV3FwQvh1Eaigp+xn04vit5IQJCJ0dAT5topjIkwWLAWnyfxIj5O2KJkMDFpamv72o
	qII90JFjA82I3tkoVCcTFbdVtEjSLS9+lT7NhtU24Bgi0JpqOwXZOwHGyXRD14+ZNyim0BzkmJWpX
	soFHe2O3ACIchgSALOqtSpk+fXL9lk6KFFOPGgw1DSk+zt6SBn2F4ba1VqQ2a8rMNa850kdl4P8nj
	PIZiEL3uIMMzPxquSpqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPrV-00000000dlH-2LGQ;
	Thu, 31 Dec 2026 23:47:13 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPqd-00000000dFB-2ctC;
	Thu, 31 Dec 2026 23:46:21 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id BC6B120226;
	Thu, 31 Dec 2026 23:46:12 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 07/10] dt-bindings: watchdog: mediatek: Add MT6763 watchdog
Date: Fri,  1 Jan 2027 01:45:59 +0200
Message-ID: <20261231-mt6763-initial-v1-7-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_154619_818415_6BEA1D77 
X-CRM114-Status: UNSURE (   9.33  )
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
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT6763 and MT6768 watchdogs share the same register layout.
All twelve subsystem reset IDs select the same non-contiguous bits
in SWSYSRST, and neither watchdog needs a write to SWSYSRST_EN.

Use the MT6768 fallback so the existing driver can also provide the
subsystem resets on MT6763.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---

The MT6768 fallback selects mt6768_data because MT6763 and MT6768 have
identical subsystem reset IDs and SWSYSRST bit assignments. The vendor
kernels also use the same registers, request bit and write keys for
direct thermal reset [1, 2]. This suggests we can continue to share
mt6768_data when we add support for direct thermal reset.

[1] https://github.com/HelloVolla/android_kernel_volla_mt6763/blob/e14904901fe526651e09c85acee63401bc445024/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L114-L129
[2] https://github.com/HelloVolla/android_kernel_volla_mt6768/blob/a6c8f07203f4878410226437f7e476a5a16d8c27/drivers/watchdog/mediatek/wdt/common/wdt_v2/mtk_wdt.h#L145-L161

 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml         | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..b8ffd6f8690b 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -52,6 +52,9 @@ properties:
               - mediatek,mt8365-wdt
               - mediatek,mt8516-wdt
           - const: mediatek,mt6589-wdt
+      - items:
+          - const: mediatek,mt6763-wdt
+          - const: mediatek,mt6768-wdt
       - items:
           - const: mediatek,mt6797-wdt
           - const: mediatek,mt6589-wdt

