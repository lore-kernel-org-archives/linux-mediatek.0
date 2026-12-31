Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C3F606A6A7
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lfKqSIyG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7HKKSJygzdFNywuYCdQEZSwzzHfDQY5SkwKDJp/5Yng=; b=lfKqSIyGRWuCYk
	wiSjs5wSjNX8GZKgeNxjUM890X0rUkH0tyVVQfe20lWSxQ5LImgxP2SNg+p2/t+4Cx/rHiFpxYwYX
	AurF9mS/ZkS2M/oN7fD+9+T8rwL1MMTjvI2/yMhNsMAiHufj2wuW/v4oKWLY2fb9RLz5z/5Blcpjb
	8oa1kwhtl4uBQaPxkxXCW/e7luLCyrRFcyZsv4vFXUy7c28zP7J3DJeiirfRn4WLxx6PVmxf6cqx3
	+HVGZRqU/Fnl2LHDpJhRIQm6eweln0ktjZVRdvOikmavjbMq+KZDt4gkJOGSxb9v18C8gKdaZfVlC
	8wVITywRlJCPPkF1LITg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPrf-00000000dsI-3cPw;
	Thu, 31 Dec 2026 23:47:23 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPqe-00000000dFL-1Pgy;
	Thu, 31 Dec 2026 23:46:22 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 06BE320228;
	Thu, 31 Dec 2026 23:46:13 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 09/10] arm64: dts: mediatek: Add Volla Phone
Date: Fri,  1 Jan 2027 01:46:01 +0200
Message-ID: <20261231-mt6763-initial-v1-9-5511d03af302@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_154620_528010_4517B2D7 
X-CRM114-Status: GOOD (  14.47  )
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

Describe the MT6763V-based Volla Phone (Yggdrasil) with 4 GiB of
dual-channel LPDDR4X. Enable UART0 for the serial console.

Reserve 256 KiB for Arm Trusted Firmware. The bootloader supplies
the RAM size and the remaining reservations, which depend on the
firmware version.

The stock firmware stalls in PSCI CPU_ON when starting the first CPU
in the second cluster without a separate power-up call. Omit that
cluster, its CPUs and its L2 cache so Linux can start the first four
cores using PSCI alone.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6763-volla-yggdrasil.dts   | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..b26a09808dd0 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -1,6 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6763-volla-yggdrasil.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
new file mode 100644
index 000000000000..17818a1cc3f6
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6763-volla-yggdrasil.dts
@@ -0,0 +1,48 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6763.dtsi"
+
+/*
+ * The shipped firmware requires a separate cluster power-up sequence.
+ * PSCI CPU_ON alone hangs when bringing up the first CPU in cluster 1.
+ */
+/delete-node/ &cluster1_map;
+/delete-node/ &l2_1;
+/delete-node/ &cpu4;
+/delete-node/ &cpu5;
+/delete-node/ &cpu6;
+/delete-node/ &cpu7;
+
+/ {
+	model = "Volla Phone";
+	compatible = "volla,yggdrasil", "gigaset,gs290", "mediatek,mt6763";
+	chassis-type = "handset";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	memory@40000000 {
+		device_type = "memory";
+		reg = <0 0x40000000 0 0>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		/* 256 KiB for Arm Trusted Firmware. */
+		secmon@54600000 {
+			reg = <0 0x54600000 0 0x40000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};

