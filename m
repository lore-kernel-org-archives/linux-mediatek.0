Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B21606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ydkZ3tA2;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9ayFOKC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=; b=ydkZ3tA2839h5fXqyYZBqVIuxC
	TZSKL2b9QvsfqgoBTdYZkXSJoM8hetu3GefYRjLECr3B/ouwliKAsq0EG5TG26oXa28seYrUn4u6Z
	uVSg5H6Ze22T4p6HelphvYzhqnvAAC8FvfLMdw85R2toS67QMU89qMD5mrH0zoW0pzOOsHj9TGxC2
	NXzuw9z6DMs18xKcS+oKbD/CguJ6/TZFw6Qf2lMTuffWRTZshutV+NxSvzQZRhDLeMEvPFGZicksr
	uLIzoWMoyalKg6MF8j2D5bUfBe35zJy/N3CEsQXvlyd6R9vKbdlcxEG7pLzSx+Mimx4u1AR1fiRC1
	KPgXLsJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf7D-00000004JD7-3vNe;
	Sun, 13 Dec 2026 08:39:32 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf2t-00000004CQ8-43bp;
	Sun, 13 Dec 2026 08:35:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58838614AE;
	Sun, 13 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150903;
	b=I6xY0Zg6WZRx0PaWEQMuO3hWLa7Wvk9wlhcxL2dRkR2VtKLfxfnfZZ8hsC5v2o9T1MIp
	 7plfdxs4BQz78acsJt/JL2Sd+pdBu9Nq76UUo7gRjbjFzHNAHDJBD31k+uFu7dI2w54j4
	 5zEISI0CmHLN9baaUyjUgpyADk0jjC7b+gClmL5/3WQg4bT9+bOYatzw/nXxD6HrJXpnW
	 f/YHb+33RqmK8ckORyfQcXHHRd+k4KnQGAV0ApXRJLnXa2ZrPnByS5qr7cIPcN6h/+d4j
	 f9/dtOMk5go3RY2yhZsretajyGizmq0qszR0UyCewhxJCjrKBc7nLseDfHOauWalzMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150903;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=;
	b=fyB5vO1qkeEgq/Y9vY9XAtKmdUoy2t6bgSwdf1WrVuk2WEK+lFOsMTGV/9AEVA/vyPZk
	 Fye1XjM/V+jinvzr2aFpRYWeuL7U27Teh1dvXp0idNRFSVmVq7Ta5/d0dFMKDzI78u7JX
	 yjHXGvJNZtI2mEVVUJKnGsMxyabs8nArD/vaPISfBVsfixrFPyYw4AvYE3jqZ2f1q2jst
	 d680sXyRunptgXzSpC7i3tB0zCldvXWXVyB9FvfywK5UWFnKFlk1odakR9ye6pEl8jupQ
	 i+nRZJOp7dbQmKBEVsExGrNyOXEC0bHVBoyub4SgnrK+BY6g5i+MAKxcWREHNlsGGBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 630311F01571;
	Sun, 13 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150903;
	bh=bhDljhgl2u3p9Lr0eOQLe+jgA2wNbJA7NfwvVlTp1G0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=C9ayFOKCSHJxNOSj/JK3wn9idY28fBho/PCpgRJrYytu1Wry/7EjXUXZ+lhN+qqDs
	 YbWvf+t1KVN/RwVsbJAW1CcbJp5dff4tcyLyBZir7JqP7qlOcL9pohW8+jFIghwxqe
	 ihDxG4aCH0RXltboT46eDqqQKOkI+pSmzkRetZO74I0siYkJ+P70a2Vq/x2poYO3wF
	 Rew0O0MZiSHo0lI886sGVFS8BBKfUeU6v73IMQI6DZFx+L5LSP4BIoxClNEDEED02e
	 F2z/y0Vms1M4YXZ0Xm/zlG9Vf1D7thvGZbSXXowVBzVVdu9TQ8eREZa7cRHVtKZTGb
	 w3/y3rl38EOiw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E71C2533CF;
	Sun, 13 Dec 2026 08:34:55 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:57 +0530
Subject: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
In-Reply-To: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <Jjian.Zhou@mediatek.com>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150893; l=6888;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=wuzPtesZ1MXXn+Wg4WokHCt3HLYzq7FoT8sx7H+nBRM=;
 b=4puuNeHSUbSZCG9l4fwkyk4LTsbF9vNWmlv1ORZNE0VfBDfNUP+H2/h1GjHvWrle/KUGRWX8d
 R7MejGBdxEvDxFvob3sKtpXGyRNO7TY4NC/qnkI/FaJFpgtMLlhyQ0W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The firmware of the CPU power management microcontroller (MCUPM) of the
MT6983 (Dimensity 9000) uses a reference of the kernel timer to
initialize CPU idle support and synchronize its timestamps.

Publish the reference in the shared SRAM before the PSCI CPU idle
initcall.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 MAINTAINERS                               |  10 +++
 drivers/soc/mediatek/Kconfig              |   9 ++
 drivers/soc/mediatek/Makefile             |   1 +
 drivers/soc/mediatek/mtk-mcupm-timesync.c | 132 ++++++++++++++++++++++++++++++
 4 files changed, 152 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index a6474e59d1e5..66693527f57c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17488,6 +17488,16 @@ L:	netdev@vger.kernel.org
 S:	Supported
 F:	drivers/net/wwan/t7xx/
 
+MEDIATEK TINYSYS SCP DRIVER
+M:	Venkat Yadlapati <venkat.yadlapati@yahoo.com>
+L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/mediatek/mediatek,mt6983-mcupm-timesync.yaml
+F:	Documentation/devicetree/bindings/soc/mediatek/mediatek,tinysys-scp.yaml
+F:	drivers/soc/mediatek/mtk-mcupm-timesync.c
+F:	drivers/soc/mediatek/mtk-tinysys-scp.c
+F:	include/linux/soc/mediatek/mtk-tinysys-scp.h
+
 MEDIATEK USB3 DRD IP DRIVER
 M:	Chunfeng Yun <chunfeng.yun@mediatek.com>
 L:	linux-usb@vger.kernel.org
diff --git a/drivers/soc/mediatek/Kconfig b/drivers/soc/mediatek/Kconfig
index 152f2fb65b8d..645c1e66bd49 100644
--- a/drivers/soc/mediatek/Kconfig
+++ b/drivers/soc/mediatek/Kconfig
@@ -56,6 +56,15 @@ config MTK_INFRACFG
 	  INFRACFG controller contains various infrastructure registers not
 	  directly associated to any device.
 
+config MTK_MCUPM_TIMESYNC
+	bool "MediaTek MCUPM timer synchronization"
+	depends on ARM64 && ARM_ARCH_TIMER
+	help
+	  Publish the kernel timer reference to the CPU power management
+	  microcontroller (MCUPM) on MT6983. Its firmware uses the reference
+	  to initialize CPU idle support and synchronize its timestamps, and
+	  needs it before the PSCI CPU idle states are used.
+
 config MTK_PMIC_WRAP
 	tristate "MediaTek PMIC Wrapper Support"
 	depends on RESET_CONTROLLER
diff --git a/drivers/soc/mediatek/Makefile b/drivers/soc/mediatek/Makefile
index a4d9ca5ad897..13d41042836a 100644
--- a/drivers/soc/mediatek/Makefile
+++ b/drivers/soc/mediatek/Makefile
@@ -4,6 +4,7 @@ obj-$(CONFIG_MTK_TINYSYS_SCP) += mtk-tinysys-scp.o
 obj-$(CONFIG_MTK_DEVAPC) += mtk-devapc.o
 obj-$(CONFIG_MTK_DVFSRC) += mtk-dvfsrc.o
 obj-$(CONFIG_MTK_INFRACFG) += mtk-infracfg.o
+obj-$(CONFIG_MTK_MCUPM_TIMESYNC) += mtk-mcupm-timesync.o
 obj-$(CONFIG_MTK_PMIC_WRAP) += mtk-pmic-wrap.o
 obj-$(CONFIG_MTK_REGULATOR_COUPLER) += mtk-regulator-coupler.o
 obj-$(CONFIG_MTK_MMSYS) += mtk-mmsys.o
diff --git a/drivers/soc/mediatek/mtk-mcupm-timesync.c b/drivers/soc/mediatek/mtk-mcupm-timesync.c
new file mode 100644
index 000000000000..b019aeb13c59
--- /dev/null
+++ b/drivers/soc/mediatek/mtk-mcupm-timesync.c
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <clocksource/arm_arch_timer.h>
+#include <linux/bitfield.h>
+#include <linux/devm-helpers.h>
+#include <linux/io.h>
+#include <linux/mod_devicetable.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/sched/clock.h>
+#include <linux/slab.h>
+
+#define MCUPM_TICK_HI		0x00
+#define MCUPM_TICK_LO		0x04
+#define MCUPM_NS_HI		0x08
+#define MCUPM_NS_LO		0x0c
+#define MCUPM_TIME_FROZEN	BIT(31)
+#define MCUPM_TIME_VERSION	GENMASK(30, 28)
+#define MCUPM_TIME_HIGH_WORD	GENMASK(27, 0)
+
+#define MCUPM_REFRESH_INTERVAL	(30 * 60 * HZ)
+
+struct mtk_mcupm_timesync {
+	void __iomem *base;
+	struct delayed_work work;
+	u32 version;
+};
+
+static void mtk_mcupm_publish_time(struct mtk_mcupm_timesync *sync, bool frozen)
+{
+	unsigned long flags;
+	u64 tick, ns;
+	u32 header;
+
+	local_irq_save(flags);
+	tick = arch_timer_read_counter();
+	ns = sched_clock();
+	local_irq_restore(flags);
+
+	sync->version = (sync->version + 1) & FIELD_MAX(MCUPM_TIME_VERSION);
+	header = FIELD_PREP(MCUPM_TIME_VERSION, sync->version);
+	if (frozen)
+		header |= MCUPM_TIME_FROZEN;
+
+	/* Firmware reads the pair when the headers in both high words match. */
+	writel((upper_32_bits(tick) & MCUPM_TIME_HIGH_WORD) | header,
+	       sync->base + MCUPM_TICK_HI);
+	writel(lower_32_bits(tick), sync->base + MCUPM_TICK_LO);
+	writel(lower_32_bits(ns), sync->base + MCUPM_NS_LO);
+	writel((upper_32_bits(ns) & MCUPM_TIME_HIGH_WORD) | header,
+	       sync->base + MCUPM_NS_HI);
+}
+
+static void mtk_mcupm_refresh(struct mtk_mcupm_timesync *sync)
+{
+	mtk_mcupm_publish_time(sync, false);
+	queue_delayed_work(system_freezable_wq, &sync->work, MCUPM_REFRESH_INTERVAL);
+}
+
+static void mtk_mcupm_sync_work(struct work_struct *work)
+{
+	struct mtk_mcupm_timesync *sync =
+		container_of(to_delayed_work(work), struct mtk_mcupm_timesync, work);
+
+	mtk_mcupm_refresh(sync);
+}
+
+static int mtk_mcupm_timesync_suspend(struct device *dev)
+{
+	struct mtk_mcupm_timesync *sync = dev_get_drvdata(dev);
+
+	cancel_delayed_work_sync(&sync->work);
+	mtk_mcupm_publish_time(sync, true);
+
+	return 0;
+}
+
+static int mtk_mcupm_timesync_resume(struct device *dev)
+{
+	mtk_mcupm_refresh(dev_get_drvdata(dev));
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(mtk_mcupm_timesync_pm_ops,
+				mtk_mcupm_timesync_suspend, mtk_mcupm_timesync_resume);
+
+static int mtk_mcupm_timesync_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct mtk_mcupm_timesync *sync;
+	int ret;
+
+	sync = devm_kzalloc_obj(dev, *sync);
+	if (!sync)
+		return -ENOMEM;
+
+	sync->base = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(sync->base))
+		return PTR_ERR(sync->base);
+
+	ret = devm_delayed_work_autocancel(dev, &sync->work, mtk_mcupm_sync_work);
+	if (ret)
+		return ret;
+
+	platform_set_drvdata(pdev, sync);
+	sync->version = FIELD_GET(MCUPM_TIME_VERSION, readl(sync->base + MCUPM_NS_HI));
+	mtk_mcupm_refresh(sync);
+
+	return 0;
+}
+
+static const struct of_device_id mtk_mcupm_timesync_of_match[] = {
+	{ .compatible = "mediatek,mt6983-mcupm-timesync" },
+	{ }
+};
+
+static struct platform_driver mtk_mcupm_timesync_driver = {
+	.probe = mtk_mcupm_timesync_probe,
+	.driver = {
+		.name = "mtk-mcupm-timesync",
+		.of_match_table = mtk_mcupm_timesync_of_match,
+		.pm = pm_sleep_ptr(&mtk_mcupm_timesync_pm_ops),
+	},
+};
+
+static int __init mtk_mcupm_timesync_init(void)
+{
+	return platform_driver_register(&mtk_mcupm_timesync_driver);
+}
+
+/* The firmware needs a timer reference before the PSCI cpuidle initcall. */
+arch_initcall(mtk_mcupm_timesync_init);

-- 
2.56.1



