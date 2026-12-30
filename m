Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824F1606A692
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 08:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kb0oDzFQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IN0XLpWz/d89dm5SZvVfbqenjzubuqnHcXDomuU2UNE=; b=kb0oDzFQpbuJhP
	Yb1R18mDcHF5+33f22I5UYjoBmVsokE0OSbA45e8sQa47haL2p2EvQ5g+Tkk0z4yVNDrKIuMq4hOI
	X76bPY6c5++PTjBG6CJTkOrdlkqxD9UuIX0qaifTKd7jfqEoNvLA64l3TAtcjaR9JjUVTAPeFv/wx
	FZtz70jC+BEQtfrr+zb6ueuW/Yq/FpXLkFppzt20/U1XsRIUwSM2J4pzNsnrRyYzaKI4nrXFcxQVQ
	5G/dZa1KBIZWgAg0d2ab7f4F0TAJUg0JGEkT/WMQviIZzj075k7zQvvg5t/A7Zo24j+7yJXW9wcTu
	ABOFwpbl6Xk3fZQYmXtA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipK8-00000005GuC-159A;
	Wed, 30 Dec 2026 08:46:20 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipJw-00000005Gpa-1aKY;
	Wed, 30 Dec 2026 08:46:09 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 76AD2200C7;
	Wed, 30 Dec 2026 08:46:06 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
Date: Wed, 30 Dec 2026 10:44:38 +0200
Message-ID: <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004608_573475_4A717992 
X-CRM114-Status: UNSURE (   8.88  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Volla Phone and Volla Phone X use the MT6370 flashlight outputs
but have no LEDs connected to the indicator outputs. Requiring an
indicator node makes both device trees fail validation.

Allow boards to omit the indicator node. Keep the existing constraints
on the node when present and leave the flashlight requirement intact.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
index c9574b243046..abd498876f14 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
@@ -104,7 +104,6 @@ required:
   - regulators
   - adc
   - backlight
-  - indicator
   - tcpc
   - charger
   - flashlight

