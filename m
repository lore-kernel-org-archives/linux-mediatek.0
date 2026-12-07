Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B83D606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 16:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wu7oNDn6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSitsoGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=; b=Wu7oNDn6RY7Oau
	5f7ApLkSNx8sKzF22C7HbKXZQuR643qqPs+uhzP+n74NapQ5k7HGUwcemPiYhjUImE1bRVhk5R1IG
	VK6jSgUWAxJyl+1Fk7h0h+0GDXR41G8AMcdvEAiU/viG0fosLIeYIwmBRpKTqC6WlH5t9vGaja7P+
	nXgHUKzZb2LjrTeqjYpjqN0l0E1Bg0pdW4ywpHrwBN9io7m5EJp2vDuLK34QKUpx85PVYNfZDWRCg
	EV9rSFmjCdVpz4pk+2122GOLiChG3auH0Q33o75nUzD3BAlLVULay/oOcGmieABGxKIUWuC7TTMzs
	zzouDrBx4E2c/Y7u4DJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac1P-00000006ZkP-0ieO;
	Mon, 07 Dec 2026 16:57:03 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac12-00000006ZIx-3xV8
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 16:56:45 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-48dee593f18so3778181f8f.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 08:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662596; x=1797267396; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=PSitsoGOdgkKuoI64ogd+080bx8Hc9A/I2iFe9Upj7OzcCnyY13DB8NLSNkc4FwJoC
         etZ4h1zHeIhIBo6DdTgz3EhK8on0E1m1Rfl7HnyjmcqQIyRaEp4RziEuLu7kcYZOgBBF
         spxid0Sj+3x1TVqrejqWTfHW8Qvkf/WNJQWVf+T4jjwEQJXoMTJ6P8PgzmwyeHivcn9z
         B6aOkkCdqb7zm5KfZId0rITU2jrQ1FE8fyIZ8rfvt0MtcHC6CuWHZzze3m8qn9/w23Y7
         KvAJQACOe8EH9u5YTajBd1okT/UsckQzZEb9tK1HfE2I6u0NKk6WFyeI6b/gi0Q11vpL
         6XvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662596; x=1797267396;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=jYWWZM8tzwbro3b08xRuvVMlvW2kN4ok3gJbOzVWF9nFSztkbqkemvSj2SEJn+hDHn
         F4lxM89YYJ/IMrj0kXO1xpsumwOu2i5iLhZlAYeHZAN3umVNMMdmbJDsxnpKfyUGoWNR
         Qlw72Y6fxyC6lPG1s/UyMiljXJDWzatX0oYkY9DIDnfhuRhdDlcEP1jCxxGXAPwHEIpx
         Co8ZimKY4KuO0tezSB/1a2Yg/fsecxVh63MMMb2HjHQ2IV6DBw+XRdhQR04jB9cRG/WY
         kxmWDut0wRZjsQTXG3d39Bkm/epyDvbeBZ4dd07vtNsZJ4S2N1tHWfno0/MhscAJHUPp
         wKWA==
X-Forwarded-Encrypted: i=1; AL+hErFLu6Lekjd7gu7nqhjHA5OtPlX2YstJ1ggIj8+PvDPCuxxBeS9vDPWoEOdJEorszbgBDJIl7jFAjIJTg+FvJg==@lists.infradead.org
X-Gm-Message-State: AB4q+uE0TnC+Vw3uzJPsX6E1RPD67nXnSxHXeR6oh9007OVgaZhtFNbi
	dYWajhaed0QK1pDE4hY2mC/Q06DXNqzRATbxoo5n17+TtuCuR9JXgPXR
X-Gm-Gg: AZFdTZeIPkIZ5xdM1PwoYKzpKAtxsfoCzvgfRTsmEKtRRkhjN12JKIUQnYXxqNFy/mx
	za84KId0q/GEqrNuc39XqBfmACv2ULAuLAgG+2W59bRYb+gRjhlhqWKc80C+o7kT30ez+eU/a82
	wxkkmtzt4aDfHMxTyD2QoLVpZl2GsM7ayV4DrQ7go0wpmHQCFuJunrYD0Zn5lsS6XB4vs/vMjL6
	vm3JTUmewxq+p3z6rhdCNCTpTkGxlVUKiBLzqgQqDv2p8/w2N6HanTlqt4Mf2jMsjTCH9NWsSHB
	hx81LiUlAqLwYJDvVZ3XLtwwynXFiG9UnzZnz6HxkCAJ9IQv15/5Vf8v7i/BKxP/vdgJZgLQY3r
	Y+2tkI8XJZgprK0H/T7Lk0ZMc8VlZz9dqdC6RzXCSfXqu48oKEOxkfAntGYPpilfqbtgpUkMWL7
	MGa//EyFC93WriazVh8eP19ck8s+PGZXLHqakxsrWgyEv3i+gpdLKImF83EHrrrxOH3zx1opWRt
	Zq9HeMr++Cy05WSlIhK5gT3uEzF9FgSK4Na+H57SrWeIU7vjPiX4t6xogIKoiZvTieHloaeSadh
	uMnJCgzCSiYKBdzVfNjwkqlTvdIBR5o+4QFJMUK7SxorA3WBAplCiZv1pwFtmOCKnxMWkytkcLY
	10smx2PHhGCcsw2EVFQ==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16270731f8f.8.1796662596330;
        Mon, 07 Dec 2026 08:56:36 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:35 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:58 +0300
Subject: [PATCH 10/19] clk: mediatek: Add MT6895 vlpckgen clock support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-clk-mt6895-v1-10-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_085641_331131_3B9DFCEC 
X-CRM114-Status: GOOD (  18.27  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the driver for the muxes of the MT6895 VLP clock generator, which
feed the SCP, SSPM, SPMI and PMIC wrapper blocks among others.

The vendor kernel for MT6895 references the GPT bus clock mux in
VLP_CLK_CFG_0 and the APEINT 66M mux in VLP_CLK_CFG_3, but does not
describe them. Take their layout and parents from the vendor driver
for MT6983, whose other VLP muxes mostly match those of MT6895. On the
stock firmware the frequency meter agrees with the selected inputs:
26 MHz for the GPT bus clock on input 0, and 65.2 MHz for APEINT 66M
on input 2, osc_d4 of the 260 MHz ULPOSC.

vlp_scp_spi_sel is described with a 2-bit field like vlp_scp_iic_sel:
both have the same four parents, which the 1-bit field in the vendor
driver could not select.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c | 189 +++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c902531fae24..2cd1f94b0510 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
+				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vlpckgen.c b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
new file mode 100644
index 000000000000..17c662935117
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-mux.h"
+
+static DEFINE_SPINLOCK(mt6895_clk_vlp_lock);
+
+static const char * const vlp_scp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4",
+	"univpll_d3",
+	"mainpll_d3",
+	"univpll_d6",
+	"apll1",
+	"mainpll_d4",
+	"mainpll_d7",
+	"osc_d10"
+};
+
+static const char * const vlp_pwrap_ulposc_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d7",
+	"osc_d8",
+	"osc_d16"
+};
+
+static const char * const vlp_dxcc_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8",
+	"osc_d10"
+};
+
+static const char * const vlp_spmi_parents[] = {
+	"tck_26m_mx9_ck",
+	"clk13m",
+	"osc_d8",
+	"osc_d10",
+	"osc_d16",
+	"osc_d7",
+	"clk32k",
+	"mainpll_d7_d8",
+	"mainpll_d6_d8",
+	"mainpll_d5_d8"
+};
+
+static const char * const vlp_pwm_vlp_parents[] = {
+	"osc_d10",
+	"osc_d4",
+	"clk32k",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_axi_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d2",
+	"mainpll_d7_d4",
+	"mainpll_d7_d2"
+};
+
+static const char * const vlp_oscd10_26m_parents[] = {
+	"osc_d10",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_26m_oscd10_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10"
+};
+
+static const char * const vlp_apeint_66m_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d4"
+};
+
+static const char * const vlp_sspm_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"mainpll_d5_d2",
+	"ulposc",
+	"mainpll_d7"
+};
+
+static const char * const vlp_scp_iic_spi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d2",
+	"mainpll_d5_d4",
+	"osc_d10"
+};
+
+static const struct mtk_mux vlp_ck_muxes[] = {
+	/* VLP_CLK_CFG_0 */
+	MUX_GATE_CLR_SET_UPD(CLK_VLP_SCP_SEL, "vlp_scp_sel",
+			     vlp_scp_parents, 0x008, 0x00c, 0x010,
+			     0, 4, 7, 0x004, 0),
+	MUX_CLR_SET_UPD(CLK_VLP_PWRAP_ULPOSC_SEL, "vlp_pwrap_ulposc_sel",
+			vlp_pwrap_ulposc_parents, 0x008, 0x00c, 0x010,
+			8, 3, 0x004, 1),
+	MUX_CLR_SET_UPD(CLK_VLP_GPT_BCLK_SEL, "vlp_gpt_bclk_sel",
+			vlp_26m_oscd10_parents, 0x008, 0x00c, 0x010,
+			16, 1, 0x004, 2),
+	MUX_CLR_SET_UPD(CLK_VLP_DXCC_VLP_SEL, "vlp_dxcc_vlp_sel",
+			vlp_dxcc_vlp_parents, 0x008, 0x00c, 0x010,
+			24, 3, 0x004, 3),
+	/* VLP_CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_P_SEL, "vlp_spmi_p_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			0, 4, 0x004, 4),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_SEL, "vlp_spmi_m_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			8, 4, 0x004, 5),
+	MUX_CLR_SET_UPD(CLK_VLP_DVFSRC_SEL, "vlp_dvfsrc_sel",
+			vlp_26m_oscd10_parents, 0x014, 0x018, 0x01c,
+			16, 1, 0x004, 6),
+	MUX_CLR_SET_UPD(CLK_VLP_PWM_VLP_SEL, "vlp_pwm_vlp_sel",
+			vlp_pwm_vlp_parents, 0x014, 0x018, 0x01c,
+			24, 2, 0x004, 7),
+	/* VLP_CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_VLP_AXI_VLP_SEL, "vlp_axi_vlp_sel",
+			vlp_axi_vlp_parents, 0x020, 0x024, 0x028,
+			0, 3, 0x004, 8),
+	MUX_CLR_SET_UPD(CLK_VLP_DBGAO_26M_SEL, "vlp_dbgao_26m_sel",
+			vlp_oscd10_26m_parents, 0x020, 0x024, 0x028,
+			8, 1, 0x004, 9),
+	MUX_CLR_SET_UPD(CLK_VLP_SYSTIMER_26M_SEL, "vlp_systimer_26m_sel",
+			vlp_26m_oscd10_parents, 0x020, 0x024, 0x028,
+			16, 1, 0x004, 10),
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_SEL, "vlp_sspm_sel",
+			vlp_sspm_parents, 0x020, 0x024, 0x028,
+			24, 3, 0x004, 11),
+	/* VLP_CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_F26M_SEL, "vlp_sspm_f26m_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			0, 1, 0x004, 12),
+	MUX_CLR_SET_UPD(CLK_VLP_APEINT_66M_SEL, "vlp_apeint_66m_sel",
+			vlp_apeint_66m_parents, 0x02c, 0x030, 0x034,
+			8, 2, 0x004, 13),
+	MUX_CLR_SET_UPD(CLK_VLP_SRCK_SEL, "vlp_srck_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			16, 1, 0x004, 14),
+	MUX_CLR_SET_UPD(CLK_VLP_SRAMRC_SEL, "vlp_sramrc_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			24, 1, 0x004, 15),
+	/* VLP_CLK_CFG_4 */
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_SPI_SEL, "vlp_scp_spi_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			0, 2, 0x004, 16),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC_SEL, "vlp_scp_iic_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			8, 2, 0x004, 17),
+};
+
+static const struct mtk_clk_desc vlpck_desc = {
+	.mux_clks = vlp_ck_muxes,
+	.num_mux_clks = ARRAY_SIZE(vlp_ck_muxes),
+	.clk_lock = &mt6895_clk_vlp_lock,
+};
+
+static const struct of_device_id of_match_clk_mt6895_vlpck[] = {
+	{ .compatible = "mediatek,mt6895-vlpckgen", .data = &vlpck_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vlpck);
+
+static struct platform_driver clk_mt6895_vlpck_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vlpck",
+		.of_match_table = of_match_clk_mt6895_vlpck,
+	},
+};
+module_platform_driver(clk_mt6895_vlpck_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 VLP clock generators driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1


