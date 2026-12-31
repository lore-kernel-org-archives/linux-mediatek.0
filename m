Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A6360A2611
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3Em2h3ZL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lpuAB/7Tt1kyH5LKQbcqI9s+mArWZeroBgmNLXJt+oI=; b=3Em2h3ZLTlovtk
	GkkTRXol/h5Ham5wOHacllD0RsCRUe28dGD841//Vk1YJ2sn1bJl73jwvD7k4WgUNwDvZtoZbu5bX
	yXjq4RQvzRnCjiZSCgXOAu7IeZlGVO171kfE70bxFvDIuhB/0TewA4fPN2eg0iZ0ertBORI5KlV5D
	FMRafVYZTPIPZxMerMXU056GVpax+qBvYzFiutI2rMxbbE0rAHlJKFpFO/79ge3eTjMmDqV5q2I2R
	QvqJqaQVXlZ+5/vDJAgispWmWqITAbSegvD+/Dn30PSHWpWY+f8npYrivR+SHBGvoVu3XD4XoWD2h
	B5DRa8ZtgCH86fp05JkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxb-00000000eqF-10sg;
	Thu, 31 Dec 2026 23:53:31 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPxP-00000000egj-23wk;
	Thu, 31 Dec 2026 23:53:21 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 9B9CE2022C;
	Thu, 31 Dec 2026 23:53:17 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Arseniy Velikanov <me@adomerle.pw>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-watchdog@vger.kernel.org
Subject: [PATCH 4/8] dt-bindings: watchdog: mediatek: Add MT6789 watchdog
Date: Fri,  1 Jan 2027 01:53:04 +0200
Message-ID: <20261231-mt6789-initial-v1-4-285a59087049@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155319_676713_89C1151B 
X-CRM114-Status: GOOD (  12.38  )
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

The MT6789 watchdog also controls the connectivity MCU reset. This
line sits at bit 12, outside the range of the MT6589 reset controller.

Give MT6789 its own compatible and define the reset ID for the
connectivity MCU.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 .../devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml    | 1 +
 include/dt-bindings/reset/mediatek,mt6789-wdt.h           | 8 ++++++++
 2 files changed, 9 insertions(+)
 create mode 100644 include/dt-bindings/reset/mediatek,mt6789-wdt.h

diff --git a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
index 55e687b4a6fa..4581fd269498 100644
--- a/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
+++ b/Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml
@@ -24,6 +24,7 @@ properties:
           - mediatek,mt6589-wdt
           - mediatek,mt6735-wdt
           - mediatek,mt6768-wdt
+          - mediatek,mt6789-wdt
           - mediatek,mt6795-wdt
           - mediatek,mt6797-wdt
           - mediatek,mt6833-wdt
diff --git a/include/dt-bindings/reset/mediatek,mt6789-wdt.h b/include/dt-bindings/reset/mediatek,mt6789-wdt.h
new file mode 100644
index 000000000000..909387e68112
--- /dev/null
+++ b/include/dt-bindings/reset/mediatek,mt6789-wdt.h
@@ -0,0 +1,8 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+
+#ifndef _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_
+#define _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_
+
+#define MT6789_TOPRGU_CONN_MCU_RST		0
+
+#endif /* _DT_BINDINGS_RESET_MEDIATEK_MT6789_WDT_H_ */

