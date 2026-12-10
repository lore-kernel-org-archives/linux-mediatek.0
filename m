Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E36A60A6F77
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 16:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U9P1BOWv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfRbZMfD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=; b=U9P1BOWv3EZtAcbNCHXov60KTr
	OQnPB08B4UEh69yXZloAlUI6UgX2k8hIUDcsbbtNMLJD53D5dz/n4y3SR7KTuZZ9dP1gtbJC1Oap/
	ppUZgHD3/ixe8Gj8s91fWATpzZdYub5MMe/WujRm8VlGGfEIVLvVucOJVwvvRo61efjQsA9TzM6EW
	Nr68ucX5gr4juUA9nZ51bOB107fZTs7XnU222eqKH5vk3CB4Z03nlLeqXcp5esJ3QtVgMJdy6o4iu
	wlAyR+Hf2cSXdeNXE3Xvmyhuy7YgYf1GIcH4VsL+DRsfqztTHZjCbOKV1O+zQXAPB7Gz+oIEIL7iv
	bGeZMk2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgzG-0000000FxQ1-1JFc;
	Thu, 10 Dec 2026 16:27:18 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgz9-0000000FxJX-3rZ3;
	Thu, 10 Dec 2026 16:27:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2896C61B7D;
	Thu, 10 Dec 2026 16:27:11 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920030;
	b=0g3kz//ODDGgBaZ4rOcN3+5QYeWSj4lhLdx4JkNWfgQPsQwITTSFn+Fn3KtkA2VozS9n
	 SdzByGbUq+h8vQ2CbMMEo8kfmlclUePj51pmtoGEGHJkqSrDynuc+FOdfcVGoo8osnwbl
	 rILLWurWAJQowCPn9g4o9aleVv//zFFuSkEFO/Fr/BKz5pwVCOoNIxehdUBw0LDmOD1Jf
	 oeEXqmyzWlWH8jZkjbDGdnGkzGDhaVJubI5CLz+ZaANhngISPDnu4BV3zAJbAAOGz8elL
	 O/Ny05MkCuy3SuaWrPrW9eoaUcbKK3EzrmFRZQzrD6jYROFV55TYwooGtyIdGLy+RZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920030;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=;
	b=Mdn/UShG6cwsTuTlVoeSFv7p7kS/0dNU9wWDTARaZR9874VXLMIi3KZcR3hqCwUBzgtp
	 rWUFWtWUvUd0T/fSnN2JGZjmOsZvl4TPJQhEqZPhi0nYuPb8oO8z+86N7aqe2w5NB8Acr
	 BuAuET2ouprXt8htxVjcjM0tmhWhLqVYLdtz26iAx0IRQmnu0qX2h3NGqsaGgzbifEAfb
	 7vziOx6UxjGbi/6ffb3+qw69ElRZcsA+UOGCywJkJHubGYMlcFVkIy5T9o1Ja1Vj498EM
	 a4PWhyjALrwF47iF/wcK/jlMVvlE15QUhR0H5RHlETNs+dUnpxywzbyCOolJxB/CkfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1ADF11F0092B;
	Thu, 10 Dec 2026 16:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920030;
	bh=8qOmLFZobr5xAGEyb469LccOXoToGHcPU4fxhv1P4io=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jfRbZMfDDJAEejpIraiDOE2fMDy3lpdPZfyoQQ8R4b1wo3TljUekIM3KMUIvwxPag
	 dc9CHU+w9OoY8TMtT49Eq+/f0EX690B4areOr+NVLk8T2UL0T5aLMEbWMWxu8TVMz2
	 yW552tc4mSGnRO1VHpbbtf1+ZfpfQzmLmHJmYwwpqrMAW3ZoZ/24UBcAuR6Fa069Qi
	 vHQk4pJnrB2E2LrwCo0coWqXo4y3qtyvsT2dLG0PLKtkAGZzR5vmXPcnClmFYuRoDy
	 vNUEacWkQr2+/nVFvTE1Fc0RgvojLPWxZvH8t02M2KJ2WX6HSqHMB+n2gDiVte6XeU
	 mfUGw5ArvTz6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92F315219F;
	Thu, 10 Dec 2026 16:27:09 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:27:07 +0000
Subject: [PATCH RFC net-next v2 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-mt7620-dsa-rfc-draft-20261208-v2-1-18fc0c79bd05@gmail.com>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
In-Reply-To: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920027; l=7878;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=1Ohy2jJNYehl5tLO+hQ0H1GJ/fITuIENOysfJxFiG8U=;
 b=l1hl/oxLX7yvXUHahVPLgcwK8NPpFbpqCbz4ksaKNBl4g0YKcEjk6G+wrqB5+1V2rY6DoAtjZ
 CMAdG9mW3gICCbFRo8nolNlPusSCMR04LE29l6/hyRtGrp+pBvLQadj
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



