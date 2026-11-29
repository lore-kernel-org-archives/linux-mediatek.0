Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BABC606A33A
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0qrWbf19;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyYzPKPk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=; b=0qrWbf198zTAVN
	jl0Gugxev3kWBjsUjrb9J8EM0u/V2/3PMeoRvl1EB5hKPqwdI8olyNwZItyjDPs4TUcXf4P2Wn6PS
	BbUDrZnc8XBv1SEWdXF6PF9MwFN8UmqhGxRbKXoqVbyxIRS0AX1dIEDbhCSrcwvhuq519gprIPkFR
	KOMoRXzzO+E/JlRbBMxOetkda3E5Wnb8r6lTsM3gISntsqcF2MKHvZ3xHMS4Sl6oED6k8HpovtFiq
	Oma9g/7gVXywf2F5htPiZX5307FUODYy9erlyH4pgANaGjqkKGYBjmfAiuf2MbDEOjhGlBD158fma
	DLRuv6hbUSsvOipMsk4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU26-00000001Qzg-4Bnm;
	Sun, 29 Nov 2026 01:48:51 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1V-00000001QCY-1B1J
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:48:16 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-33fb4680717so7708296eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916893; x=1796521693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=nyYzPKPkGwQYi7/AAvTrqcSQ9iKpQKTWsAphdmP1kOpRYE7PK45U6iixUmkoaD8iax
         QJLv79VIcwAfH1uPbKO5ri6zPoSdFnBsLuaRCnjwFYKEVrNhd2p9zZgupQYZfIKQ70f4
         9t74aOW1NJKvruhIi3qEIVvaqCJPidDmoMfK2HOjmizsDwPbGReWUSD83zmDyCWygNzR
         HeP7PV6tiiDyf0iuG4Biv2O2Qxe62GI6qo1347DOtcCQYz+GfJ7nYuVmFwCWsRpacfqW
         cjhWyg40H1M4NQXFWaTyu5oWFVFRsgbVnjE/gy/uJ+Lh8Tk6SimJIUnPXUD226LTRenF
         sDUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916893; x=1796521693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQtG0QmyOJE3+rkqayKRFor9yR4Io/p7ewJ8MUMi2Z4=;
        b=dYLsMImFXpIFdImq8JYlxUt9B43fClQ0eZI2mkxfFy+qsaHVkISq9Vr/0vHZnF89vV
         Thp3DA7n+WadQW5TOeoShTYxP8FuFfRt0jfJEaKnRA4MVs4MV+sylDp9mucUTpeht7Ze
         vrjaaZAhXyIK2ueHu9ezvrybMsc7QEniuE9LQKg/lP3D8xIXtg35uvikeCJ8GaRld4lT
         gDTJIHbdEmhkY8FtiiEJELgL+ytsvQxU5VIqcdhX4FY/aSYKgb4Sbr3JnJ+hWj8wa3HM
         CSfiMB0LnU69QWzRbVRPGJ3uFowqlIs7IjrQEZngXJ9Pr0A2/DupAwmzWc1/D+3DbVFO
         Bq0w==
X-Forwarded-Encrypted: i=1; AL+hErEpKHo17ip2k4wNcLEpLKhxrpwaP7n3hZdon3M/GtcN3zLIja6oMjUK4cuv9cdSGoaujtYhB5bvK3cYXXkc3w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/D5GGFof7eqe6kv6CpdlrZrLh6qYaF5riyYWNuOinDvTkB3a2C
	5Jas8Kj6OZJR/7JKTQ1z7tODww8lDmfmAh2N9P68mbskht9dXp9DnPOL
X-Gm-Gg: AZFdTZcLmSIi1E2wrWqMK4RTWYnvwnh8MFdFL0CgCimkNOGMPqNW+cLrRHiA1kCZM10
	mJX4+8rS32ThreFhlvJV6gzpFLSs1S+NxaRs2UCVCQ/SqnVUNePT9ti/fDjnyekL8Sj51tymnpL
	B+z6ofk81ykEUwrcl961xyj13G7Y2yg8CQbhaAkEiL6ZAEDkB4FKT+Eln7lzQapmQ4NqKNZ9/qf
	Q0qWfhEKvlRTHhKTGzDw/zDgxYXSABqxJy1vWm71gwbzHCTxCs0IZ8ORblqnYiJ56okS8dBH0W1
	deu1VG7VxjU98b2ewmOeX6MJL/GngRcMqyILi+pQJ5duP2FuUkHN804oQyNSsXp5g8eyPdy9mt2
	kVllhMHwgd8A8zHshtQJMYcP83dz3WO8nE8EFv47P3r8ZdPJW29It+PVtximcMuHLs7M4miBPR8
	t5hsE+KLBLLwDNNZBFoRNUeG9R+XMrqKDD3/vI9AJUOvQ19u3vF+qwHY9Oofg9PV31+lUeOps1k
	OGiD2kHlppuDAmpwXbT0+ff9b2nEhjipflQNMf0UJXmbpT90eL/0td/t2OtUI7KKjSaAAeboxF9
	BVGf299LNsuLR4bb+Zr5U1Nyn7xJvpCvWziu74Kz+Q==
X-Received: by 2002:a05:693c:42c2:b0:386:bc8f:b603 with SMTP id 5a478bee46e88-386bc8fbce1mr17126222eec.38.1795916892547;
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:48:12 -0800 (PST)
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
Subject: [PATCH linux-next 12/33] clk: mediatek: Fix MT6797 onecell IDs after common probe migration
Date: Sun, 29 Nov 2026 10:47:24 +0900
Message-ID: <20261129014745.3375923-13-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174813_312298_11DBDCBC 
X-CRM114-Status: UNSURE (   8.62  )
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
2.56.0


