Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C22606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TfVbnp3j;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTo2WaEb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=; b=TfVbnp3jQI35v4
	BsCxmMS31ItIg82phVU1psa2JbUPp+l5Yk8k8zYVfJ96vGHcbGXu6SFZYH6b+UlT6rmGgnrNMUf4I
	oKx/s9d7UTPf5aeDm9gURwzVpKZc3JPCfrChupEHv40hx5Ibh0O1tiMRWUQfArFNiosLgBqszqaJr
	9eC08woXWFuLh1URWSSuWtbpx6aLZSZUoVWJUA7YM3VlcgMrvejTB1FfQ2Vu623R9X7m+TZxFQbRm
	l0gEmOPdSuAhUgkdAL8eg9cbKoRGu7Ndu+RaiF8bklzjM76z+U9vhKsau1W4lTHzp9dud4Nn+mitM
	d2e2byUW5lXoJIJfdoXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1j-00000001QWr-1f6o;
	Sun, 29 Nov 2026 01:48:27 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1P-00000001Q5K-3Mwh
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:09 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-33fb4680717so7708191eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916887; x=1796521687; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=nTo2WaEbV2J4g2gKlB36GAin4kLyzW+8Prk13iILtAqlI1uuEL9GYmAefU3/bVcusc
         Rr3RidNbL1eZAnbOydQBw6V356IGVF4dxZnexogkc8bQdBlasm8Jg25wMtSuvmf67RcF
         ZqHqANIeoOf24B5oXjk1bSF0a1kGiFBrrZKj32uG9WsmCe6xyK//+unNy8m653OTND/T
         oPujeUmDgNdH3/jauC+5lvHbnpkhziLf2/aGz9hoWicCRFHA9rQ70jOMBdyLyasKTHwJ
         92hmPU5ui038ulUEvmfd7Nhaqm7Wem5XTWELXhS0+PH1ATbcJJy8OFjXWzKcUVGrCoYN
         bADQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916887; x=1796521687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=id0jKRaQZRKazj9Pb3ToDbRL4Bhcg8M7byinSDFTEcQ=;
        b=olfO56UjD3VxS9eWSQuTfWy4ouUjOExjXlDwQEcFN6SZyQYw1ipHOyy8kEhKjJKIbp
         SQId85Ka9EgJzS19H92rrv06egk/3iIcP8ow5MHSNxbRzX38nMnxM5QxnHgdwVwtlFWp
         ynbIFByQ6LIyI1Itnt7d6eWpDeVbCDlnyeVimRgDgw4ZUqCCxJcJh8JJZR2abDRmtq48
         IGuOr68YlZiIFNhFhnXEzm/gnj0xl1fEnw8XgQ07i15tLVEsfUUPHr/7r2d0T9+pAD8W
         bLiYNvxvtNKe6u6DyyKKANP12Yoc3P5qAx/cGoaDsEeQbbaoTnMJKNzPOIJo6dOhlmTc
         lRJA==
X-Forwarded-Encrypted: i=1; AL+hErH8iU8uvj9VJhTAn3jslfIe35e/rXnlJ4TuQOwxb6irh+guVINE9uXl0A3aGclpN7gxAM3e9yI2VNvZtwNNIQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z/gMMMrdGf3899pe8DgUSgZxetxTdWQuhxn+odlO9RddCvr0Fq9
	JqX4xomuBtZRryWN75Fd24ep+QhM+2777tcbSusmLJ11c/1Ot2TRkA7+
X-Gm-Gg: AZFdTZdXQNFMOuQjIrDbIiGWKcm4yKBt1nD5JDycuyXZeRkgtbVDVnrrKaIGltilqeH
	Eu+Z+w/Jz43q948q5UdpGWhQj5+RkbWaeBozbXs7uq1Mn9ojYO29u27rTqlclDqKUE/jX4Z3ViL
	YX3XlBQBg6CZiyAXxF6etseTKMnVHSiqYCed7Sej03uXID+kK5VaBoJy5nhAS9rBxoI517mgzwz
	dMiDmaGgU9Tc34Ki+vRILVv544WQuxIQY+kxW7GSdTZWy8aWucGtZ0XnvS2G552NGUg8SAWplwN
	9hRatoIj+03TPVcIa2S4Z8AARdILTw9u2U2pdaSWwjs8yIHMVTtG+aODGMFVQy96MD2d3MW6//c
	Ea1mIw5hrEyzgaF4mHAFaR0nyuddkONRRzRsjICxessvW4uMXkD7FvwSTR8qe1OGISDXvLNtCd+
	X7EkKnz++VGAYVSyESjk6AsDXZVhq3gzTbSspxy7Xsxh09YqWL2/tB23EB5cVLUr5EVG7a5iZ8H
	knOkWEE9qs/D7CzjoqoAvHbtKT+NEcvwTFexmOI85Ed/Vchz9P/axuS6LzRAgQNADG/PFmqTk1z
	x+ESPKGW0mV19eXs1EDphFCuaSp05IB4mmH3ZrTiWA==
X-Received: by 2002:a05:7301:240a:b0:386:cd71:b714 with SMTP id 5a478bee46e88-386cd71ce89mr13741108eec.35.1795916886856;
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:06 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Akari Tsuyukusa <akkun11.open@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Miles Chen <miles.chen@mediatek.com>,
	linux-clk@vger.kernel.org (open list:MEDIATEK CLOCK DRIVERS),
	linux-mediatek@lists.infradead.org (moderated list:MEDIATEK CLOCK DRIVERS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS)
Subject: [PATCH linux-next 10/33] clk: mediatek: Fix MT2701 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:22 +0900
Message-ID: <20261129014745.3375923-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174807_848668_849F3A9A 
X-CRM114-Status: UNSURE (   8.29  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
2.56.0


