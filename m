Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06FBC606A326
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhHN9MZo;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pma79nrO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=; b=XhHN9MZovpmmzv
	+GkM6Vl2Hby7pVROP8GHd3dFC1s05NWO9L1n/b/PGG458KDJn6Mops/cbFYPVUp4/fJHEu5sBlZix
	YwWNQrkj0lrQXEJafXRMh3EbLMHJO4rAwjCQSP9m8w3J2hiQdzYDgfCPRyhJf0JUojl3xjzAdESeY
	yoZ2cAzhzO89H/qCbQjryRaW32X9W43AJtn1YqGvPSzppakYcAsu4nWcql4tt3A7h14bg+90SR56Y
	aGyHoOX7zOdI/UadCdT4Dq9q8KPbE7biiSnKeO0PGo9szpDHV0V46qSjtKte7CQ/KAO/g9DsdSnNX
	evbSpmKI3rKjXa/X0zBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1v-00000001Qka-2wrj;
	Sun, 29 Nov 2026 01:48:39 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1S-00000001Q9Z-2N5b
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:14 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-380c28f9e35so10179742eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916890; x=1796521690; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=pma79nrOHw3yEf8Cejl+xtJvVw3yE4kw9R0VZCz0GZ8ma1FjhKSJRdfvprIO+mqIg/
         PFXgOdyoFzypbCky8I6LovfTRfgFZLwtdvf5tb2UeBa1rjMMw2Xd96l3ZgCQX4WVP9+7
         7wLkHepGTpBk3CgPJicWxCxAsq8Z1Iwsk8V2ogRc8xrFX67gth4Wh4KVDpG2713SrjRh
         +EHwpMBItXrfZmTtsF/5oXNT2N/MgMnvHkHMompu/thYOWxU8Xw5y8Wy/MfBu6KKwvsl
         RwvzBvf605MqPlXiU1Xv6Odin9zaoSt58EklFBp5EajvoF1TcA/dbB5GKxA178mNPZ1y
         IKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916890; x=1796521690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MEo77P1wmEaBOZtR43gphlNNoqawW3uLumQKg64gN0Q=;
        b=wndEysfQ9wb1xamSc9mLxH/ZaEBEErfpgEM1AcyeVmboJILoxBjlelb+9+104fUxhx
         PvHc9KnPM71Otlrtg1Eeqc1U0nqiUHVxt62fiaU/5VLSHXmi3E0/3OsyZFm7XhJTFrlB
         GMV7XLerlwajJr7h5CltPo035i4MLuvmTlMppGHKtaywZ75nmY7fyabmAfgb/Bia12Bg
         XpfBS3+cKWVtp3t7he/vJJLOPdqZ8bA4i8DEs908oLNtdi3kM0ZTSuVtPUtJBq66t4Mx
         FUvQqye5BD5RdMRpZAS9AsyDu89cCghciMyY5W639A9LEdm+E9cXggyOhpOYvRrdz+Rc
         ZL6g==
X-Forwarded-Encrypted: i=1; AL+hErFalJ4maC8YfG2PrZqcZloiAm6yXBicSrwAT2iQm6Kvbv8/Swz7PPiLpJVPK3DtEqTUHvjWd35a1iF+mOABNw==@lists.infradead.org
X-Gm-Message-State: APuU4Z8YHSxuPwx8RARuyZJBCbE1s4vKgL+ojfWoM+3P1L0OA0VLZ6DE
	yUpfOnDzqPv1JEui1Tp2wb/1zN2q941cgfyUZEmTbHX5bpMN/aQw2USf
X-Gm-Gg: AZFdTZdPIHG0mMqAqXMBIGxTWcc9HVyWgO7XUvMeO5QOkSCzLqMNGrM7C60VrUnTNju
	sFZVDIV/g4nwAGtBiWnw2cc2ydEwK3TimeQZK069o17JNUMUJ9gDiV0DtEJBiWrrUcF+ukYTv/q
	Xl0D93OXOGbRh4T3K26MCRGpAvQSrJClGqL36E1rFFMJcjyOyC8Ofj74JT5EZTDEt62XTJa/N1a
	7PoMWjwq0XT8i/OIg3g7yHzFRIgaj35C9TErDbId4fJlXXjPpkr5Z6prGY9Rre2/geVvF13TdHd
	kOjd6yqgYg6MEryaJ+qQgVpC1wfE6QXlYShocPti89cGJORN/OiWKEK3G7RUjN/ZaNDOVr65LHg
	LJjPHBrz7dt59F4HuonzeetkTVRhDBoNcvYSXi9YBMZWMFq3+8xa/TmzpJ/+55bBCvdNcefQ87E
	JnRik42DVUMx0Hrdcq6wNZxABOX8lHUzzBnTqVso+/tyEfmiFEQuIZWSD2DkjatjHFU7j+5oYa4
	cC7xySHO7l4TGYn2bDyV+4xYlPN6+codTfYZ1j1NPgL5eB/JZxY9VBl+qcYlj5f3paUO4HdT4A5
	TpuUNar0KpsIbwRmQn7Cd2+tDKxwgNPMOWjfQpeZzw==
X-Received: by 2002:a05:7301:182e:b0:386:1901:d994 with SMTP id 5a478bee46e88-3861901db11mr26572854eec.5.1795916889751;
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:09 -0800 (PST)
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
Subject: [PATCH linux-next 11/33] clk: mediatek: Fix MT6779 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:23 +0900
Message-ID: <20261129014745.3375923-12-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174810_696351_2B1A9478 
X-CRM114-Status: UNSURE (   8.83  )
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

Migrating the MT6779 topckgen and apmixedsys clock drivers to the
common probe/remove helpers stopped using CLK_*_NR for onecell data
allocation, causing out-of-bounds registrations due to missing dummy
slots for ID 0 and several unimplemented clock IDs.

Add the missing dummy slots so all clock IDs stay within bounds.

Fixes: fea303572802 ("clk: mediatek: mt6779: Switch to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt6779.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/clk/mediatek/clk-mt6779.c b/drivers/clk/mediatek/clk-mt6779.c
index 45a9e5693658..61c23e1148b7 100644
--- a/drivers/clk/mediatek/clk-mt6779.c
+++ b/drivers/clk/mediatek/clk-mt6779.c
@@ -17,6 +17,12 @@
 
 static DEFINE_SPINLOCK(mt6779_clk_lock);
 
+static const struct mtk_gate topck_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "topck_dummy"),
+	GATE_DUMMY(CLK_TOP_MSDC30_2, "topck_msdc30_2_dummy"),
+	GATE_DUMMY(CLK_TOP_PMICSPI, "topck_pmicspi_dummy"),
+};
+
 static const struct mtk_fixed_clk top_fixed_clks[] = {
 	FIXED_CLK(CLK_TOP_CLK26M, "f_f26m_ck", "clk26m", 26000000),
 };
@@ -1114,6 +1120,8 @@ static const struct mtk_gate_regs apmixed_cg_regs = {
  * apmixed_appll26m is the toppest clock gate of all PLLs.
  */
 static const struct mtk_gate apmixed_clks[] = {
+	GATE_DUMMY(CLK_DUMMY, "apmixed_dummy"),
+	GATE_DUMMY(CLK_APMIXED_ARMPLL_BB, "apmixed_armpll_bb_dummy"),
 	GATE_APMIXED(CLK_APMIXED_SSUSB26M, "apmixed_ssusb26m",
 		     "f_f26m_ck", 4),
 	GATE_APMIXED_FLAGS(CLK_APMIXED_APPLL26M, "apmixed_appll26m",
@@ -1218,6 +1226,8 @@ static const struct mtk_clk_desc apmixed_desc = {
 };
 
 static const struct mtk_clk_desc topck_desc = {
+	.clks = topck_clks,
+	.num_clks = ARRAY_SIZE(topck_clks),
 	.fixed_clks = top_fixed_clks,
 	.num_fixed_clks = ARRAY_SIZE(top_fixed_clks),
 	.factor_clks = top_divs,
-- 
2.56.0


