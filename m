Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE2E5606A33D
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Txjsfafn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecVHHSJC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=; b=TxjsfafndEYFzs
	XcZlGFq7kcW6a++K89AmQIyIV4icJjrwWuFHiDKLP9Uq4gpwiYklzNSfaTMrFZadnhyG1PU1y05IM
	l1U2SagPRzFO789EKAKsLrOiwCJkBAc09vS12A8GHqHx+iCA3xZwzmyE7UROAJc3onUHTKHKIKu2I
	fTkXZjmaTjWMnW4tWYtVZ7hsngeN3qPA69lRVpktRWOhfw/rHPq2Xb4h60tnGH4BWf0c1e/KD7Edu
	253a8qbmBFQjYz+EmCeCDbzfZF4M3ee9BP/B1QVaLr+1CdMYeyxDjlqtyap0trKC0VF1+ja+HXvTC
	EPuxQz+UNdZRIoVTD93A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhP-00000008B50-0sDN;
	Mon, 21 Dec 2026 13:45:11 +0000
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhD-00000008AsC-0eYU
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:05 +0000
Received: by mail-dy1-x132a.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso10323243eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:44:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860698; x=1798465498; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=ecVHHSJCMp5JfI2Gl45VQDuP4JXdQVaG12WCNWqQfpxwCnp3FjMkbT0I4SMBKnreOC
         /TaNJ2Xk4cH3ZxkYQML7nLCKggUNlEBXdBiTm+tQqDpNmAPTCvHhRs+3nSVe+ZICf1vo
         3AuqvvEq/stxreQ3ugh0HxG436diJD3xhWcoew/cyA9BNiB6gYer/OADc6ziePx6RSv9
         rZLNVnj87pGuZYULHtr8f4L3xnFCUS5pf/jYF1SELJboldxyh9XE1CIIrn1M9Q0ovU85
         sXyqWm1OXKmkqJDv2nV2+wpxZ0iShhEYk6rVGH827BuraTpaYQDNvtqtUkBgCIN4f9BH
         pH8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860698; x=1798465498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cswzl+RtUJkvBbXdIj7PLs8UKNAfLOYDzqHovqbIzDQ=;
        b=sjiAiwwBdFodeS0evqq7jS3RrZY2cWhHKJjy1kQ3ytdJR5ToWR3s3MPnihSQNmiqNf
         HK8O8vjDnQu/POuuMUA9qIX7YlaGDkhg7MJd5EhU5MVbnU4SDLmx3G6tD41Zh0DCS6/U
         a/GYL98zbm6A+M0Fy97yDVH5mXW0X9Mam+HHkWn8PcqVdF5PfmDuF5Ey0sLuV0gI/c5m
         ShOFxzzML+5ecySa7xiCsM12XmUC0xULKbntRtBOf5JNByeMRBNzlRIQaj4uQVk5e4q3
         DC4E+Bv1uHMeb9XsZmRhNDOCdNtypUHC354plYjsiKcvLiEtPBTXeT9lwL1W+BlzkXbg
         NfTg==
X-Forwarded-Encrypted: i=1; AL+hErGRu2uuowgi8OAEmCnvhQFUQvmBYfagmE/2ljwtY7ljxK7mHKxZaCWMdc2rQoPG+kN03EAF+KsyS+o4U4ZkZw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHt/vqSDkXfe3RIokRcxIO2yYcTLKvQa0Z9bYfjpuOm+nTNeGQS
	7emqqR6nZOcSz+xeD0iqxZYI8y7liQvlGwIEEiuchO2ZqKRzy9c4mVW5
X-Gm-Gg: AZFdTZcxErLW/gsKYVO6GxahP3RjD1fhrk70Y6o/3D3nEzjDilDTkYHj9XqvhTIc1Ug
	UDa3qZBHB4s9KK8yGsTckRlTJJY1gxR+HNOGO4mIoI2uYZYUdgN7sp9yB3T8S4bAHdGSUQqSY+8
	qv4CP5yiNs+Ve8uXSuW5K73a4cS2IxQVtXWEiyLIpGkaNQRGkE9qJfVWK1eKetJiscutQGKhDau
	akupM/jdSpQilwHoAOJn99Zi/KhFVZFboTPIWr4Fof+vRIYVzFOQh/ckWqwPTCTIQu2vEm8d0yo
	2pXOCnbIeH5GKyxLqwPCYnDqsISYxTBiQQgz09ipi9bxK+j/2XEdlSW0Bi47NmGTHYqkk2q/m9F
	jnCnVgV73oC/IkyADfAH55SaT9fYzYk3XA4Y1k05L4z5hm+Mh24jXZYWBDxm0uOQTgEVEv5w9D9
	0zuN80GRR8/nHwwCQeftxLBPos9EEMZklPffwwMHimVPxImK+1Jy6OZmVX/A5cVyO+crIVvVBQV
	gYsaWMwV4AStQOWEgSXKpvY0+9Nql2vcTVOFpZvLz0Bd2lobEeItHZIv19CnLf0OEBDrwV0XWe5
	wkYf8cRRP2x+FKLIqieU0v/CNQQSPkCVQ7keZSgUJAz/ChctURHO9nODS0TWWA==
X-Received: by 2002:a05:7300:2149:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38a9cfa7b94mr11634106eec.20.1797860697682;
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:57 -0800 (PST)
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
Subject: [PATCH v2 09/18] clk: mediatek: mt7988: Keep mux parent arrays alive
Date: Mon, 21 Dec 2026 22:43:53 +0900
Message-ID: <20261221134402.3672780-10-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054459_250007_774F6B35 
X-CRM114-Status: UNSURE (   9.84  )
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

The infracfg mux descriptors reference parent-name arrays marked
__initconst. Although CCF copies the names during clock registration,
the descriptors are retained and may be used again if the provider is
probed after init memory is freed.

Keep the parent-name arrays in permanent memory to avoid dereferencing
freed init memory on a subsequent probe.

Fixes: 4b4719437d85 ("clk: mediatek: add drivers for MT7988 SoC")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt7988-infracfg.c | 37 +++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mt7988-infracfg.c b/drivers/clk/mediatek/clk-mt7988-infracfg.c
index 13ffa9d88e24..938cd65e96b4 100644
--- a/drivers/clk/mediatek/clk-mt7988-infracfg.c
+++ b/drivers/clk/mediatek/clk-mt7988-infracfg.c
@@ -21,36 +21,43 @@
 
 static DEFINE_SPINLOCK(mt7988_clk_lock);
 
-static const char *const infra_mux_uart0_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart0_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart1_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart1_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_uart2_parents[] __initconst = { "csw_infra_f26m_sel",
-								   "uart_sel" };
+static const char *const infra_mux_uart2_parents[] = {
+	"csw_infra_f26m_sel", "uart_sel"
+};
 
-static const char *const infra_mux_spi0_parents[] __initconst = { "i2c_sel", "spi_sel" };
+static const char *const infra_mux_spi0_parents[] = {
+	"i2c_sel", "spi_sel"
+};
 
-static const char *const infra_mux_spi1_parents[] __initconst = { "i2c_sel", "spim_mst_sel" };
+static const char *const infra_mux_spi1_parents[] = {
+	"i2c_sel", "spim_mst_sel"
+};
 
-static const char *const infra_pwm_bck_parents[] __initconst = { "top_rtc_32p7k",
-								 "csw_infra_f26m_sel", "sysaxi_sel",
-								 "pwm_sel" };
+static const char *const infra_pwm_bck_parents[] = {
+	"top_rtc_32p7k", "csw_infra_f26m_sel", "sysaxi_sel", "pwm_sel"
+};
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p0_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p1_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p1_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p2_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p2_sel"
 };
 
-static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] __initconst = {
+static const char *const infra_pcie_gfmux_tl_ck_o_p3_parents[] = {
 	"top_rtc_32p7k", "csw_infra_f26m_sel", "csw_infra_f26m_sel", "pextp_tl_p3_sel"
 };
 
-- 
2.56.1


