Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18985606A6BD
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Se2UZH65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3hCvOp+J2886DoLNmohQtsEzzAUpz/4Qjk/1TtK9LVE=; b=Se2UZH65djAsTI
	QE9/tbbrrA0Zy08b2tkcvy9NGhKek7vatlwEeFLOouqTYR0HhXZGZ8TTiLzL2g2jTG0WQne1LPupY
	RQsGgU7KlGZezF6S1nNDgowVKVHHR7XhZ+fFLvBU8UJvGfizECdDygIMzlsoCv+0BdlOLu0fQt5sl
	9Drypzv22SC4IAYQzJAy3eCT32IXYHEhDhEsHHmHYFiU1JP5kBNf5gR1YfoWKALDEIqwwGpZ+YXII
	ximgzp+dHZzby+2eEE+jFejQ0jGITPiEt3+LVJcnKWEUZIByoFqT3OtE5ly/9sbeUWA+AfTvQ50Sc
	a6golBBIHurFVdGWuwFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ0E-00000000gym-2FoD;
	Thu, 31 Dec 2026 23:56:14 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjQ05-00000000ghA-2Ro9;
	Thu, 31 Dec 2026 23:56:06 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id A6DFA20235;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 6/6] arm64: dts: mediatek: Add Volla Phone Plinius
Date: Fri,  1 Jan 2027 01:55:49 +0200
Message-ID: <20261231-mt6878-initial-v1-6-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155605_770513_B8F95668 
X-CRM114-Status: GOOD (  12.39  )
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

Describe the MT6878-based Volla Phone Plinius with 8 GiB of RAM.
Enable UART0 as serial0.

Reserve 2 MiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../boot/dts/mediatek/mt6878-volla-ansuz.dts  | 37 +++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index a86fb313b1a9..bc0c066ff586 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -6,6 +6,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6797-x20-dev.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6878-volla-ansuz.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-rfb1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7622-bananapi-bpi-r64.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt7981b-cudy-wr3000-v1.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts b/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
new file mode 100644
index 000000000000..6bc514cb71f0
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6878-volla-ansuz.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6878.dtsi"
+
+/ {
+	model = "Volla Phone Plinius";
+	compatible = "volla,ansuz", "gigaset,gs6", "mediatek,mt6878";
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
+		/* 2 MiB for Arm Trusted Firmware. */
+		secmon@48800000 {
+			reg = <0 0x48800000 0 0x200000>;
+			no-map;
+		};
+	};
+};
+
+&uart0 {
+	status = "okay";
+};

