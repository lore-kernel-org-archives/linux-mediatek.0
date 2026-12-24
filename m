Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB48606A324
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 14:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m+/ZQEje;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=H6fvyPFt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAlBEF8O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=a3N7a0VY3XII1WtFvWkCeI/Eyzt0S1ycqiUtQW84gJA=; b=m+/ZQEjeTl6FYg
	lDl1jxELradIWa3upioh0VIMAEUivPJqUvOyv3S+6UpTc6uj+JskauqNYA2gIuJnQGvYiV4GiXUkH
	nP6LhBdPTUshIiX38cv51R5d2NIW47p9QBTevMcSp2wrinEyoGgcoYVA3QH0lb9wqYYXO3kMekcPH
	k4mK+gvHtUq/bzckWK4s0SxA1ToJXoA5yErYJM4RpJPc52RFyOzuyiyAdUNsNFw5nI5zRfl8XJfDQ
	EEwmJOabvjuKV6x6lYlt9IQLMvxhKlOGAAuh8vI0mDhITtqW4eFZAv1ZrLR/QqBs9i5t/AYNEFRZw
	UJqw4Ny/zVgooA92Bn+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkH4-0000000FJYh-0MO8;
	Thu, 24 Dec 2026 14:58:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkH2-0000000FJXx-29WG
	for linux-mediatek@bombadil.infradead.org;
	Thu, 24 Dec 2026 14:58:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=a3N7a0VY3XII1WtFvWkCeI/Eyzt0S1ycqiUtQW84gJA=; b=H6fvyPFtGuEKdFD0Yv82+g1r7+
	ODEtJ4DNJ/rkmY3hvpLjus1x6ag+20bK58jI1tz96/rI87THyTYuYH1rCdnPpYz/WbIcsEkru/nMh
	ab2VMwH2fsU4QwnFRVCl1bbKW59XR1wTO4wPE8QKi1ky+X0LqCkGOQns+NV+9zh0CI3HOVjjplFWb
	CwJR6jJ4+8Jz+YntN49JbRGFbOg1BIRcS7riLKfa6G0dqQk1iB2ABgOh+LOtIelq/7FzmuQMa6Vff
	iVhcr764ETcb33rHdkWLUkDMJcOdXkSH4SwyYhTr41Eq2pufTXpUJYB42MLdF0IQyt1Cw6IBuGG0C
	OMAEp5Rg==;
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkGx-0000000D1zN-4BhG
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 14:58:30 +0000
Received: by mail-pj1-x102e.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so1759049a91.3
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 06:58:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798124306; x=1798729106; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3N7a0VY3XII1WtFvWkCeI/Eyzt0S1ycqiUtQW84gJA=;
        b=nAlBEF8O3NX1wYYfD1qJrU3FI9DHEGL3/unD7aNWHKIW+h7N+L/0ypNPBQZ2YinhzD
         17wxwbOM4dYaJdTrFDAOeFajhBj12/48BnKWJi24TJ7wS7h5Zk3YeNqiRHmippcOJbe3
         H3HAXRf/b0ATMGo7M+o4L9qhi1RhrMsVFPKSpe35/AwnGh/Lr5GCOjKguFPRtk5ZIBiH
         romUsH9gVYN4SbVxzS60SRoqXM8WVnkrjVhJKXh7qh4uqXuo6ru7ibZrNVkUdV5uCWoj
         vVJ0fzN3592NznkkOVuGdkwA76mzknd2w1PO8xerOq4yxJRIFStHkSeRrX1gWCyswYE4
         cz7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798124306; x=1798729106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3N7a0VY3XII1WtFvWkCeI/Eyzt0S1ycqiUtQW84gJA=;
        b=VLuSx75PLU9Xn+fJrq38SWt8pZQwhym4P55JjTbYsepC2JDE0zAuTdACy6ORY0m6ib
         tkAorIojSosNmi8gtiWyxz/LSgWLVuQfAqmKEAVjj95azZmK86V0Bgb3mxkFBjqQ7EBx
         RShuqXeS4xLihAghwrAThiM6ybifQYu3mD1Nv13H9vUlZMPewTTt8VMEKYHSAq36stYZ
         W+1tt5ThkmzhvgJDkFTu6wkSCZWbVtnV/R05XV/hxKDbrFKBaiOOTxdL+rRchqZ16Ptt
         22Bphy1qiwcQqDvDJTR5TdSwuCTXmHOoT5rn1sjgln0k+VgHe3ps6Vk0uY+0dpAkUOnE
         NWUw==
X-Forwarded-Encrypted: i=1; AL+hErGHeI64Gsu1E6JRrfpz4LnZNkbLlzbPVc1sLnv4dxBR6incDqxe3MJz03lJsTNcpdPASPx2nqL1HqBAzuuTHQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGflwP47v1147B5wHOktzG8oBNEUN0p7atpR05tBFbXBnzJ/i9k
	GO0Hyswdj6VDihz728ItQVkprUzCmUDeBzTQX44iEVu/6jVsWk0KyO7P
X-Gm-Gg: AZFdTZcxIXts5sJA4QxmJvK0RNbTFKyR/PJp60Scjb/QkamlMd1X+RdaT+ZoFtWu3DQ
	1jPLJ5LESg3SSE+9o49596UX0LWpY1Lb9f1547aToPR7JZEk4SBkZ1iV5BCAc/5hzA6GAd0gDHz
	wufa9D0C/hMhPlG4iOFAwcIS1QycdiIPp5tjM2trMpRiMwhaZDKpM6ZtKbArfjpAWrhvdYFaoMQ
	k1kmVukeqlz5c+TZJA1NXtHueAKmmmCNzLkM2HookMUxnhZSXxG+ndEMhOTf0VGds/NcwvWGIs6
	7c61sgp4DrzeA6kWOwEchkoZsWQcO7YhCzGkKKv00CwQB6h4jQx07OPj9XqR1eHcwbWydIDviQw
	RqGphNCVRlwOxPYjZkVMPiOz1BFV5LzjNkorh47QOMJqBzJSkZFZ2ICTAlODsaxztMuQcR9qNwu
	RvTJrgeDusMWrQmBE1itujgUhTlwn8ZPeHdZm660m/pqd0dQopQVc+/AcUBIBEcP925izfG7kRZ
	4mqZLMMxd8Oa2jBQXJIN9z2Dh+YF21/HCYXOZ27oz8N2HE5Idd6PPcMxF/IHpab0HUod+WPlOWS
	IXr6/3i4hvd5kI2dLDTq8yJJT3aM5eQr+6KpxpF7Db51z0YlmpI39A8C1ErITxdG1LYXo7kQyR9
	ba08EqQQaSPw2PRuijMH0CWkcrNkA27tPNloTnVN3buKf4vj1
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bbbb4c8c65mr7856222a91.38.1798124305428;
        Thu, 24 Dec 2026 06:58:25 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:18ea:31bc:2e02:6ee1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm5783086a91.2.2026.12.24.06.58.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 06:58:25 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v3 2/2] arm64: dts: mediatek: Add MT8189 Skywalker platform based Tarkin
Date: Thu, 24 Dec 2026 20:27:59 +0530
Message-ID: <78a3461b9677a186966c8449955429c66a0d5e93.1798123859.git.sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <cover.1798123859.git.sinha.aryan03@gmail.com>
References: <cover.1798123859.git.sinha.aryan03@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_145828_474437_B0EA369F 
X-CRM114-Status: GOOD (  17.28  )
X-Spam-Score: 0.1 (/)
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

Tarkin is an ASUS Chromebook based on Google's MT8189 Skywalker platform.
Add the common Skywalker dtsi and the board file for Tarkin.

This covers the debug UART, eMMC, SD slot, PMIC, EC on SPI0 (keyboard,
battery and Type-C), the GSC TPM and the trackpad. Tarkin has a HID over
I2C trackpad at 0x15 or an Elan one at 0x2c, hence both are marked
fail-needs-probe and left to the ChromeOS hardware prober.

The EC resets the PMIC on these boards, so the watchdog external reset
is disabled, like the other MediaTek Chromebooks.

Display, GPU, audio, USB, UFS and PCIe are left out for now.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 arch/arm64/boot/dts/mediatek/Makefile         |   1 +
 .../dts/mediatek/mt8189-skywalker-tarkin.dts  |  62 +++
 .../boot/dts/mediatek/mt8189-skywalker.dtsi   | 438 ++++++++++++++++++
 3 files changed, 501 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
 create mode 100644 arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi

diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/mediatek/Makefile
index e6a8109ff..cb8c01ea8 100644
--- a/arch/arm64/boot/dts/mediatek/Makefile
+++ b/arch/arm64/boot/dts/mediatek/Makefile
@@ -155,6 +155,7 @@ dtb-$(CONFIG_ARCH_MEDIATEK) += mt8188-geralt-ciri-sku4.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8188-geralt-ciri-sku5.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8188-geralt-ciri-sku6.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8188-geralt-ciri-sku7.dtb
+dtb-$(CONFIG_ARCH_MEDIATEK) += mt8189-skywalker-tarkin.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8192-asurada-hayato-r1.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8192-asurada-spherion-r0.dtb
 dtb-$(CONFIG_ARCH_MEDIATEK) += mt8192-evb.dtb
diff --git a/arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts b/arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
new file mode 100644
index 000000000..5b76d0ca9
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt8189-skywalker-tarkin.dts
@@ -0,0 +1,62 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Google Inc.
+ */
+
+/dts-v1/;
+#include "mt8189-skywalker.dtsi"
+
+/ {
+	model = "Google Tarkin board";
+	chassis-type = "laptop";
+	compatible = "google,tarkin", "mediatek,mt8189";
+};
+
+&i2c7 {
+	trackpad@2c {
+		compatible = "elan,ekth3000";
+		reg = <0x2c>;
+		interrupts-extended = <&pio 125 IRQ_TYPE_LEVEL_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&trackpad_pins>;
+		vcc-supply = <&pp3300_s3>;
+		wakeup-source;
+
+		status = "fail-needs-probe";
+	};
+};
+
+&i2c_tunnel {
+	/delete-node/ sbs-battery@b;
+
+	battery: sbs-battery@f {
+		compatible = "sbs,sbs-battery";
+		reg = <0xf>;
+		sbs,i2c-retry-count = <2>;
+		sbs,poll-retry-count = <10>;
+	};
+};
+
+&mmc0 {
+	vmmc-supply = <&mt6359_vemc_1_ldo_reg>;
+	vqmmc-supply = <&mt6359_vufs_ldo_reg>;
+
+	status = "okay";
+};
+
+&mmc1 {
+	status = "disabled";
+};
+
+&mt6359_vpa_buck_reg {
+	regulator-min-microvolt = <1000000>;
+	regulator-max-microvolt = <1000000>;
+};
+
+&mt6359_vufs_ldo_reg {
+	regulator-always-on;
+};
+
+&trackpad {
+	status = "fail-needs-probe";
+};
diff --git a/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi b/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi
new file mode 100644
index 000000000..45b97cf23
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt8189-skywalker.dtsi
@@ -0,0 +1,438 @@
+// SPDX-License-Identifier: (GPL-2.0 OR MIT)
+/*
+ * Copyright (C) 2025 Google Inc.
+ */
+
+#include "mt8189.dtsi"
+#include "mt6359.dtsi"
+#include "mt8189-pinfunc.h"
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+
+/ {
+	aliases {
+		i2c3 = &i2c3;
+		i2c7 = &i2c7;
+		mmc0 = &mmc0;
+		mmc1 = &mmc1;
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	ppvar_sys: regulator-ppvar-sys {
+		compatible = "regulator-fixed";
+		regulator-name = "ppvar_sys";
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	/* system wide 3.3V rail, controlled by the EC */
+	pp3300_z1: regulator-pp3300-z1 {
+		compatible = "regulator-fixed";
+		regulator-name = "pp3300_z1";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&ppvar_sys>;
+	};
+
+	/* separately switched 3.3V rail, controlled by the PMIC */
+	pp3300_s3: regulator-pp3300-s3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pp3300_s3";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&pp3300_z1>;
+	};
+};
+
+&i2c3 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c3_pins>;
+
+	status = "okay";
+
+	tpm@50 {
+		compatible = "google,cr50";
+		reg = <0x50>;
+		interrupts-extended = <&pio 138 IRQ_TYPE_EDGE_FALLING>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&gsc_int_pin>;
+	};
+};
+
+&i2c7 {
+	clock-frequency = <400000>;
+	pinctrl-names = "default";
+	pinctrl-0 = <&i2c7_pins>;
+
+	status = "okay";
+
+	trackpad: trackpad@15 {
+		compatible = "hid-over-i2c";
+		reg = <0x15>;
+		hid-descr-addr = <0x0001>;
+		interrupts-extended = <&pio 125 IRQ_TYPE_LEVEL_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&trackpad_pins>;
+		post-power-on-delay-ms = <10>;
+		vdd-supply = <&pp3300_s3>;
+		wakeup-source;
+	};
+};
+
+&mmc0 {
+	bus-width = <8>;
+	cap-mmc-highspeed;
+	cap-mmc-hw-reset;
+	hs400-ds-delay = <0x1481b>;
+	max-frequency = <200000000>;
+	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
+	mmc-hs400-enhanced-strobe;
+	no-sd;
+	no-sdio;
+	non-removable;
+	pinctrl-names = "default", "state_uhs";
+	pinctrl-0 = <&mmc0_pins_default>;
+	pinctrl-1 = <&mmc0_pins_uhs>;
+	supports-cqe;
+};
+
+&mmc1 {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	cd-gpios = <&pio 136 GPIO_ACTIVE_LOW>;
+	max-frequency = <200000000>;
+	no-mmc;
+	no-sdio;
+	pinctrl-names = "default", "state_uhs";
+	pinctrl-0 = <&mmc1_pins_default>;
+	pinctrl-1 = <&mmc1_pins_uhs>;
+	sd-uhs-sdr50;
+	sd-uhs-sdr104;
+	vmmc-supply = <&mt6359_vpa_buck_reg>;
+	vqmmc-supply = <&mt6359_vsim1_ldo_reg>;
+	mediatek,tuning-step = <64>;
+
+	status = "okay";
+};
+
+/* SoC supplies without a consumer in the device tree */
+&mt6359_va09_ldo_reg {
+	regulator-always-on;
+};
+
+&mt6359_vbbck_ldo_reg {
+	regulator-always-on;
+};
+
+&mt6359_vgpu11_buck_reg {
+	regulator-always-on;
+};
+
+&mt6359_vmodem_buck_reg {
+	regulator-always-on;
+};
+
+&mt6359_vpa_buck_reg {
+	regulator-min-microvolt = <3000000>;
+	regulator-max-microvolt = <3000000>;
+};
+
+&mt6359_vproc2_buck_reg {
+	regulator-always-on;
+};
+
+&mt6359_vpu_buck_reg {
+	regulator-always-on;
+};
+
+&mt6359_vrf12_ldo_reg {
+	regulator-always-on;
+};
+
+&mt6359_vsram_md_ldo_reg {
+	regulator-always-on;
+};
+
+&pio {
+	uart0_pins: uart0-pins {
+		pins-bus {
+			pinmux = <PINMUX_GPIO31__FUNC_UTXD0>,
+				 <PINMUX_GPIO32__FUNC_URXD0>;
+			bias-pull-up;
+		};
+	};
+
+	i2c3_pins: i2c3-pins {
+		pins-bus {
+			pinmux = <PINMUX_GPIO57__FUNC_SCL3>,
+				 <PINMUX_GPIO58__FUNC_SDA3>;
+			bias-disable;
+		};
+	};
+
+	i2c7_pins: i2c7-pins {
+		pins-bus {
+			pinmux = <PINMUX_GPIO65__FUNC_SCL7>,
+				 <PINMUX_GPIO66__FUNC_SDA7>;
+			bias-disable;
+			drive-strength = <4>;
+		};
+	};
+
+	spi0_pins: spi0-pins {
+		pins-bus {
+			pinmux = <PINMUX_GPIO69__FUNC_SPIM0_CSB>,
+				 <PINMUX_GPIO70__FUNC_SPIM0_CLK>,
+				 <PINMUX_GPIO71__FUNC_SPIM0_MO>,
+				 <PINMUX_GPIO72__FUNC_SPIM0_MI>;
+		};
+	};
+
+	ec_int_pins: ec-int-pins {
+		pins-int {
+			pinmux = <PINMUX_GPIO132__FUNC_GPIO132>;
+			bias-disable;
+			input-enable;
+		};
+	};
+
+	gsc_int_pin: gsc-int-pins {
+		pins-int {
+			pinmux = <PINMUX_GPIO138__FUNC_GPIO138>;
+			input-enable;
+		};
+	};
+
+	trackpad_pins: trackpad-pins {
+		pins-int {
+			pinmux = <PINMUX_GPIO125__FUNC_GPIO125>;
+			bias-disable;
+			input-enable;
+		};
+	};
+
+	mmc0_pins_default: mmc0-default-pins {
+		pins-cmd-dat {
+			pinmux = <PINMUX_GPIO156__FUNC_MSDC0_DAT7>,
+				 <PINMUX_GPIO157__FUNC_MSDC0_DAT6>,
+				 <PINMUX_GPIO158__FUNC_MSDC0_DAT5>,
+				 <PINMUX_GPIO159__FUNC_MSDC0_DAT4>,
+				 <PINMUX_GPIO161__FUNC_MSDC0_CMD>,
+				 <PINMUX_GPIO163__FUNC_MSDC0_DAT3>,
+				 <PINMUX_GPIO164__FUNC_MSDC0_DAT2>,
+				 <PINMUX_GPIO165__FUNC_MSDC0_DAT1>,
+				 <PINMUX_GPIO166__FUNC_MSDC0_DAT0>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			drive-strength = <6>;
+			input-enable;
+		};
+		pins-clk {
+			pinmux = <PINMUX_GPIO162__FUNC_MSDC0_CLK>;
+			bias-pull-down = <MTK_PUPD_SET_R1R0_10>;
+			drive-strength = <6>;
+		};
+		pins-rst {
+			pinmux = <PINMUX_GPIO160__FUNC_MSDC0_RSTB>;
+			bias-disable;
+			drive-strength = <6>;
+		};
+	};
+
+	mmc0_pins_uhs: mmc0-uhs-pins {
+		pins-cmd-dat {
+			pinmux = <PINMUX_GPIO156__FUNC_MSDC0_DAT7>,
+				 <PINMUX_GPIO157__FUNC_MSDC0_DAT6>,
+				 <PINMUX_GPIO158__FUNC_MSDC0_DAT5>,
+				 <PINMUX_GPIO159__FUNC_MSDC0_DAT4>,
+				 <PINMUX_GPIO161__FUNC_MSDC0_CMD>,
+				 <PINMUX_GPIO163__FUNC_MSDC0_DAT3>,
+				 <PINMUX_GPIO164__FUNC_MSDC0_DAT2>,
+				 <PINMUX_GPIO165__FUNC_MSDC0_DAT1>,
+				 <PINMUX_GPIO166__FUNC_MSDC0_DAT0>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			drive-strength = <8>;
+			input-enable;
+		};
+		pins-clk {
+			pinmux = <PINMUX_GPIO162__FUNC_MSDC0_CLK>;
+			bias-pull-down = <MTK_PUPD_SET_R1R0_10>;
+			drive-strength = <8>;
+		};
+		pins-ds {
+			pinmux = <PINMUX_GPIO167__FUNC_MSDC0_DSL>;
+			bias-pull-down = <MTK_PUPD_SET_R1R0_10>;
+			drive-strength = <8>;
+		};
+		pins-rst {
+			pinmux = <PINMUX_GPIO160__FUNC_MSDC0_RSTB>;
+			bias-disable;
+		};
+	};
+
+	mmc1_pins_default: mmc1-default-pins {
+		pins-cmd-dat {
+			pinmux = <PINMUX_GPIO168__FUNC_MSDC1_CMD>,
+				 <PINMUX_GPIO170__FUNC_MSDC1_DAT0>,
+				 <PINMUX_GPIO171__FUNC_MSDC1_DAT1>,
+				 <PINMUX_GPIO172__FUNC_MSDC1_DAT2>,
+				 <PINMUX_GPIO173__FUNC_MSDC1_DAT3>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			drive-strength = <8>;
+			input-enable;
+		};
+
+		pins-clk {
+			pinmux = <PINMUX_GPIO169__FUNC_MSDC1_CLK>;
+			bias-pull-down = <MTK_PUPD_SET_R1R0_10>;
+			drive-strength = <8>;
+		};
+
+		pins-insert {
+			pinmux = <PINMUX_GPIO136__FUNC_GPIO136>;
+			bias-pull-up;
+			input-enable;
+		};
+	};
+
+	mmc1_pins_uhs: mmc1-uhs-pins{
+		pins-cmd-dat {
+			pinmux = <PINMUX_GPIO168__FUNC_MSDC1_CMD>,
+				 <PINMUX_GPIO170__FUNC_MSDC1_DAT0>,
+				 <PINMUX_GPIO171__FUNC_MSDC1_DAT1>,
+				 <PINMUX_GPIO172__FUNC_MSDC1_DAT2>,
+				 <PINMUX_GPIO173__FUNC_MSDC1_DAT3>;
+			bias-pull-up = <MTK_PUPD_SET_R1R0_01>;
+			drive-strength = <8>;
+			input-enable;
+		};
+
+		pins-clk {
+			pinmux = <PINMUX_GPIO169__FUNC_MSDC1_CLK>;
+			bias-pull-down = <MTK_PUPD_SET_R1R0_10>;
+			drive-strength = <8>;
+		};
+	};
+
+};
+
+&pmic {
+	interrupts-extended = <&pio 194 IRQ_TYPE_LEVEL_HIGH>;
+};
+
+&spi0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&spi0_pins>;
+	mediatek,pad-select = <0>;
+
+	status = "okay";
+
+	cros_ec: ec@0 {
+		compatible = "google,cros-ec-spi";
+		reg = <0>;
+		#gpio-cells = <2>;
+		gpio-controller;
+		interrupts-extended = <&pio 132 IRQ_TYPE_LEVEL_LOW>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&ec_int_pins>;
+		spi-max-frequency = <3000000>;
+
+		i2c_tunnel: i2c-tunnel {
+			compatible = "google,cros-ec-i2c-tunnel";
+			#address-cells = <1>;
+			#size-cells = <0>;
+			google,remote-bus = <4>;
+		};
+
+		typec {
+			compatible = "google,cros-ec-ucsi";
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			usb_c0: connector@0 {
+				compatible = "usb-c-connector";
+				reg = <0>;
+				data-role = "host";
+				label = "left";
+				power-role = "dual";
+				try-power-role = "source";
+			};
+
+			usb_c1: connector@1 {
+				compatible = "usb-c-connector";
+				reg = <1>;
+				data-role = "host";
+				label = "right";
+				power-role = "dual";
+				try-power-role = "source";
+			};
+		};
+	};
+};
+
+&uart0 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart0_pins>;
+
+	status = "okay";
+};
+
+&watchdog {
+	mediatek,disable-extrst;
+};
+
+#include <arm/cros-ec-keyboard.dtsi>
+#include <arm/cros-ec-sbs.dtsi>
+
+&keyboard_controller {
+	keypad,num-columns = <15>;
+
+	function-row-physmap = <
+		MATRIX_KEY(0x00, 0x02, 0)	/* T1 */
+		MATRIX_KEY(0x03, 0x02, 0)	/* T2 */
+		MATRIX_KEY(0x02, 0x02, 0)	/* T3 */
+		MATRIX_KEY(0x01, 0x02, 0)	/* T4 */
+		MATRIX_KEY(0x03, 0x04, 0)	/* T5 */
+		MATRIX_KEY(0x02, 0x04, 0)	/* T6 */
+		MATRIX_KEY(0x01, 0x04, 0)	/* T7 */
+		MATRIX_KEY(0x02, 0x09, 0)	/* T8 */
+		MATRIX_KEY(0x01, 0x09, 0)	/* T9 */
+		MATRIX_KEY(0x00, 0x04, 0)	/* T10 */
+		MATRIX_KEY(0x00, 0x01, 0)	/* T11 */
+		MATRIX_KEY(0x01, 0x05, 0)	/* T12 */
+	>;
+
+	linux,keymap = <
+		CROS_STD_MAIN_KEYMAP
+		MATRIX_KEY(0x00, 0x02, KEY_BACK)		/* T1 */
+		MATRIX_KEY(0x03, 0x02, KEY_REFRESH)		/* T2 */
+		MATRIX_KEY(0x02, 0x02, KEY_ZOOM)		/* T3 */
+		MATRIX_KEY(0x01, 0x02, KEY_SCALE)		/* T4 */
+		MATRIX_KEY(0x03, 0x04, KEY_SYSRQ)		/* T5 */
+		MATRIX_KEY(0x02, 0x04, KEY_BRIGHTNESSDOWN)	/* T6 */
+		MATRIX_KEY(0x01, 0x04, KEY_BRIGHTNESSUP)	/* T7 */
+		MATRIX_KEY(0x02, 0x09, KEY_MUTE)		/* T8 */
+		MATRIX_KEY(0x01, 0x09, KEY_VOLUMEDOWN)		/* T9 */
+		MATRIX_KEY(0x00, 0x04, KEY_VOLUMEUP)		/* T10 */
+		MATRIX_KEY(0x00, 0x01, KEY_MICMUTE)		/* T11 */
+		MATRIX_KEY(0x01, 0x05, KEY_CONTROLPANEL)	/* T12 */
+		MATRIX_KEY(0x03, 0x05, KEY_PREVIOUSSONG)	/* T13 */
+		MATRIX_KEY(0x00, 0x09, KEY_PLAYPAUSE)		/* T14 */
+		MATRIX_KEY(0x00, 0x0b, KEY_NEXTSONG)		/* T15 */
+		MATRIX_KEY(0x03, 0x00, KEY_LEFTMETA)		/* Search */
+		MATRIX_KEY(0x01, 0x0e, KEY_LEFTCTRL)		/* Left Control */
+		MATRIX_KEY(0x06, 0x0d, KEY_LEFTALT)		/* Left Alt */
+		MATRIX_KEY(0x03, 0x0e, KEY_RIGHTCTRL)		/* Right Control */
+		MATRIX_KEY(0x06, 0x0a, KEY_BACKSLASH)		/* Backslash */
+	>;
+};
-- 
2.46.0


