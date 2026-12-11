Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5B0606A6AA
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 21:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UKfnfOus;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PdKDHIOB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=; b=UKfnfOuswfi/T1mWoxUnslyFWc
	8jlCA3pT6qTLZ0A/5qa8HRX27mV1oxrjJnVamgJUdxFBqaINqOpILNR6lf8uZIuI/XkU9jgHXBnPV
	TFKV0p6Jz9kXGFKwQ1ZdU6VaFKEKKh9q3cfWJFQhasReliuvnpgNPf1Dh2VsNYmw+re8sy/HNYOxk
	2rEKy04AK5ZbzJAZkFukBmfFYm3AviW1SY4kcA+A6GBbN/bxp/JNY6kS/SE7O62T3rBYoegwcBtXt
	BhGeGP6Dgd5y5nEveYxr3SaAIcbJNlaKUAppsXZ6IvvEQY3NSOgSJl/qoB5ddFgUFy2Rla6XZ6sYw
	yFt1rX5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8Ic-000000021MZ-3XKF;
	Fri, 11 Dec 2026 21:37:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc8Ib-000000021LV-1Abt;
	Fri, 11 Dec 2026 21:37:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5D12444AC;
	Fri, 11 Dec 2026 21:37:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025024;
	b=f6LsRZKduDCL38F7dFARd8iDQOX7PvyXZCthgfpT8mpW0dppLYY/gAxwAABF7jNX+DDs
	 jeYkITP/pRPlRwdbmkieUEP0ShhRI7oAWgcasWxupL95/96ZQAH2pSrMafd9A8spa96RC
	 TI4OcX/YAWy4deVFEAvS8f6wIvM6A5k8wSz6OYiDKP5VVcsyUbSPXTg553lEDJL27Zar3
	 Vb5/FhrZRd47emu+FK2grVJGlxhOJAVsYpFoI+1XcJ4LGVv+DUhiaQKOyhT8OJdW1sUdO
	 Vas9aoO7S3z5zp81Wsc3k1yBkl9Xz6THr2w8Mql9YBptCMzKjtUzZo6Fn4zpxpR9jVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025024;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=;
	b=ftfLlBlQKRErPk6V6bomE3TKTvL/GL9I6nJFA8tEr00eAiesSupv/3emQXzq3CxszzH2
	 ZsFu4Pmw1SaEdv7hQ35BMpPdj0SqIhOEJSZoxqY8mnrTlgPQEpntHK3yvWxIV7XZ2kVCu
	 5LIH6jCeBxrpNhnOgJy/W02WR296rgDSTe8bhssD/O6a7nIsl6Y6eBmVPrjq+XaNjyquZ
	 6cZQbS5XA9V07hPAqDHVpJnEhUorjkYELT4FT3XUtaAvjvyByFcQwJUvVqm/3usfxKkjT
	 y7Um+EaZ7cSaUfRd9DUO9CTExhqW6b5otxMlF9hDTJBm/yE8KoNqW8FWCfXWJtAIoxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 98ADC1F01563;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025024;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PdKDHIOB8nOA+69spBbqOF/VfnXB+LpHhUGNdUUkJiXYFaNErD+V/+CMXaSQn0/F9
	 /8P9zoAsOxX6qcuQa0monaiaUs+Eql9BMNJlr7g9dVLP3tT38HZ2NNKjBP9PHSAjLt
	 EdOv/Gy+adA4Mod/5SF91ydIre1vrxDp5V5JMRfqttvf+E2MwtYg1kR1xGJZjf4vFB
	 aJRP+d87faodEbtX2w5jbPlvbCbUrkZS1nZQvTi01+IRlKFExguMJsmR1TkXxHc98R
	 LBUm93wVk8B7UW338QIbUPI3SemDftiNon7ld94b3ZBXnejMCcIw0OJSALUVvIVXQV
	 BS4MtUroTlKRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2125052ABD;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:01 +0000
Subject: [PATCH RFC net-next v3 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-1-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=7878;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=1Ohy2jJNYehl5tLO+hQ0H1GJ/fITuIENOysfJxFiG8U=;
 b=iXGrOWixiCMOUwmr6cCveVKV1vxBsEjbNfwbMRkTh73bgkIXN1ni5RHD+PPfplIleWp97zxlL
 /J2fSPyfEl0DQCJvJnWACPYQGrjGMFLbdZ8q+sRsMOknRwvBjTDr3LF
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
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
Reply-To: dormancygrace@gmail.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Gleb Pesin <dormancygrace@gmail.com>

The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
tuning values that depends on the SoC package, written partly to global
registers behind PHY address 1 and partly to each PHY.

Use phy_package_init_once() to program the global registers once per
package. Hold the MDIO bus lock across page selection and restoration.
Serialize the sequence with the package lock so every port sees the
result, including an MDIO error. Use phylib paged accessors for the
per-port tuning and identify the package from the SoC information.

The tuning values come from the Ralink initialisation sequence used by
OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).

The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
have not been verified.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS                            |   1 +
 drivers/net/phy/mediatek/Kconfig       |  10 ++
 drivers/net/phy/mediatek/Makefile      |   1 +
 drivers/net/phy/mediatek/mt7620-ephy.c | 171 +++++++++++++++++++++++++++++++++
 4 files changed, 183 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b6331b007ae7..c139a1100dee 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17052,6 +17052,7 @@ M:	Qingfang Deng <dqfext@gmail.com>
 M:	SkyLake Huang <SkyLake.Huang@mediatek.com>
 L:	netdev@vger.kernel.org
 S:	Maintained
+F:	drivers/net/phy/mediatek/mt7620-ephy.c
 F:	drivers/net/phy/mediatek/mtk-2p5ge.c
 F:	drivers/net/phy/mediatek/mtk-ge-soc.c
 F:	drivers/net/phy/mediatek/mtk-phy-lib.c
diff --git a/drivers/net/phy/mediatek/Kconfig b/drivers/net/phy/mediatek/Kconfig
index 3b9cf82c0cb2..5bec73ec6491 100644
--- a/drivers/net/phy/mediatek/Kconfig
+++ b/drivers/net/phy/mediatek/Kconfig
@@ -21,6 +21,16 @@ config MEDIATEK_GE_PHY
 	  common operations with MediaTek SoC built-in Gigabit
 	  Ethernet PHYs.
 
+config MT7620_EPHY
+	tristate "MediaTek MT7620 Fast Ethernet PHYs"
+	depends on SOC_MT7620 || COMPILE_TEST
+	select PHY_PACKAGE
+	help
+	  Support for the five integrated Fast Ethernet PHYs in MT7620.
+	  The driver configures shared analog registers and per-port tuning,
+	  selected by the SoC package reported by the MT7620 SoC information
+	  driver.
+
 config MEDIATEK_FE_SOC_PHY
 	tristate "MediaTek SoC Fast Ethernet PHYs"
 	depends on SOC_MT7620 || COMPILE_TEST
diff --git a/drivers/net/phy/mediatek/Makefile b/drivers/net/phy/mediatek/Makefile
index 6f9cacf7f906..4980f085ab9c 100644
--- a/drivers/net/phy/mediatek/Makefile
+++ b/drivers/net/phy/mediatek/Makefile
@@ -3,4 +3,5 @@ obj-$(CONFIG_MEDIATEK_2P5GE_PHY)	+= mtk-2p5ge.o
 obj-$(CONFIG_MEDIATEK_FE_SOC_PHY)	+= mtk-fe-soc.o
 obj-$(CONFIG_MEDIATEK_GE_PHY)		+= mtk-ge.o
 obj-$(CONFIG_MEDIATEK_GE_SOC_PHY)	+= mtk-ge-soc.o
+obj-$(CONFIG_MT7620_EPHY)		+= mt7620-ephy.o
 obj-$(CONFIG_MTK_NET_PHYLIB)		+= mtk-phy-lib.o
diff --git a/drivers/net/phy/mediatek/mt7620-ephy.c b/drivers/net/phy/mediatek/mt7620-ephy.c
new file mode 100644
index 000000000000..c7f6aea86640
--- /dev/null
+++ b/drivers/net/phy/mediatek/mt7620-ephy.c
@@ -0,0 +1,171 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT7620 integrated Fast Ethernet PHYs.
+ * Tuning values from the Ralink initialization sequence used by OpenWrt
+ * gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
+ */
+#include <linux/module.h>
+#include <linux/phy.h>
+#include <linux/sys_soc.h>
+
+#include "../phylib.h"
+
+#define MT7620_PHY_ID		0x03a29400
+#define MT7620_PHY_PAGE		0x1f
+
+struct mt7620_ephy_shared {
+	bool bga;
+	int init_err;
+};
+
+static const struct {
+	u16 page;
+	u8 reg;
+	u16 bga;
+	u16 qfn;
+} mt7620_ephy_tuning[] = {
+	{ 0x4000, 17, 0x7444, 0x7444 },
+	{ 0x4000, 19, 0x0114, 0x0117 },
+	{ 0x4000, 22, 0x10cf, 0x10cf },
+	{ 0x4000, 25, 0x6212, 0x6212 },
+	{ 0x4000, 26, 0x0777, 0x0777 },
+	{ 0x4000, 29, 0x4000, 0x4000 },
+	{ 0x4000, 28, 0xc077, 0xc077 },
+	{ 0x4000, 24, 0x0000, 0x0000 },
+	{ 0x3000, 17, 0x4838, 0x4838 },
+	{ 0x2000, 21, 0x0515, 0x0517 },
+	{ 0x2000, 22, 0x0053, 0x0fd2 },
+	{ 0x2000, 23, 0x00bf, 0x00bf },
+	{ 0x2000, 24, 0x0aaf, 0x0aab },
+	{ 0x2000, 25, 0x0fad, 0x00ae },
+	{ 0x2000, 26, 0x0fc1, 0x0fff },
+	{ 0x1000, 17, 0xe7f8, 0xe7f8 },
+};
+
+static const u16 mt7620_ephy_local[] = {
+	0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313,
+};
+
+static int mt7620_ephy_read_page(struct phy_device *phydev)
+{
+	return __phy_read(phydev, MT7620_PHY_PAGE);
+}
+
+static int mt7620_ephy_write_page(struct phy_device *phydev, int page)
+{
+	return __phy_write(phydev, MT7620_PHY_PAGE, page);
+}
+
+static int mt7620_ephy_init_shared(struct phy_device *phydev)
+{
+	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
+	int i, oldpage, ret, restore;
+
+	/* Global analog registers are accessed through PHY address 1. Keep
+	 * the bus locked across page selection, tuning and page restoration.
+	 */
+	phy_lock_mdio_bus(phydev);
+	oldpage = __phy_package_read(phydev, 1, MT7620_PHY_PAGE);
+	if (oldpage < 0) {
+		ret = oldpage;
+		goto unlock;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(mt7620_ephy_tuning); i++) {
+		ret = __phy_package_write(phydev, 1, MT7620_PHY_PAGE,
+					  mt7620_ephy_tuning[i].page);
+		if (ret)
+			break;
+		ret = __phy_package_write(phydev, 1, mt7620_ephy_tuning[i].reg,
+					  shared->bga ? mt7620_ephy_tuning[i].bga :
+					  mt7620_ephy_tuning[i].qfn);
+		if (ret)
+			break;
+	}
+
+	restore = __phy_package_write(phydev, 1, MT7620_PHY_PAGE, oldpage);
+	if (!ret)
+		ret = restore;
+unlock:
+	phy_unlock_mdio_bus(phydev);
+	return ret;
+}
+
+static int mt7620_ephy_config_init(struct phy_device *phydev)
+{
+	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
+	int addr = phydev->mdio.addr;
+	int ret;
+
+	if (addr >= ARRAY_SIZE(mt7620_ephy_local))
+		return -EINVAL;
+
+	/* All ports must see the result of the one shared tuning sequence. */
+	phy_package_lock(phydev);
+	if (phy_package_init_once(phydev))
+		shared->init_err = mt7620_ephy_init_shared(phydev);
+	ret = shared->init_err;
+	phy_package_unlock(phydev);
+	if (ret)
+		return ret;
+
+	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
+	if (ret)
+		return ret;
+
+	return phy_write_paged(phydev, 0xa000, 16, mt7620_ephy_local[addr]);
+}
+
+static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
+	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
+	{ .family = "Ralink", .soc_id = "mt7620n" },
+	{ }
+};
+
+static int mt7620_ephy_probe(struct phy_device *phydev)
+{
+	const struct soc_device_attribute *soc;
+	struct mt7620_ephy_shared *shared;
+	int ret;
+
+	soc = soc_device_match(mt7620_ephy_soc_match);
+	if (!soc)
+		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
+				     "MT7620 SoC identification unavailable\n");
+
+	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
+				    sizeof(*shared));
+	if (ret)
+		return ret;
+
+	shared = phy_package_get_priv(phydev);
+	phy_package_lock(phydev);
+	shared->bga = !!soc->data;
+	phy_package_unlock(phydev);
+
+	return 0;
+}
+
+static struct phy_driver mt7620_ephy_drivers[] = {
+	{
+		PHY_ID_MATCH_MODEL(MT7620_PHY_ID),
+		.name		= "MediaTek MT7620 PHY",
+		.flags		= PHY_IS_INTERNAL,
+		.probe		= mt7620_ephy_probe,
+		.config_init	= mt7620_ephy_config_init,
+		.read_page	= mt7620_ephy_read_page,
+		.write_page	= mt7620_ephy_write_page,
+		.suspend	= genphy_suspend,
+		.resume		= genphy_resume,
+	},
+};
+module_phy_driver(mt7620_ephy_drivers);
+
+static const struct mdio_device_id mt7620_ephy_tbl[] = {
+	{ PHY_ID_MATCH_MODEL(MT7620_PHY_ID) },
+	{ }
+};
+MODULE_DEVICE_TABLE(mdio, mt7620_ephy_tbl);
+
+MODULE_DESCRIPTION("MediaTek MT7620 Fast Ethernet PHY driver");
+MODULE_LICENSE("GPL");

-- 
2.53.0



