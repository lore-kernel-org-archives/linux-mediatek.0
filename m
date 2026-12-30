Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD487606A695
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 08:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XF5vFVa5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zVdHDjJqQOw6Q469I5NX1aymaJQAUhDhfTUrW+A1cqo=; b=XF5vFVa5ww899h
	I7ViLWLvjXpSINU61gLLp59M/G5ItB3j9XR66LNE+jIjWW4feT2T0HthNO6iRs2FanQJIdvhOko12
	YT7x0uvpD/6fDyw333VFhKY9Dh+3IMD/XfwURaAqEz/8YcXt1/xHw4/p7hFkqNX9JhrVjusgiF864
	dosdzAEty+JW/t5j+ZF++xx1Ku8RcnqdjWMh1ndLYbdN2+3UFUV2UHD3HZFIKJke1RRq1spvSJCw2
	E1UHZVHQDXXPgF3HDh2bSn+laxBy9fi5Z1Bv1CskK0x++pjNZDpKNbwedsuK4e03h+3BaozWVjFuo
	5jylPtVHkjExrGWYkHCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipKG-00000005Gxt-1oWr;
	Wed, 30 Dec 2026 08:46:28 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xipJz-00000005Gqd-3Wop;
	Wed, 30 Dec 2026 08:46:13 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id F3D8E20221;
	Wed, 30 Dec 2026 08:46:09 +0000 (UTC)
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
Subject: [PATCH 2/2] mfd: mt6370: Register the indicator only when described
Date: Wed, 30 Dec 2026 10:44:39 +0200
Message-ID: <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_004612_043569_EEF518C4 
X-CRM114-Status: GOOD (  14.48  )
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

The MFD core still creates a platform device when it cannot find a
matching child node. On the Volla Phone and Volla Phone X, which have
no indicator LEDs, this causes the MT6370 RGB driver to probe with
zero LED outputs and fail with -EINVAL at boot.

Register the indicator separately when an available child matches
"mediatek,mt6370-indicator". Keep the independent flashlight in the
common cell array so the camera flash remains available on both phones.

Fixes: b2adf788e603 ("mfd: mt6370: Add MediaTek MT6370 support")
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 drivers/mfd/mt6370.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/mfd/mt6370.c b/drivers/mfd/mt6370.c
index a7e5808b98ab..1f14d29d6323 100644
--- a/drivers/mfd/mt6370.c
+++ b/drivers/mfd/mt6370.c
@@ -12,6 +12,7 @@
 #include <linux/kernel.h>
 #include <linux/mfd/core.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <linux/regmap.h>
 
 #include "mt6370.h"
@@ -137,13 +138,14 @@ static const struct mfd_cell mt6370_devices[] = {
 		    NULL, NULL, 0, 0, "mediatek,mt6370-charger"),
 	MFD_CELL_OF("mt6370-flashlight",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-flashlight"),
-	MFD_CELL_OF("mt6370-indicator",
-		    NULL, NULL, 0, 0, "mediatek,mt6370-indicator"),
 	MFD_CELL_OF("mt6370-tcpc",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-tcpc"),
 	MFD_CELL_RES("mt6370-regulator", mt6370_regulator_irqs),
 };
 
+static const struct mfd_cell mt6370_indicator =
+	MFD_CELL_OF("mt6370-indicator", NULL, NULL, 0, 0, "mediatek,mt6370-indicator");
+
 static const struct mfd_cell mt6370_exclusive_devices[] = {
 	MFD_CELL_OF("mt6370-backlight",
 		    NULL, NULL, 0, 0, "mediatek,mt6370-backlight"),
@@ -286,10 +288,21 @@ static int mt6370_probe(struct i2c_client *i2c)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to add the exclusive devices\n");
 
-	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
-				    mt6370_devices, ARRAY_SIZE(mt6370_devices),
-				    NULL, 0,
-				    regmap_irq_get_domain(info->irq_data));
+	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
+				   mt6370_devices, ARRAY_SIZE(mt6370_devices),
+				   NULL, 0, regmap_irq_get_domain(info->irq_data));
+	if (ret)
+		return ret;
+
+	/* Only boards with an indicator describe its LED outputs. */
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
+		if (of_device_is_compatible(child, mt6370_indicator.of_compatible))
+			return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
+						    &mt6370_indicator, 1, NULL, 0,
+						    regmap_irq_get_domain(info->irq_data));
+	}
+
+	return 0;
 }
 
 static const struct of_device_id mt6370_match_table[] = {

