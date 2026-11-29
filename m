Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58B07606A331
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NB1HyPon;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L0KSkbwS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=; b=NB1HyPonyCbwbF
	htEj/Kmy3FeYTYGiAkRmzfXixBeV4raXegQPjx5k1FuPMe2V+GmYg2QU53+5UdNpJiCazZMarGRXe
	cHJiE0CcD5bP65ptsNgp7n6Ht7MZ1m1yM7Bf5a/h/nIA8EDoYi1aHDD14OEey2cTPtjf8q61sGSPp
	UW3TcWJ53oipgpFPlQeRR/voO3GH9JStHj1LAzCCgQy+2MIumjgn2uSDeSPag0uAc6JefswLWlI0O
	8AqjRRsxN98HhRpxmLcR30jtwxkaI1JsAnsU4I6uHJu6N/xRGBjfwbTWLqQZx4pDSSLN3zwZPEGLK
	B72pO4Uw4mMM8G/RXVUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1Z-00000001QIv-30eu;
	Sun, 29 Nov 2026 01:48:17 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1K-00000001Py4-09fn
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:03 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386ab9ab619so13393083eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916881; x=1796521681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=L0KSkbwSF/F/ciPXJqcGt3IsbddifkYdcgaeH4CA/J+IX92vrQwI1/fInB9wPToWyl
         XDl2/sg/YrR8F85rVB9kkt+isfNvh4uBTdzqvtz710xaPbkkKfvQUvmcwhsHejRcRaLO
         EyaYq6aeyU5cGzbj4opTlCcW3Ywm4vg8DZF7xewUNp40Ni5dNZ6c1R4OTiyWCAVGf96j
         m1oyMXy/zKQnqsp734MccIGNpIlwXUGEaaeMjNRp+ECTQT0ZLj9EtSs4Pl0WcDsMCfJ2
         ifn387Cbe3zgjLEDrZYt3vHN2h4W8+tRI2HyaO05W8dUSZr9SHV3MysAZxDRvtFKI9Ra
         +nJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916881; x=1796521681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nyzk0IRDoTb5j4l62eTGL7mARQNA5JkN0oNN2yG9B04=;
        b=BvaUIWVneHhtaLGFJt7Uj7LQuJouEP/FX450geI3eTjj0eYlFJRDgSrs6C9GbojMsk
         RpiLMQzVO+95m5R/NsiTmWVD+fB2mLGywLOeeJqHT7VLkm9o7eDmMqspo0qQ2haAPZkt
         mvk8s2M6iHNYMf5S3psIqraBf3ml5TJH82qoOVAHWiqhZNMvQAl4BbYRLVmlMDBGjSdO
         EZD0mzf8UUW2muj0qNWtATIbv+8qCTjpKWUY/Nb5j1aDmYz6FctrC5u1fXFYiQzz3BcP
         JfAZn5FF5nueb0j9NAFcPPrpgiBoJYtSeUttTb1eArDUDmZ1nVi7RnnzixR8TeejG67b
         WZcA==
X-Forwarded-Encrypted: i=1; AL+hErExNTxpoyP2Z7nGzUCpQ/38cS1vNERDweBsJNPPwBvWJIT8VNBHsIrOvptRb1G1lpG5XxPh1Q0vgni+XHAFpw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Bt34/3Jx346Dl31ol0q2n2K4X+96mwXtvR9lcCGH2VTdH9Zqt
	cbAFqtSZaI7Z9y3YpdGEjsF2pFoTGjl1uo2iflZEGKAw+zFs6ITJqIBt
X-Gm-Gg: AZFdTZcO0XQDeq0R83FoUANy1JRLu0Cj6XAvCclYTtOZTM2JZ+ZKHY9QQYPTrpfoe57
	QQbwX5EvMo02mc50C2OceFE7ehLULXN1UThCBptdEI1k9b9thj4pkauA0U0OjrW2WzkxfYGUSYJ
	+Ex4M+C6+kEzsF/+dmqStyxVXKSky7ArwKz8bT6qaDSgK8aXpAXtxzGvv9OweUUOkd32kZ09mYe
	BqugWsqJ1zCgt56tvvwWaiipZ8QKwDKKrWxK3Lj78pDyDsIwibDJSuWdsfDdWwKu3xaLpZoj9iX
	ej6B5K6xRYbnF8mfpFvAC3EYfMpoda+4FrMTVungtJmchMX2slALSWaQsFtohPhTeIA0nAOU/qQ
	4q3AINPLJUvLXJfIz2wP1evvlvKPNqcozfBbXT4PGu6aqa7aubDYb1eIpkU5AxZ8gkLx9wIY8CI
	YVimBfYupOnn0asAQgeAA3jUPlVFZeAk9HKP6SB43NpjrFiZp1Bb+sUmdelUI/Vmw3LPCdG0J7w
	ecz7rdjE9U2hAHvTM6p8FYGZ4iPqQt2vdGjPuNoWcxiwOe6RpFOYMSN0JEPIWbHIt9477+570cu
	TsyfUlXNJBcnbqrASAARMICdW6tLuyxrKcHsH2hBLw==
X-Received: by 2002:a05:693c:6010:b0:385:849b:7899 with SMTP id 5a478bee46e88-385849b7adamr33590617eec.4.1795916881308;
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:01 -0800 (PST)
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
Subject: [PATCH linux-next 08/33] clk: mediatek: mt8516: Keep clock descriptors alive
Date: Sun, 29 Nov 2026 10:47:20 +0900
Message-ID: <20261129014745.3375923-9-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174802_086255_675A19B4 
X-CRM114-Status: UNSURE (   9.87  )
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

The MT8516 clock provider uses the common probe/remove helpers.
Its remove path walks the clock descriptor arrays to unregister the
clocks, so these arrays must remain available after init memory has
been freed.

Fixes: b8390192f275 ("clk: mediatek: mt8516: Convert to platform driver and simple probe")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8516.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt8516.c b/drivers/clk/mediatek/clk-mt8516.c
index b64674559878..7933a0ad5140 100644
--- a/drivers/clk/mediatek/clk-mt8516.c
+++ b/drivers/clk/mediatek/clk-mt8516.c
@@ -20,13 +20,13 @@
 
 static DEFINE_SPINLOCK(mt8516_clk_lock);
 
-static const struct mtk_fixed_clk fixed_clks[] __initconst = {
+static const struct mtk_fixed_clk fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK_NULL, "clk_null", NULL, 0),
 	FIXED_CLK(CLK_TOP_I2S_INFRA_BCK, "i2s_infra_bck", "clk_null", 26000000),
 	FIXED_CLK(CLK_TOP_MEMPLL, "mempll", "clk26m", 800000000),
 };
 
-static const struct mtk_fixed_factor top_divs[] __initconst = {
+static const struct mtk_fixed_factor top_divs[] = {
 	FACTOR(CLK_TOP_DMPLL, "dmpll_ck", "mempll", 1, 1),
 	FACTOR(CLK_TOP_MAINPLL_D2, "mainpll_d2", "mainpll", 1, 2),
 	FACTOR(CLK_TOP_MAINPLL_D4, "mainpll_d4", "mainpll", 1, 4),
@@ -360,7 +360,7 @@ static const char * const nfiecc_parents[] __initconst = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
@@ -453,7 +453,7 @@ static const char * const ifr_i2c0_parents[] __initconst = {
 	"rg_i2c"
 };
 
-static const struct mtk_composite ifr_muxes[] __initconst = {
+static const struct mtk_composite ifr_muxes[] = {
 	MUX(CLK_IFR_MUX1_SEL, "ifr_mux1_sel", ifr_mux1_parents, 0x000,
 		2, 2),
 	MUX(CLK_IFR_ETH_25M_SEL, "ifr_eth_25m_sel", ifr_eth_25m_parents, 0x080,
-- 
2.56.0


