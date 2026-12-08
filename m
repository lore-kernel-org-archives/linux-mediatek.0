Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72B60606A686
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 20:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oUwANuzB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jbuUoHXS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pYcOrUhd7Y0kEsDf27DuQcPhdGtU7WdjvShwdx/Mn1I=; b=oUwANuzBAm1UFyj1L5+dSqbnp3
	M1xj4UYNJMwHm39cfUsRa2rY701UPsxXfg6IDWDH26QUbv2d9vHWs5T6Ht46LgEcOKELKoF995Ses
	aaql+I1EFR+pNNxARaBo98DsYHx7jgwQUTPmRe+udypa867xR41fOa5x1F7mUXPLunn847EpEGZ5w
	qRC+67LMBGos4ba1VmWDx+829jXlyAuJd5SU+vz5NseLE/CBXiY6G97y2XHoD2jY+7DNFS04xbcMG
	3/ITahRHENJvxF8/PyNGbACOug1WtVAEBTOERkZwf1MXxnbY+chz+P+Q0RLwIguLdTdEZpxTuis21
	oXiLVa6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yQ-0000000AHlC-0nBI;
	Tue, 08 Dec 2026 20:39:42 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb1yC-0000000AHeX-2JPD;
	Tue, 08 Dec 2026 20:39:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFFBF6220C;
	Tue,  8 Dec 2026 20:39:27 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762367;
	b=H55x/yocbiaVZwZnhO/vHFRfBpWdqVWqZjyrVTGnibEyK0CjUe/SNMTe/rFQT1SBjScb
	 Vr+rxrwA2cteH8S//DSs3WjpHE2OQoKsGYvjpnMJuV5OKiEni8SQ7osDcbWTd4qUbUY3c
	 GB2BLVZM8iDJUeQiigYqU5c7t5IsuYOwidcsKl+3BPc7W4iqnzst9/RHJ5meDwpCCfYv5
	 kozS1IVtPJ/lIwrptsO9v91AkGTu484ee3OPS1MFjyH7RIx9kb9hu0+4d+Mpu+Xn1hRUO
	 bQyDc5v9PqXPuvGspbgtNwf0OjHLPzmUQAv3OWJEqkYKE3C1IxuP7/hzIjgye9zOtxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pYcOrUhd7Y0kEsDf27DuQcPhdGtU7WdjvShwdx/Mn1I=;
	b=AV6Q1cpMNb2zq4ZHYq1gPZiLfqP5qUF0609RYwhYdvh6mFFMHsol9YauJNEiQYpNVaWL
	 bTjz1t+TNIxOS+D0m+S7tLBbmQLUFmCC/opmUgq6sYHbz5is9w94nh+kN8YEcgJ8rpg1/
	 0nwx6918lYt8IuWnlztkRlU7mUmMdDPrCzMh9ZrJt2tcOESBwu9ad3MQCd3pIkBjnRUxI
	 rGV2GjRk98grG1hb/aOYalUaleBfe2hcsB+aEitqrJFhTqYZpcWm3L2W9zzHQbi3v3xTa
	 dLaEvMOHbzKouyEgCOpf4Dg0VlPGnwj+9b5ukHCmtEFnQ4SzafA64UbKx4txHI7olfQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 378231F0092B;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762367;
	bh=pYcOrUhd7Y0kEsDf27DuQcPhdGtU7WdjvShwdx/Mn1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jbuUoHXS8VmJs+H78z9SOEwd9nki9eni1x/JR8MaRqax3i+igarSG8WW1OsIvE7MR
	 btcNDWcZVsGD2oYl4TWpwr0SoDgzjFI4RAopNknspbrarQcf9mKfgww+c/3BUjQIKV
	 kqYS0BxFEGEKWVhWrukC6HkK1RC0wnxsD73MH4K1WY9NdBi8HE/wm3wzD+sQ64XoB3
	 t3s0Nll5ITKQ6iYT99+D94Xhnyo6R4YnXGFfmVna3HcJb0OFB2dzmJh18hB6Cb9Nhb
	 HQu6XY+vNajtcsYJjdGO9/wfrTDD5reGL9WYkdeBuY+JayBWvz/oxZCjrZtsY5xqmG
	 cPJxQLhsppQ6Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B95F551595;
	Tue,  8 Dec 2026 20:39:25 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:26 +0000
Subject: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=8035;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=ZcKx/2MfvIGhd80SQRy8SbknumKagPzL9zNIAOzk/s0=;
 b=vPcZKW1qc/Pj/RIDwbFdzsDe1CyWps+9pxPC82/3pkDVNJvOaMNexATXA7xCLqGLsyb6ltF0j
 da4Z2ap+dN+C3rpAHO5tIHS69nnjEWHdMZLvGneXczF9buNCOTpT0XM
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Add a PHY driver for them. PHY package state makes sure the global
registers are written once; the sequence holds the MDIO bus lock across
page selection, restores the page on errors, and is only marked done
when every write succeeded so that a failed attempt can be retried. The
per-port part uses the phylib paged accessors. The package is taken
from the SoC information.

The tuning values come from the Ralink initialisation sequence used by
OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).

The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
have not been verified.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS                   |   1 +
 drivers/net/phy/Kconfig       |  10 +++
 drivers/net/phy/Makefile      |   1 +
 drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
 4 files changed, 187 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index b6331b007ae7..be89e141c5c8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
 F:	drivers/net/phy/mediatek/mtk-phy-lib.c
 F:	drivers/net/phy/mediatek/mtk-ge.c
 F:	drivers/net/phy/mediatek/mtk.h
+F:	drivers/net/phy/mt7620-ephy.c
 F:	drivers/phy/mediatek/phy-mtk-xfi-tphy.c
 
 MEDIATEK I2C CONTROLLER DRIVER
diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
index 30e9d22c8d1a..c52a25c98993 100644
--- a/drivers/net/phy/Kconfig
+++ b/drivers/net/phy/Kconfig
@@ -366,6 +366,16 @@ config MOTORCOMM_PHY
 	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
 	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
 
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
 config NATIONAL_PHY
 	tristate "National Semiconductor PHYs"
 	help
diff --git a/drivers/net/phy/Makefile b/drivers/net/phy/Makefile
index 579066a638f0..7374917264a6 100644
--- a/drivers/net/phy/Makefile
+++ b/drivers/net/phy/Makefile
@@ -83,6 +83,7 @@ obj-$(CONFIG_MICROCHIP_T1_PHY)	+= microchip_t1.o
 obj-$(CONFIG_MICROCHIP_T1S_PHY) += microchip_t1s.o
 obj-$(CONFIG_MICROSEMI_PHY)	+= mscc/
 obj-$(CONFIG_MOTORCOMM_PHY)	+= motorcomm.o
+obj-$(CONFIG_MT7620_EPHY)		+= mt7620-ephy.o
 obj-$(CONFIG_NATIONAL_PHY)	+= national.o
 obj-$(CONFIG_NCN26000_PHY)	+= ncn26000.o
 nxp-c45-tja-objs		+= nxp-c45-tja11xx.o
diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
new file mode 100644
index 000000000000..a07d1b47bfda
--- /dev/null
+++ b/drivers/net/phy/mt7620-ephy.c
@@ -0,0 +1,175 @@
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
+#include "phylib.h"
+
+#define MT7620_PHY_ID		0x03a29400
+#define MT7620_PHY_COUNT	5
+#define MT7620_PHY_PAGE		0x1f
+
+struct mt7620_ephy_shared {
+	bool bga;
+	bool initialized;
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
+	static const struct {
+		u16 page;
+		u8 reg;
+		u16 bga;
+		u16 qfn;
+	} tuning[] = {
+		{ 0x4000, 17, 0x7444, 0x7444 },
+		{ 0x4000, 19, 0x0114, 0x0117 },
+		{ 0x4000, 22, 0x10cf, 0x10cf },
+		{ 0x4000, 25, 0x6212, 0x6212 },
+		{ 0x4000, 26, 0x0777, 0x0777 },
+		{ 0x4000, 29, 0x4000, 0x4000 },
+		{ 0x4000, 28, 0xc077, 0xc077 },
+		{ 0x4000, 24, 0x0000, 0x0000 },
+		{ 0x3000, 17, 0x4838, 0x4838 },
+		{ 0x2000, 21, 0x0515, 0x0517 },
+		{ 0x2000, 22, 0x0053, 0x0fd2 },
+		{ 0x2000, 23, 0x00bf, 0x00bf },
+		{ 0x2000, 24, 0x0aaf, 0x0aab },
+		{ 0x2000, 25, 0x0fad, 0x00ae },
+		{ 0x2000, 26, 0x0fc1, 0x0fff },
+		{ 0x1000, 17, 0xe7f8, 0xe7f8 },
+	};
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
+	for (i = 0; i < ARRAY_SIZE(tuning); i++) {
+		ret = __phy_package_write(phydev, 1, MT7620_PHY_PAGE,
+					  tuning[i].page);
+		if (ret)
+			break;
+		ret = __phy_package_write(phydev, 1, tuning[i].reg,
+					  shared->bga ? tuning[i].bga :
+					  tuning[i].qfn);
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
+	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
+	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
+	int ret = 0;
+
+	/* Retry failed initialization; do not retune the other active PHYs
+	 * when one port is reattached or resumes from power down.
+	 */
+	phy_package_lock(phydev);
+	if (!shared->initialized) {
+		ret = mt7620_ephy_init_shared(phydev);
+		if (!ret)
+			shared->initialized = true;
+	}
+	phy_package_unlock(phydev);
+	if (ret)
+		return ret;
+
+	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
+	if (ret)
+		return ret;
+
+	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
+}
+
+static const bool mt7620_ephy_bga = true;
+static const bool mt7620_ephy_qfn;
+
+static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
+	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
+	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },
+	{ }
+};
+
+static int mt7620_ephy_probe(struct phy_device *phydev)
+{
+	const struct soc_device_attribute *soc;
+	struct mt7620_ephy_shared *shared;
+	int ret;
+
+	/* The integrated MDIO bus uses the hardware's base address zero. */
+	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
+		return -EINVAL;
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
+	shared->bga = *(const bool *)soc->data;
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



