Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FE4606A327
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 09:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wgICDGBY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XacJ80C7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=; b=wgICDGBYC+tob9LTUYiXnTeYN7
	C+ACVgohDTx55JAHr7ViLzH5sKNmm2Pwiv9aUIL5SbYaiAJAwxzdqt4M8cBFuG1G6ms+o2BtnxkLe
	ZYboCpkC45k3ZIBWCDpfiegbP5+Aub2ZpV8QvdsUtVEmUObqSpw1KpilNv+roZYCA5o33QxUT8SlY
	GSb/iKk0kbDNakHIGW04oZtkxkdbC4tJBSUphbSwBm9880hg29ygiYmRyBjWmXhok/Zpd9ImOlvVj
	CFGs3psPeOhkajMg/pbYfoK5OmjTpiaqIklfDXVigsAl+IuVBTc/67U/e1meafff83ICMA7zVN6i/
	pFWR9DwA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlE3-0000000D7OY-2RGT;
	Wed, 16 Dec 2026 09:23:07 +0000
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdlE1-0000000D7Nj-0RWP
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 09:23:06 +0000
Received: by mail-pl1-x629.google.com with SMTP id d9443c01a7336-2f037bc348dso13083215ad.0
        for <linux-mediatek@lists.infradead.org>; Wed, 16 Dec 2026 01:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412984; x=1798017784; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=XacJ80C7PXufef7EUf8IMbG9psGemhHvTuKeJlJd+FAa3/x2Xth9mL1t1lUBqAzK68
         w9DCYR/TBDMFoZD2y/yJZvWvswVjuWbNprq/H7vdl0kcJO6GIZlXREdIRraQsM+wOxj+
         OUkSZQQXKiE3LFmkTZpCpjDmFjG23kK++iZynGJKKyU28GZOHSgW3cwCqmxkKZL6CXKR
         Cmx9DoEYAusgY4C8QzKiM41Wa1v/fjTCxRbXCHMGJeQTyWVCu2zbqMEEDPWz/bZlH9Z7
         q1/qP8NQMIE0VJw0zLqN5nZbMsH6qoU+dWlQIc9MZr1P3yzvzy5Xt+OzAOG+I17psWv/
         jwGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412984; x=1798017784;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W1LM+Ht30emISB8tJFqpE+7ATuu+7jD2MJV4XOYTsYs=;
        b=AZ+rPWbdTyoh+hk3VQG/EerhAnPmLSDkhMwVoe+yyPrtCUPM75u+UsOQfTxcuv7n6Y
         gKwbWQv+eYLv2s1Us+Ld6BaxvtmZJUc8xW0ZUcSVWhM8vTChdvhN8mZBBFXs8AFKtnHZ
         RTFtn6n2F85MKoVrCU4PTJZPTSBNpvJQ2Pp1cw4763b4EldGwMFnWaforRMJKH/eHoNI
         rRybKETNAVCyB0MIKJnvDM6B347wyUr3DStj6vVGlbaElWJIHe77ixibEQfC0saPKXks
         wB4EdCOfUAqfh4NJQhiEuPgHwUiQrsMeEPJ5mk6V8b9azBtwgza7gB/xiCPjQZuYn4Zl
         WmvQ==
X-Forwarded-Encrypted: i=1; AL+hErEbPINIS7qh00QMy39DTEKvgS+N3DCdETrze5e/AcM7Lt9O42ivm/+CJea32YlzwP3/fcuOLTCOePfxyOjs0A==@lists.infradead.org
X-Gm-Message-State: AB4q+uGzG+FiiDS89SnGV3WCD0QVJf42vHdkTl695AT1xkZD5uxnXHkW
	9hBLsFERZf0Y2LzhLGG3NJPjjZ755Uy0GUciNtqyvuwlHWU7gosFqx/e
X-Gm-Gg: AZFdTZfj/AlAzUFM4JEIRMxT0qwQz1yTBwbeyaU1NQtKztm46a/OA/d3weYoU2X9rhM
	fFH0oSTEGQ+kcxmRJNwsp9P/3ra8S9Pgkt55Cr2D28YYp7ONvyDgZgHA5mI460WX+jBM8SQMO8C
	T5OQOaql6PFjnoG8b957NcN/s4Ds56H3a1vvrQsc6boUTuLkh/xn8qz9KTu+HlezTY62m1KxJ+f
	kOXnFNZFBhYac99nfDM5WJFk8+4NGOi9DrspjaxNzadAHDPML+Y0iP6MkzcHZWx5tQ+OkKZ+OfS
	Cs5xc2KKwqxxUOyq6Lb2Q1qsWxxHxpBH1kfwODqy+yZ95LrMeYc6gNKNpLBzUtgy0RqKvo8oY6y
	HFwjSE2aj0WFlWhAGrnoWG/zp8wtLdsE1zzBoGnRXmlyrD8z4zLsHGcEJKPy1+D7gNOz0C3B/eP
	rueZ7/ST3Y2jayqNq1T8UcG9qIgziQepOA9ra3koyvi7ruj2KIs94UpYLlUS62IXX3C2jt8IavI
	yVKS4tF0gf1Dz6p3xJEhaTrOSpyK1mjbcJaSthqju8mAqDNZwaAbHamnC132RohqJJqbWLXsxEo
	iNSd4pk+Oko56obVWIynKwp3ljWeRwrtCHne97Nn9DGlxnn83VPXPs7S1WV6
X-Received: by 2002:a17:903:3c67:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f51ffce729mr17058095ad.61.1797412983581;
        Wed, 16 Dec 2026 01:23:03 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.22])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm40993995ad.23.2026.12.16.01.22.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:23:03 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: Lee Jones <lee@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
	Benjamin Larsson <benjamin.larsson@genexis.eu>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	soc@kernel.org,
	linux-gpio@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v4] soc: airoha: Add EN7581 GPIO system controller provider
Date: Wed, 16 Dec 2026 17:22:44 +0800
Message-ID: <20261216092244.125599-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_012305_158769_0403C8C5 
X-CRM114-Status: GOOD (  30.46  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The EN7581 GPIO system controller is described as a generic syscon and
simple-mfd device. Its pinctrl child fetches the regmap of the parent
DT node with device_node_to_regmap(), which creates a generic sleeping
syscon regmap on the first miss instead of returning -EPROBE_DEFER.
The PWM controller binding defines a second child of the same node, and
the driver fetches the regmap from its parent device node the same way.
Child probe order therefore determines the regmap lock type.

The IRQ core holds the raw interrupt descriptor lock and then calls the
GPIO irq_chip callbacks. Those callbacks use regmap update, clear and
write helpers, so the access path is:

  raw desc->lock
    -> airoha_irq_unmask()/airoha_irq_mask()/airoha_irq_ack()
      -> regmap helpers
        -> generic syscon regmap lock

The pinctrl GPIO IRQ callbacks run in atomic context, but the generic
syscon regmap uses a sleeping lock under PREEMPT_RT. Creating the raw
regmap only in the pinctrl probe is not robust: any child can create
the generic regmap first, in which case
of_syscon_register_regmap() fails with -EEXIST.

Add a dedicated SoC provider driver and register a raw-spinlock regmap
before the pinctrl and PWM platform drivers probe. The simple-mfd
children are created at arch_initcall_sync time and both child drivers
use module_platform_driver(), which registers at device_initcall level.
This provider is registered at subsys_initcall level with
subsys_platform_driver(), so the shared raw regmap is published before
a child driver can create a generic regmap for the same node. A plain
builtin_platform_driver() registration would happen at device_initcall
level as well, and the built-in initcall order follows the
drivers/Makefile link order,
where pinctrl/ comes before soc/, so the pinctrl driver would probe
first and publish the sleeping regmap.

PROBE_FORCE_SYNCHRONOUS keeps the probe out of the asynchronous probe
workqueue. The probe only maps MMIO and registers the regmap, so it
never returns -EPROBE_DEFER.

Map the register window with devm_ioremap() rather than
devm_ioremap_resource(), like of_syscon_register() does with of_iomap().
devm_ioremap_resource() would take an exclusive request_mem_region() on
the whole window and lock out any future DT child whose reg falls
within it with -EBUSY, which is not the semantics of the generic syscon
this node claims to be.

The driver is built-in only and suppresses bind attributes on purpose:
of_syscon_register_regmap() publishes the regmap in the global syscon
list and has no unregister counterpart, so an unbind after publication
would free the regmap through devres while the syscon list still
references it. The registration is the last operation in probe, so no
failure path can release a published regmap.

Make PINCTRL_AIROHA default y on ARM64 ARCH_AIROHA so that Airoha
arm64 platforms get their pin controller without extra configuration,
as requested during review. imply is a weak select: the implied child
drivers with satisfied dependencies then default to y and can still be
turned off by hand, so AN7581/AN7563/AN7583 default y on arm64, while
the EN7523/EN7528 entries depend on 32-bit arm/ECONET and stay n there.
The provider keeps its own default y for ARM64 ARCH_AIROHA, which is
why the select from the EN7581 pinctrl is no longer needed.

Keep the generic syscon DT ABI by accepting any reg window of at least
one 32-bit register and deriving max_register from its actual size
instead of requiring exactly 0xc0 bytes.

This was found by static analysis; no runtime trace is available and no
EN7581 hardware was available for runtime testing. The provider,
pinctrl-airoha, pinctrl-an7581 and pwm-airoha objects were built with
COMPILE_TEST=y and CONFIG_PREEMPT_RT=y under W=1 without warnings, and
checkpatch.pl --strict is clean.

Fixes: 1c8ace2d0725 ("pinctrl: airoha: Add support for EN7581 SoC")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v4:
- Start a new thread instead of replying to v3, as requested by Lee
  Jones.
- Remove Suggested-by: Uwe Kleine-König's review only asked to drop
  <linux/mod_devicetable.h>; the provider design was not his suggestion.
- Drop the pinctrl->sysctl select and make PINCTRL_AIROHA default y on
  ARM64 ARCH_AIROHA, as suggested by Linus Walleij.
- Use subsys_platform_driver() instead of a manual subsys_initcall
  registration, as suggested by Linus Walleij.
- Use devm_ioremap() instead of devm_ioremap_resource() to keep the
  generic syscon no-reservation mapping semantics.
- Drop MODULE_DEVICE_TABLE() and the MODULE_* macros from the built-in
  only driver.
- Drop Cc: stable: the fix uses subsys_platform_driver(), which only
  exists since v7.4; older trees need a manual subsys_initcall variant
  for a backport, so only Fixes: carries the reference.
- Add drivers/soc/airoha/ to the Airoha MAINTAINERS entry.
- Explain why the provider cannot be unbound and why a plain
  builtin_platform_driver() would publish the sleeping regmap first, as
  asked by Linus Walleij.

Link: https://lore.kernel.org/all/20261211051729.542007-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/axnG1S3C390grrCm@monoceros/
---
 MAINTAINERS                                   |  1 +
 drivers/pinctrl/airoha/Kconfig                |  1 +
 drivers/soc/Kconfig                           |  1 +
 drivers/soc/Makefile                          |  1 +
 drivers/soc/airoha/Kconfig                    | 13 +++
 drivers/soc/airoha/Makefile                   |  3 +
 .../soc/airoha/airoha-en7581-gpio-sysctl.c    | 87 +++++++++++++++++++
 7 files changed, 107 insertions(+)
 create mode 100644 drivers/soc/airoha/Kconfig
 create mode 100644 drivers/soc/airoha/Makefile
 create mode 100644 drivers/soc/airoha/airoha-en7581-gpio-sysctl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 0382e6e5f600..575fcae7b32e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2584,6 +2584,7 @@ L:	linux-mediatek@lists.infradead.org (moderated for non-subscribers)
 S:	Odd Fixes
 F:	arch/arm/boot/dts/airoha/
 F:	arch/arm64/boot/dts/airoha/
+F:	drivers/soc/airoha/
 
 ARM/Allwinner SoC Clock Support
 M:	Emilio López <emilio@elopez.com.ar>
diff --git a/drivers/pinctrl/airoha/Kconfig b/drivers/pinctrl/airoha/Kconfig
index 0f0986c81219..09f213dc7e26 100644
--- a/drivers/pinctrl/airoha/Kconfig
+++ b/drivers/pinctrl/airoha/Kconfig
@@ -6,6 +6,7 @@ config PINCTRL_AIROHA
 	tristate "Airoha pin control"
 	depends on OF
 	depends on ARCH_AIROHA || ECONET || COMPILE_TEST
+	default ARM64 && ARCH_AIROHA
 	select PINMUX
 	select GENERIC_PINCONF
 	select GENERIC_PINCTRL_GROUPS
diff --git a/drivers/soc/Kconfig b/drivers/soc/Kconfig
index 483cbdcae153..46f8d227dd48 100644
--- a/drivers/soc/Kconfig
+++ b/drivers/soc/Kconfig
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-only
 menu "SOC (System On Chip) specific Drivers"
 
+source "drivers/soc/airoha/Kconfig"
 source "drivers/soc/amlogic/Kconfig"
 source "drivers/soc/apple/Kconfig"
 source "drivers/soc/aspeed/Kconfig"
diff --git a/drivers/soc/Makefile b/drivers/soc/Makefile
index 5a3efd68355c..a71f59b69b22 100644
--- a/drivers/soc/Makefile
+++ b/drivers/soc/Makefile
@@ -3,6 +3,7 @@
 # Makefile for the Linux Kernel SOC specific device drivers.
 #
 
+obj-y				+= airoha/
 obj-y				+= apple/
 obj-y				+= aspeed/
 obj-$(CONFIG_ARCH_AT91)		+= atmel/
diff --git a/drivers/soc/airoha/Kconfig b/drivers/soc/airoha/Kconfig
new file mode 100644
index 000000000000..587f805026fa
--- /dev/null
+++ b/drivers/soc/airoha/Kconfig
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+config AIROHA_EN7581_SYSCTL
+	bool "Airoha EN7581 GPIO system controller"
+	depends on OF && HAS_IOMEM && ((ARM64 && ARCH_AIROHA) || COMPILE_TEST)
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARM64 && ARCH_AIROHA
+	help
+	  Register the EN7581 GPIO system controller as a regmap provider
+	  before the pinctrl and PWM child drivers probe. The shared regmap
+	  uses a raw spinlock so it can also be reached from GPIO interrupt
+	  callbacks on PREEMPT_RT kernels.
diff --git a/drivers/soc/airoha/Makefile b/drivers/soc/airoha/Makefile
new file mode 100644
index 000000000000..eecf06ec20de
--- /dev/null
+++ b/drivers/soc/airoha/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0-only
+
+obj-$(CONFIG_AIROHA_EN7581_SYSCTL) += airoha-en7581-gpio-sysctl.o
diff --git a/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
new file mode 100644
index 000000000000..ca062244aab8
--- /dev/null
+++ b/drivers/soc/airoha/airoha-en7581-gpio-sysctl.c
@@ -0,0 +1,87 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha EN7581 GPIO system controller
+ *
+ * Copyright (C) 2026 ShanShanZhang <shanshanzhang711@gmail.com>
+ */
+
+#include <linux/init.h>
+#include <linux/io.h>
+#include <linux/ioport.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+
+static int airoha_en7581_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	const struct resource *res;
+	struct regmap *regmap;
+	void __iomem *base;
+	resource_size_t size;
+
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (!res)
+		return -EINVAL;
+
+	size = resource_size(res);
+	if (size < sizeof(u32))
+		return -EINVAL;
+
+	/*
+	 * Use devm_ioremap() instead of devm_ioremap_resource() so, like
+	 * of_syscon_register(), no exclusive request_mem_region() is taken
+	 * and future DT children within this window are not locked out.
+	 */
+	base = devm_ioremap(&pdev->dev, res->start, size);
+	if (!base)
+		return -ENOMEM;
+
+	const struct regmap_config config = {
+		.name = "airoha-gpio-sysctl",
+		.reg_bits = 32,
+		.reg_stride = 4,
+		.val_bits = 32,
+		.max_register = size - sizeof(u32),
+		.max_register_is_0 = size == sizeof(u32),
+		.fast_io = true,
+		.use_raw_spinlock = true,
+	};
+
+	regmap = devm_regmap_init_mmio(&pdev->dev, base, &config);
+	if (IS_ERR(regmap))
+		return PTR_ERR(regmap);
+
+	/*
+	 * The pinctrl and PWM children fetch the parent regmap. Registering
+	 * it here makes the lock type independent of child probe order and
+	 * lets the GPIO interrupt callbacks run on PREEMPT_RT.
+	 */
+	return of_syscon_register_regmap(pdev->dev.of_node, regmap);
+}
+
+static const struct of_device_id airoha_en7581_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,en7581-gpio-sysctl" },
+	{ }
+};
+
+static struct platform_driver airoha_en7581_gpio_sysctl_driver = {
+	.probe = airoha_en7581_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-en7581-gpio-sysctl",
+		.probe_type = PROBE_FORCE_SYNCHRONOUS,
+		.of_match_table = airoha_en7581_gpio_sysctl_of_match,
+		.suppress_bind_attrs = true,
+	},
+};
+
+/*
+ * The simple-mfd children are created at arch_initcall_sync time and their
+ * drivers register at device_initcall level. Register this provider at
+ * subsys_initcall level so the raw regmap is published before any child
+ * driver can call device_node_to_regmap() and create a sleeping generic
+ * regmap for the same node. PROBE_FORCE_SYNCHRONOUS keeps the probe out of
+ * the asynchronous probe workqueue; the probe only maps MMIO and registers
+ * the regmap, so it never returns -EPROBE_DEFER.
+ */
+subsys_platform_driver(airoha_en7581_gpio_sysctl_driver);
-- 
2.43.0


