Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85EA606A6A2
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=swlLmckl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6+uHIAwdnRGl5Vu5sZLsfS30HYlRSHBhD78H5/E5bSE=; b=swlLmckl3weXC/
	2HwcCzTaVJUt/QMY1RqEBRkwNgJVW+agLti/z+1/jJTowTyWHJI6SToLu7cz+9kwKWOtgLL3zzxOX
	O3Z1MCGve8MidbFiEgfKFrIFJ5VUkSlcV3ihN9XgbqRADaIvnjDvuxRWCN11Nq75DiANlDb0Dro1T
	/v3vJnXzEkP0fCZre0Qzi1u0tqrumnhrVvjzGdNKIpPezHWGrm7k8xXTbIp5zOS+1slPrlHEE6qku
	lfv5mDoBer1mfTM7xRVQ+/kbZsjwAk3SceRMXZJJZGLkiwzoZrmRUvv3/89+wEY3Q8Ofw5phqb/5e
	Q8E/emx9h+R3K0hOCHYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPzK-00000000g9h-1fGQ;
	Thu, 31 Dec 2026 23:55:18 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPye-00000000fZ9-0L9L;
	Thu, 31 Dec 2026 23:54:38 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 3DD842022B;
	Thu, 31 Dec 2026 23:54:34 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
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
Subject: [PATCH 5/7] watchdog: mediatek: Add MT6877 support
Date: Fri,  1 Jan 2027 01:54:23 +0200
Message-ID: <20261231-mt6877-initial-v1-5-f92ca163cf21@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155436_268774_A72F9A1A 
X-CRM114-Status: GOOD (  20.02  )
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

On MT6877 the connectivity reset is at offset 0x200, bit 12, and
the GPU reset is at offset 0x208, bit 2. A table of bit numbers
relative to WDT_SWSYSRST cannot describe both registers.

Allow a reset ID to select a register, bit and settling time. Keep
a pointer to the SoC data instead of copying each reset field into
the device. Preserve the existing single-register paths.

Replace the high byte with the write key on each banked update.
Flush the GPU write before waiting 10 us after each edge, as required
by the vendor GPU reset sequence.

Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/blob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_drv/connv2/platform/mt6877/include/mt6877_consys_reg_offset.h#L56-L57
Link: https://github.com/HelloVolla/android_kernel_modules_volla_mt6877/blob/27187a69f78f08421d3d1c65e5f1ec24b6ec4fd5/connectivity/conninfra/conn_drv/connv2/platform/mt6877/mt6877_pos.c#L1478-L1484
Link: https://github.com/xiaomi-mediatek-devs/android_kernel_xiaomi_mt6877/blob/e01b96d7bb9312eb87f88d0fba118c26a0fc3484/drivers/gpu/mediatek/gpufreq/v1/mt6877/mtk_gpufreq_plat.c#L3880-L3894
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 drivers/watchdog/mtk_wdt.c | 73 +++++++++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 21 deletions(-)

diff --git a/drivers/watchdog/mtk_wdt.c b/drivers/watchdog/mtk_wdt.c
index 45d56e8b5ef0..191e6a4df9a8 100644
--- a/drivers/watchdog/mtk_wdt.c
+++ b/drivers/watchdog/mtk_wdt.c
@@ -14,6 +14,7 @@
 #include <dt-bindings/reset/mediatek,mt6768-wdt.h>
 #include <dt-bindings/reset/mediatek,mt6795-resets.h>
 #include <dt-bindings/reset/mediatek,mt6797-wdt.h>
+#include <dt-bindings/reset/mediatek,mt6877-wdt.h>
 #include <dt-bindings/reset/mediatek,mt8167-wdt.h>
 #include <dt-bindings/reset/mt7986-resets.h>
 #include <dt-bindings/reset/mt8183-resets.h>
@@ -63,6 +64,7 @@
 #define WDT_SWRST_KEY		0x1209
 
 #define WDT_SWSYSRST		0x18U
+#define WDT_SWSYS_RST_KEY_MASK	GENMASK(31, 24)
 #define WDT_SWSYS_RST_KEY	0x88000000
 
 #define WDT_SWSYSRST_EN		0xfc
@@ -85,13 +87,18 @@ struct mtk_wdt_dev {
 	struct reset_controller_dev rcdev;
 	bool disable_wdt_extrst;
 	bool reset_by_toprgu;
-	bool has_swsysrst_en;
-	const u8 *toprgu_sw_rst_tb;
-	int toprgu_sw_rst_num;
+	const struct mtk_wdt_data *soc;
+};
+
+struct mtk_wdt_reset {
+	u16 reg;
+	u8 bit;
+	u8 delay_us;
 };
 
 struct mtk_wdt_data {
 	const u8 *toprgu_sw_rst_tb;
+	const struct mtk_wdt_reset *reset_map;
 	const int toprgu_sw_rst_num;
 	const bool has_swsysrst_en;
 };
@@ -157,6 +164,16 @@ static const struct mtk_wdt_data mt6797_data = {
 	.toprgu_sw_rst_num = ARRAY_SIZE(mt6797_toprgu_sw_rst_tb),
 };
 
+static const struct mtk_wdt_reset mt6877_resets[] = {
+	[MT6877_TOPRGU_CONN_RST] = { .reg = 0x200, .bit = 12 },
+	[MT6877_TOPRGU_MFG_RST] = { .reg = 0x208, .bit = 2, .delay_us = 10 },
+};
+
+static const struct mtk_wdt_data mt6877_data = {
+	.reset_map = mt6877_resets,
+	.toprgu_sw_rst_num = ARRAY_SIZE(mt6877_resets),
+};
+
 static const struct mtk_wdt_data mt7629_data = {
 	.toprgu_sw_rst_num = MT7629_TOPRGU_SW_RST_NUM,
 };
@@ -242,34 +259,49 @@ static void toprgu_reset_sw_en_unlocked(struct mtk_wdt_dev *data,
 static int toprgu_reset_update(struct reset_controller_dev *rcdev,
 			       unsigned long id, bool assert)
 {
-	unsigned int tmp;
+	struct mtk_wdt_dev *data = container_of(rcdev, struct mtk_wdt_dev, rcdev);
+	const struct mtk_wdt_data *soc = data->soc;
+	unsigned int reg = WDT_SWSYSRST;
+	unsigned int delay_us = 0;
 	unsigned long flags;
-	struct mtk_wdt_dev *data =
-		 container_of(rcdev, struct mtk_wdt_dev, rcdev);
-
-	if (data->toprgu_sw_rst_tb) {
-		if (id >= data->toprgu_sw_rst_num) {
-			dev_err(rcdev->dev, "Invalid reset ID: %lu (>=%u)\n",
-				id, data->toprgu_sw_rst_num);
-			return -EINVAL;
-		}
-		id = data->toprgu_sw_rst_tb[id];
+	u32 tmp;
+
+	if ((soc->reset_map || soc->toprgu_sw_rst_tb) &&
+	    id >= soc->toprgu_sw_rst_num)
+		return -EINVAL;
+
+	if (soc->reset_map) {
+		const struct mtk_wdt_reset *rst = &soc->reset_map[id];
+
+		reg = rst->reg;
+		delay_us = rst->delay_us;
+		id = rst->bit;
+	} else if (soc->toprgu_sw_rst_tb) {
+		id = soc->toprgu_sw_rst_tb[id];
 	}
 
 	spin_lock_irqsave(&data->lock, flags);
 
-	if (assert && data->has_swsysrst_en)
+	if (assert && soc->has_swsysrst_en)
 		toprgu_reset_sw_en_unlocked(data, id, true);
 
-	tmp = readl(data->wdt_base + WDT_SWSYSRST);
+	tmp = readl(data->wdt_base + reg);
+	if (soc->reset_map)
+		tmp &= ~WDT_SWSYS_RST_KEY_MASK;
 	if (assert)
 		tmp |= BIT(id);
 	else
 		tmp &= ~BIT(id);
 	tmp |= WDT_SWSYS_RST_KEY;
-	writel(tmp, data->wdt_base + WDT_SWSYSRST);
+	writel(tmp, data->wdt_base + reg);
+
+	if (delay_us) {
+		/* Flush the write before timing the reset edge. */
+		readl(data->wdt_base + reg);
+		udelay(delay_us);
+	}
 
-	if (!assert && data->has_swsysrst_en)
+	if (!assert && soc->has_swsysrst_en)
 		toprgu_reset_sw_en_unlocked(data, id, false);
 
 	spin_unlock_irqrestore(&data->lock, flags);
@@ -599,9 +631,7 @@ static int mtk_wdt_probe(struct platform_device *pdev)
 
 	wdt_data = of_device_get_match_data(dev);
 	if (wdt_data) {
-		mtk_wdt->toprgu_sw_rst_num = wdt_data->toprgu_sw_rst_num;
-		mtk_wdt->toprgu_sw_rst_tb = wdt_data->toprgu_sw_rst_tb;
-		mtk_wdt->has_swsysrst_en = wdt_data->has_swsysrst_en;
+		mtk_wdt->soc = wdt_data;
 
 		err = toprgu_register_reset_controller(pdev,
 						       wdt_data->toprgu_sw_rst_num);
@@ -657,6 +687,7 @@ static const struct of_device_id mtk_wdt_dt_ids[] = {
 	{ .compatible = "mediatek,mt6795-wdt", .data = &mt6795_data },
 	{ .compatible = "mediatek,mt6797-wdt", .data = &mt6797_data },
 	{ .compatible = "mediatek,mt6833-wdt" },
+	{ .compatible = "mediatek,mt6877-wdt", .data = &mt6877_data },
 	{ .compatible = "mediatek,mt6895-wdt" },
 	{ .compatible = "mediatek,mt7629-wdt", .data = &mt7629_data },
 	{ .compatible = "mediatek,mt7986-wdt", .data = &mt7986_data },

