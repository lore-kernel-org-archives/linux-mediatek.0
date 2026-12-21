Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD74606A336
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fg8lQyFC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vBfeW65z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=; b=fg8lQyFCaCyb1g
	hJKRj8V+YBWvXDK2qMOV1FUtd0i1fQrmiq+IBXI0dceYo5fxuWk1h4Oi3Oq00Hvtm3GxByIMQIYB3
	NNoV+i66n1U7KInkSDCDRD1iC2Tj7yR0RB2sDVoP+wTL/nDN8lLassG0486UjSZapXIbQDV7t0skM
	Sg7xgZB1hpf0Nlp3q7uXitPyHLC8MqGZttk2DLrjLatnGHHKkFf/RD7pPDTqOOh3ZNP3rAHq6plZd
	6b8Og4JEj1ElPsJV54ODSj3N5tE9VomTeEWUwV1m50JwmPMrLj7AMPqDm1ildDPk5S4yxtIlIlCbV
	6Pq/RN1JqyxPa7qmYWBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdi1-00000008BxQ-0CKR;
	Mon, 21 Dec 2026 13:45:49 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhZ-00000008BRR-3LOb
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:28 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-3282db206d3so10559976eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860721; x=1798465521; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=vBfeW65zP6bty7eV8JE1fQytEeqVeVgm/CKfqjRD0clRlPN4T9opsPZltUi7u0Texv
         WIYlrho3slSyCW4Z0HXgCaMkbuXIWaWtImLc6ATKuP8gUwjlB9sifr/6Q1ASQ0141OOf
         /u+pAm7OOaLC17NlBQue5xMc6AiFHP2FGNezmmm2TtMiYFJ6lXX6tqkyXppNLnw1umlc
         ZTxgq4m9rxavCcH3x5Kf9rlIw655VdFFTp+glQLw9X4sQljoPkqpI3nUgJo6oRuCG+49
         /puze7yJPZ/RptjYPofBQF5YCF+gj7qRdHPQcW0pgXLnxqU89RSLRasGVOUeQbdayd2j
         vmtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860721; x=1798465521;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=scRG+5BNuJ788IgBqBQjACwzZZdxTlkHwOoj16mYMXM=;
        b=0+dSzWVYcyym8kAnoCaliBRoyCI/pLLeqO0NN5lBQtRFqI7RTJl5BDLVkAwrCs8Z2m
         sccr4TDlAJa4IVAAF4uwsptl46diAA9RWMXuiK0zz4YtSXkZZ/9osRjc45ohOFPeJT5L
         4U72axSimRhuyxOke+5XylUb+BwXxVwiKpkAWri5C9c9dfLKfTaNS3vbYnpAilWtW6IR
         LwTZLDlRCduOQ49p9nOA9yUhFKn0lNRVUe3ZxgXKvWewhe7fPjf3fWlWJv8IbMWXhOwT
         ORyLSnss8+c9qoRlq4xBJo00UeoY4fymRXtoKyUXxKShRYxfuw67i4/W/Xf52ONw0Y9j
         gHog==
X-Forwarded-Encrypted: i=1; AL+hErF5sEFKWSCYESLtiEPLyZAKOwd0lnA5IDwwgj8phAstxRcAU4ixBsuHTJZu99eecfWNjA5YFp/pRDRdaIO5IA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHMX+h7AvkY/ZsPk3M+mvqNuLLGNsVCMnlPTt+3xjBLzHWDplX6
	4j45SLTMoiRVhC69Q91BjHWyVHx52dCakJALvhTFZHdC/g6p5pEcrd7l
X-Gm-Gg: AZFdTZfhBD1YvykqOfkBUyYZnM3isTO93i+4do8USFR6SP71w7iCRdwaSTQ7a/E1Jn9
	5UxBNzHJPXYNSZU07A9M+PUv6F7ARwJIPtksI46WjkqsGDXAETKe87h0g4OjckghQ4zdbS4GqvJ
	CODBzFSeVQYZHb9WgX3LGKwfnr025Y+N6owThdwBHNXpgB3UysjN6YkCIiL/fcVLOtyGprBAN9U
	DJJu7KaUC03P6IluR+RBICDI3UwPKlbDytWrps6bTAKBk4zqreEtXF6sqrZVfsLNv5uDWYbUSU0
	JB93Gmx2Y7CNGJhPx13P8OGEI9TVaCJm63HVL2kwbfYOQ75hdt1D/vlFaIAKLqfN7K/btYD237E
	IIxgu1WLr/d/esPGadfT4iYEakTlf4uE1VC8x/rGUAgaEbjsKB+tpHhIhFgZ+Natt5P56y4eR3a
	kohkLq6YlKZXOYGTqU1qNBXD6rnkL8xALAkZuoa3ba300W9oDP+L+rXs4aQhS3Z4EE5QINuBtOt
	vP/KDCp3CGEAY/wulNaHPKsjqE9qEfDzPjAoB1951bW0UfzFwsPFNgyqDv09SfyzKxbbnzlRN+1
	utcsu68qx8xlZPIWhAFETsN9xR0qd50zl3VBhBm/qPU6LkaveRx2QmXkEZV4Ebw=
X-Received: by 2002:a05:7300:72cf:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38ab4f325b4mr5380990eec.2.1797860720909;
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:20 -0800 (PST)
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
Subject: [PATCH v2 15/18] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Mon, 21 Dec 2026 22:43:59 +0900
Message-ID: <20261221134402.3672780-16-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054521_855871_5A0404A9 
X-CRM114-Status: UNSURE (   9.39  )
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

Migrating the MT6797 topckgen, infracfg and apmixedsys clock drivers to
the common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: 2114f670b8f7 ("clk: mediatek: mt6797: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6797.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6797.c b/drivers/clk/mediatek/clk-mt6797.c
index 1934420375e8..feffb90e1026 100644
--- a/drivers/clk/mediatek/clk-mt6797.c
+++ b/drivers/clk/mediatek/clk-mt6797.c
@@ -21,6 +21,11 @@
 
 static DEFINE_SPINLOCK(mt6797_clk_lock);
 
+static const struct mtk_gate top_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MUX_MEM, "topck_mux_mem_dummy"),
+};
+
 static const struct mtk_fixed_factor top_fixed_divs[] = {
 	FACTOR(CLK_TOP_SYSPLL_CK, "syspll_ck", "mainpll", 1, 1),
 	FACTOR(CLK_TOP_SYSPLL_D2, "syspll_d2", "mainpll", 1, 2),
@@ -380,6 +385,8 @@ static const struct mtk_composite top_muxes[] = {
 };
 
 static const struct mtk_clk_desc topckgen_desc = {
+	.clks = top_clks,
+	.num_clks = ARRAY_SIZE(top_clks),
 	.factor_clks = top_fixed_divs,
 	.num_factor_clks = ARRAY_SIZE(top_fixed_divs),
 	.composite_clks = top_muxes,
@@ -427,6 +434,7 @@ static const struct mtk_gate_regs infra2_cg_regs = {
  * We mark them as critical as otherwise the system will hang after boot.
  */
 static const struct mtk_gate infra_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "infra_dummy"),
 	GATE_ICG0(CLK_INFRA_PMIC_TMR, "infra_pmic_tmr", "ulposc", 0),
 	GATE_ICG0(CLK_INFRA_PMIC_AP, "infra_pmic_ap", "pmicspi_sel", 1),
 	GATE_ICG0(CLK_INFRA_PMIC_MD, "infra_pmic_md", "pmicspi_sel", 2),
@@ -584,7 +592,13 @@ static const struct mtk_pll_data plls[] = {
 	    0x2B4, 4, 0x2BC, 0x2B8, 0),
 };
 
+static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+};
+
 static const struct mtk_clk_desc apmixedsys_desc = {
+	.clks = apmixed_clks,
+	.num_clks = ARRAY_SIZE(apmixed_clks),
 	.plls = plls,
 	.num_plls = ARRAY_SIZE(plls),
 };
-- 
2.56.1


