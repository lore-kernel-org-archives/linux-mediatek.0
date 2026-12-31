Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA5C606A686
	for <linux-mediatek@archiver.kernel.org>; Thu, 31 Dec 2026 23:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EkuECUZB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PQs3jm+Vy1/EII3sCvuEj8MMrHc/3bznCc/FxxW7CgM=; b=EkuECUZBT03uT8
	3mZQVi2lJCb6nhuXysKiEVyQuDzggjqBaGb9DFMy431yeMwQKKND1EEGjVfunJo7krYmf6dT1/Jcc
	CqdgJ4HunVCPl7/oAz6Kulih8XdD2kjmAjR80b11aljEASgDu3OxfDxRRL17qbxOyPpmDS6/iSAMN
	6o6pKauuTLTKomDJLEBYpA9EBzZSUXzw8gUMfNrNMIMAWamwa6lIiToN2vdn56UgVnx9/d+7ccnX2
	5ZITjLmHcNEdmM3i1ecaL9IH+WcQSAe+XRwp6Sqv1WFC4y4XXn1w6rFLD5BbtBE+0JlGxfGiRw8WW
	wOWJGYvFJshRZmZuujVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPw2-00000000eOS-3ibk;
	Thu, 31 Dec 2026 23:51:55 +0000
Received: from mail.erikinkinen.fi ([172.234.120.78])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjPvq-00000000eGN-2m9H;
	Thu, 31 Dec 2026 23:51:44 +0000
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id B75E520221;
	Thu, 31 Dec 2026 23:51:40 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Roman Vivchar <rva333@protonmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: mediatek: Add Volla Phone 22
Date: Fri,  1 Jan 2027 01:51:28 +0200
Message-ID: <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_155142_849722_4CFD4401 
X-CRM114-Status: GOOD (  13.70  )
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the MT6768 description for the MT6769Z-based Volla Phone 22. Enable
UART0 for the serial console.

Reserve 384 KiB for Arm Trusted Firmware. The bootloader supplies
the RAM banks and the remaining reservations, which depend on the
firmware version.

The stock firmware stalls when Linux enters the shared PSCI CPU sleep
state. Disable that state on this board and retain architectural idle.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/Makefile         |  1 +
 .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index 4fe50c95321f..713b403d55a4 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -2,6 +2,7 @@
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt2712-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6755-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6768-xiaomi-merlin.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt6769-volla-mimameid.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6779-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-evb.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt6795-sony-xperia-m5.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
new file mode 100644
index 000000000000..a44f74752045
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
@@ -0,0 +1,43 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
+
+/dts-v1/;
+
+#include "mt6768.dtsi"
+
+/ {
+	model = "Volla Phone 22";
+	compatible = "volla,mimameid", "gigaset,gs5",
+		     "mediatek,mt6769", "mediatek,mt6768";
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
+		/* 384 KiB for Arm Trusted Firmware. */
+		secmon@4ce00000 {
+			reg = <0 0x4ce00000 0 0x60000>;
+			no-map;
+		};
+	};
+};
+
+&cpu_sleep {
+	/* The firmware stalls when entering this state through PSCI alone. */
+	status = "disabled";
+};
+
+&uart0 {
+	status = "okay";
+};

