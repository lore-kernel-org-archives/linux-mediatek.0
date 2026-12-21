Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AFB5606A681
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUxwzMGb;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S2de4ofn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=; b=bUxwzMGbGgt23E
	0xFFty5dnw2i1KbfzowXNPBGYEI5hU0md1dNzCQ5IqPkegZ/S7k6vUAQnX1V1ja2H94Cx6023e23L
	mH2kDg1HnuD+RkqZNGeIGkFaUh8kGk16U6r3Q48i9IzKfEpt0y1HVa2Mjlx7L+hTizxsPPJ6siMsU
	ZQB9gt3dPqzH0AukPLPDnChIuG4DetmhQU6GGby1IJMdYwP1+5zj/scwgjfo4v3PPKH02lvnKyyym
	QYaBf/cY0MOhHipLSjO0HX2oIIZ43wFJ4JZfw6liP4cYmt338eVb0jPh0E8SwXVhpQ5Yo/xBlL9oF
	kOXMWcvbborooNYhvafg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhf-00000008Bam-2yK9;
	Mon, 21 Dec 2026 13:45:27 +0000
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhR-00000008BBH-2PeE
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:14 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-3869f03af6aso159759eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860713; x=1798465513; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=S2de4ofnZ8DbtP6r++WdcBxwtSqt6xVv9k1jHIrE1aXQtPQyvzzm9n3fd2HQ+wg9bE
         yOTXmEBhekppUiRdGiyYOd1S/MWL1Z9e5KBs6+bNjCTjUEWMcLDbIk4XFwuLJCTk6Ry9
         8U5teg47BtHklV0/ntQ44loDhpSnQ9pcI6v+cdSUl3xxgKl1iM9+bTgg3eTjhiS+/oEQ
         WJSnT0neRmSp4/r7KyueYjN+Dw5lbh8wxndyWHQeNHe6t++XjRip0dLz1LmUXKQkRTXw
         MXFPKpjbZ/mgTpE6/e69uIE7lKk76+OnslBwoe1USEa+9KXsBag8vc44Y381j8g+jHx1
         j1ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860713; x=1798465513;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvKARCAFAPSg/k3MBHpWTEwPwO8872JAzgSEfJcewaU=;
        b=kS1Xf6z3lLj5b1BFUNJxJ8vCYOb6YFfc5W4OPeQRBKlDsQ0xjHiXVbkzy4wbozLGr5
         4ilkYQYUJBa4Ox7cM/vkQMpX5nTYp8WYsWv/SjG/jdfehrljpeONk4DKzwvITejrf82Z
         aRjuPE+rEO3KKIkVDrbFkXR5fbEK0adIgCKoUpMgVs0ykxHkX7oiSZ48qMrT31dyoOfc
         rGLbP/XpDsbyGMK2LNEDUQILHYKUVeUocDWtP6bsqaSwI7TYIOi0BpiLPKfdOfYJgiot
         M3mgpHkxF/JhdQxv6GYVcNwJ0XSArXRtj4nLJFAQFaqMNYh7KBR0SMN82BKABU1o2RyC
         iSmw==
X-Forwarded-Encrypted: i=1; AL+hErGq8gFm6e3OsUfCo7HCeyjd6hgnbXN/h+w5Mwsk1N/q9qSA7Li41IXQWTo7a6u9ZhVm/Vgkr7ECoU69wIkBPw==@lists.infradead.org
X-Gm-Message-State: AB4q+uGJa5LI447FuX+3viN7ZdHTZS5K/Qm7VJ3lr+9qrqEGDfaPfv5c
	fI4zTeIwD2y0/G+UkEporvQ8hOzlpZvPZzV6fqi+I45N9BeyEAWeeMS1
X-Gm-Gg: AZFdTZcZHwVPy4/5Sxf5l3ZwF9GmbmogKIoetSPhdg5YveyxPE7sTgk+ShVuV0XoGSW
	iBPafaGMLJKyCD7lY3Nkk8rL85F9fqtgWJd1/YM3hVx85dwbq0gMogOKMP28Pd2K8oTmAJkB43q
	X6KaHtUbSpwaxrxJ9d+5fTtZoO0Vry7EDjC6+2WFEcbC4ylunpRquzirGbHo25bo8EMhRRiMIH9
	M83/W5Vq+osxu1CCbhPBiCANHm9t44QkrDvl0DbDCsqbwRP/lhvJw9uujXxN2SQmUI8JTg+7fT7
	tAbKtoACjDt98ecD4DjGZdCzm7mS28/c0hNmxhb4zqRsN3J4Nvxi9edXb5YeIUiuAcw16tJ4rRg
	wTzWKv01A65tOhaLLJC92LtJv4AK252mEyBWzvIi2d37r5WVYynLoWPcfrw14B+ICRtJYLry3H7
	uq6te6h3l2+RWVm0L9Zm13L7bdRLxAqmsbP6BgMuV0a4xxxgK8N9zBzJaaL+nkKK53rTxtZGyD2
	0hrh6si9DI+EH1rK90J2AFlK2m7T/+EgrLZSjNZBQ6rBMYl6Kf0gWtgEz3fQnTaZ+CCs5KhnAYr
	oVJfioQ3PRZyX8bpLlP8z4+aHtSIugLAH4zpc1vF43/gYLcp1bMTVp2ydxqHkgM=
X-Received: by 2002:a05:7300:56a8:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38ad4a6ed1dmr31151eec.6.1797860712845;
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:12 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ryan Brue <ryanbrue.dev@gmail.com>,
	Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Jianhui Zhao <zhaojh329@gmail.com>,
	Ryder Lee <ryder.lee@kernel.org>,
	Sam Shih <sam.shih@mediatek.com>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH v2 13/18] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:57 +0900
Message-ID: <20261221134402.3672780-14-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054513_643953_F3E286FD 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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

Migrating the MT2701 topckgen, infracfg, pericfg and apmixedsys clock
drivers to the common probe/remove helpers stopped using CLK_*_NR for
onecell data allocation, causing out-of-bounds registrations due to
missing dummy slots for ID 0.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: ecc3a07f599f ("clk: mediatek: mt2701: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt2701.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt2701.c b/drivers/clk/mediatek/clk-mt2701.c
index 73df452e1cfb..0db3af1a478d 100644
--- a/drivers/clk/mediatek/clk-mt2701.c
+++ b/drivers/clk/mediatek/clk-mt2701.c
@@ -638,6 +638,7 @@ static const struct mtk_gate_regs top_aud_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &top_aud_cg_regs, _shift, &mtk_clk_gate_ops_no_setclr)
 
 static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
 	GATE_TOP_AUD(CLK_TOP_AUD_48K_TIMING, "a1sys_hp_ck", "aud_mux1_div",
 		21),
 	GATE_TOP_AUD(CLK_TOP_AUD_44K_TIMING, "a2sys_hp_ck", "aud_mux2_div",
@@ -680,6 +681,7 @@ static const struct mtk_gate_regs infra_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &infra_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG(CLK_INFRA_DBG, "dbgclk", "axi_sel", 0),
 	GATE_ICG(CLK_INFRA_SMI, "smi_ck", "mm_sel", 1),
 	GATE_ICG(CLK_INFRA_QAXI_CM4, "cm4_ck", "axi_sel", 2),
@@ -742,6 +744,7 @@ static const struct mtk_gate_regs peri1_cg_regs = {
 	GATE_MTK(_id, _name, _parent, &peri1_cg_regs, _shift, &mtk_clk_gate_ops_setclr)
 
 static const struct mtk_gate peri_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "peri_dummy"),
 	GATE_PERI0(CLK_PERI_USB0_MCU, "usb0_mcu_ck", "axi_sel", 31),
 	GATE_PERI0(CLK_PERI_ETH, "eth_ck", "clk26m", 30),
 	GATE_PERI0(CLK_PERI_SPI0, "spi0_ck", "spi0_sel", 29),
@@ -874,7 +877,13 @@ static const struct mtk_fixed_factor apmixed_fixed_divs[] = {
 	FACTOR(CLK_APMIXED_HDMI_REF, "hdmi_ref", "tvdpll", 1, 1),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = apmixed_plls,
 	.num_plls = ARRAY_SIZE(apmixed_plls),
 	.factor_clks = apmixed_fixed_divs,
-- 
2.56.1


