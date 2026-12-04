Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC67C606A338
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 19:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zFMATzW1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5PsxgDPBDnJcsE5g0Rae6RoCPjSOQuIcJ+v1LzngbIg=; b=zFMATzW1XG35EF
	u8P9ixzGIX6tLg8vV72RAtuiUh8CqY0m0iKmUdKWDhWQkJ/3YHYsJ5fSsCCPCGVjNX1D0dWDfPcbD
	I8NraBbzTIU4deon3mnrTa0EEoTPbMR0pQ1uuYCOGgC5EEQ9KzHywMyPhP4cbuBvDUrT2JTkEJ0wY
	0Sva0I1ukwxo39B3lLBNrfeT9FwXS3LMUxh4CScPyEbtfIczWEb0LXS8P1fd9biiOwTFR1Js/aEdD
	T1xg5KbIMNN7bJu9M9YD+YshAu7Mg6WiCAp84WA++2SDBy8DddlMjLEaeT5fyDwWBNXTw2kKPpMy6
	zy1LohC9WKYm/IWmR+7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ8K-00000001JuZ-1u2U;
	Fri, 04 Dec 2026 19:39:52 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZ7h-00000001Jkx-1jwC
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 19:39:33 +0000
Received: from [2a04:4540:1400:b6fc:7b90:6b35:724f:c910] (helo=bertha10..)
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZZ7Y-00Cjpq-2i;
	Fri, 04 Dec 2026 20:39:04 +0100
From: John Crispin <john@phrozen.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	devicetree@vger.kernel.org,
	lei.dong@airoha.com,
	Linqi.zhang@airoha.com,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-pwm@vger.kernel.org,
	mfd@lists.linux.dev,
	Rajeev.kumar@airoha.com,
	upstream@airoha.com,
	Weifeng.xu@airoha.com,
	zhengping.zhang@airoha.com
Subject: [PATCH v2 2/3] mfd: add Airoha GPIO system controller driver
Date: Fri,  4 Dec 2026 20:38:56 +0100
Message-Id: <20261204193857.3801624-3-john@phrozen.org>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204193857.3801624-1-john@phrozen.org>
References: <20261204193857.3801624-1-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_113914_528917_ADE175A7 
X-CRM114-Status: GOOD (  18.47  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GPIO system controller of the AN7589 holds the pin controller and
the PWM controller. The pin controller is a child node. The PWM
controller has no node, so register it as an MFD cell.

Signed-off-by: John Crispin <john@phrozen.org>
---
Changes in v2:
- Drop <linux/mod_devicetable.h> (Uwe).

 MAINTAINERS                      |  1 +
 drivers/mfd/Kconfig              | 11 +++++++++
 drivers/mfd/Makefile             |  1 +
 drivers/mfd/airoha-gpio-sysctl.c | 42 ++++++++++++++++++++++++++++++++
 4 files changed, 55 insertions(+)
 create mode 100644 drivers/mfd/airoha-gpio-sysctl.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 857ad039c997..196b0be1ab8b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -22334,6 +22334,7 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml
 F:	Documentation/devicetree/bindings/pinctrl/airoha,an7589-pinctrl.yaml
 F:	Documentation/devicetree/bindings/pinctrl/airoha,en7581-pinctrl.yaml
+F:	drivers/mfd/airoha-gpio-sysctl.c
 F:	drivers/pinctrl/airoha/pinctrl-airoha.c
 F:	drivers/pinctrl/airoha/pinctrl-an7589.c
 
diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 81b5cb566996..65afbb32ad16 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -32,6 +32,17 @@ config MFD_ADP5585
 	  the core APIs _only_, you have to select individual components like
 	  the GPIO and PWM functions under the corresponding menus.
 
+config MFD_AIROHA_GPIO_SYSCTL
+	tristate "Airoha GPIO system controller"
+	select MFD_CORE
+	depends on ARCH_AIROHA || COMPILE_TEST
+	depends on OF
+	help
+	  Say yes here to add support for the GPIO system controller of the
+	  Airoha AN7589 SoC. The block holds the pin controller and the PWM
+	  controller. This driver registers the PWM controller, you have to
+	  select the PWM driver under the corresponding menu.
+
 config MFD_ALTERA_A10SR
 	bool "Altera Arria10 DevKit System Resource chip"
 	depends on ARCH_INTEL_SOCFPGA && SPI_MASTER=y && OF
diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
index 0697f8bbb65f..02e01adbc261 100644
--- a/drivers/mfd/Makefile
+++ b/drivers/mfd/Makefile
@@ -200,6 +200,7 @@ obj-$(CONFIG_AB8500_CORE)	+= ab8500-core.o ab8500-sysctrl.o
 obj-$(CONFIG_MFD_TIMBERDALE)    += timberdale.o
 obj-$(CONFIG_PMIC_ADP5520)	+= adp5520.o
 obj-$(CONFIG_MFD_ADP5585)	+= adp5585.o
+obj-$(CONFIG_MFD_AIROHA_GPIO_SYSCTL)	+= airoha-gpio-sysctl.o
 obj-$(CONFIG_MFD_KEMPLD)	+= kempld-core.o
 obj-$(CONFIG_MFD_INTEL_QUARK_I2C_GPIO)	+= intel_quark_i2c_gpio.o
 obj-$(CONFIG_LPC_SCH)		+= lpc_sch.o
diff --git a/drivers/mfd/airoha-gpio-sysctl.c b/drivers/mfd/airoha-gpio-sysctl.c
new file mode 100644
index 000000000000..40b3251200f3
--- /dev/null
+++ b/drivers/mfd/airoha-gpio-sysctl.c
@@ -0,0 +1,42 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Airoha GPIO system controller
+ *
+ * Copyright (C) 2026 John Crispin <john@phrozen.org>
+ */
+
+#include <linux/array_size.h>
+#include <linux/mfd/core.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+static const struct mfd_cell an7589_gpio_sysctl_cells[] = {
+	MFD_CELL_NAME("airoha-an7589-pwm"),
+};
+
+static int airoha_gpio_sysctl_probe(struct platform_device *pdev)
+{
+	return devm_mfd_add_devices(&pdev->dev, PLATFORM_DEVID_NONE,
+				    an7589_gpio_sysctl_cells,
+				    ARRAY_SIZE(an7589_gpio_sysctl_cells),
+				    NULL, 0, NULL);
+}
+
+static const struct of_device_id airoha_gpio_sysctl_of_match[] = {
+	{ .compatible = "airoha,an7589-gpio-sysctl" },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, airoha_gpio_sysctl_of_match);
+
+static struct platform_driver airoha_gpio_sysctl_driver = {
+	.probe = airoha_gpio_sysctl_probe,
+	.driver = {
+		.name = "airoha-gpio-sysctl",
+		.of_match_table = airoha_gpio_sysctl_of_match,
+	},
+};
+module_platform_driver(airoha_gpio_sysctl_driver);
+
+MODULE_AUTHOR("John Crispin <john@phrozen.org>");
+MODULE_DESCRIPTION("Airoha GPIO system controller driver");
+MODULE_LICENSE("GPL");
-- 
2.34.1


