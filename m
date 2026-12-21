Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C86606A683
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MgX8S6gh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o/YWQHyh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=; b=MgX8S6ghYzCcyp
	3Bb/yh7CbvNJS7Iye2iUwTVjVT1+iJl+caJrTHCGyNVzG3R6tRGzgt5hWMgznrJKt1ner5D6VljjG
	Z/xhXjT4b/s40b+3099vyjcv0TItYHzRroiPwl0aFDV+TTuEkWU5GgJN1PqA4hBVkmHs01KkCpzCB
	/CeJy8V4JM7+JzVK9fGBY3o6tWp05lXSu2z2gD09J7q05/hlwFl1zRF8n+hHo8gUvWZLj4wObfj95
	bbVbpzcRpBK/v3xc4l1MLq5ZBE+2v2F6qtSKhsFZc+Hcc9ELrIGXuhkZFrKfq2gnDn1yGo8fKVHmC
	5+er+dgfjhQnznrAw6Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgz-00000008Aer-0s7R;
	Mon, 21 Dec 2026 13:44:45 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgp-00000008AVn-3V2o
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:37 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso2442566eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860675; x=1798465475; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=o/YWQHyhCLyVWjtC1A9H9+VgGIgWMvEm6mjqqIWtw3eoELFqrrkOo8Sr6KE+dVvGVo
         ybbwrtCQMzAtEnQ51jc0cDNwEj7rVt6prglsSupcidSJWBU7Nk90+2p7PL9OQlYYxKL1
         YestnlSU6FYJwGsM1BBdpdrgsu+9D9Zo8j+62nDtUPxIDOZ4rxqT5RzqVA4ofN0REqI6
         VM0XdOU/pwgqzM2+Vfvggu3wvsYa4nwfZF0+Cxxxm9xZ+JdIUZWcyM6gz3svDFJMn0KX
         22i13V2rqkPepawe6m8HIPkrJEW0cja72nI7FPQDySFUgqOYfgBQxm+HVvBQC5Cpt+0o
         Aazg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860675; x=1798465475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKYMOuV+ME76BgtNdH0N52ohInoBVZAzhxtS2MCKg=;
        b=i4GndK3y0q6GvH1BV7XplujsOuxnMLZYqnTLzkjuhZBkaqT86mTevjX8Vg+18jqzYH
         cNZQitXvcaLsa5ubeGx7u2ePbcxtE0+a7WqmyaLJQ9pQito4piZB+cB0iiSVYSzBk0Zk
         svycsK0XwV3F4ObTpmnm2yRsJ7oaO/Aoc1V8MavUtOyubmBm7SnYu+4vpLsgt1xMxbRE
         4f+fdavLIUwB3aorUGqHQ36fP4urkzFAbyREeKltaxJRNESoTprmKHwygwLpKsyG9tZe
         43DM25LWTKPYNRv+gY3n6vzYZNGncvD5rlbNUOw1sKWD9Vm4Ts0uuYuzwP2i7/T+2FXy
         hVWg==
X-Forwarded-Encrypted: i=1; AL+hErH48XVyzETYnRyW3tebdYGmAaR8jIPYno0fY3BOs7TaDaMt7w5bZzrldNxdaHuxi34Ny0M0i4YIyWyXzbfIdw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEF+eGV67fFoEUT8A+GK+qWNHnv3D77l5AMVcTmQ5brxDIOLD61
	2t+eEKJgE8I29b9pKQ7t+PZDV9BFV5LpW2clWTeA0sGIGW1l5RAhK3Wl
X-Gm-Gg: AZFdTZegnpfuDHPN3+dBO/TEYLKetI4I/r5Ub7d+rzcvzr3HUtK68T32OFQ/uNtUQDy
	viQcmpAe8u63urKtA2oWany54IytOeMY4hozGktCJLFDXX8pev680/peHpUvnjOnkNTkZHpZHs2
	yTkwhtGnp5li2laAv7zA36JYg5Je6an/flwZaAuE4v46I4JlupFLZrCetpFTDhb0hEthlQ8kMg7
	VnkKdM67xx3BJmnRVvLKzve6UZZQnV9nolkXXT+eBCRRYwt1g3xQZq8VCX5nypbhZqSFckMXNH7
	EB+A5XTXZC2caJRg/Xoc30C6Mky+rRYrZGjaIUpqxdV7mTNjGFAnhZyWelOg2LsbpPCbHH+zL1g
	uh+c+8hlIAE4OauxNCzOAqUqYbXkgDh7BUv8R4bF2ntrcw8RrO8qDIaHfvDcVyYmH7AASss5+Cx
	440JZvsvk/dXArQsSClNG9nyrkeWEqjkLGyM0Rk7Kj0gAmQIS7w//6ZkARO7OqRIL25WJwcmqvx
	SCUROPjHWgm/nQPKtFgl2xV921bHFBssouPa1YqCMeKOgVBYwx5Hsm0lD0zL+7mE2Xa2oclwjIT
	hr1B6gQd0OWN4rDyoyle+xgg8Hr0SkB41buyCU81XYeCnzbpysz+Ns+VhBRtFmh2uSeqA8BNVC9
	dBIj7jp6D
X-Received: by 2002:a05:7300:3b21:b0:386:b494:864e with SMTP id 5a478bee46e88-38a9a3c2e34mr10761006eec.15.1797860674781;
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:34 -0800 (PST)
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
Subject: [PATCH v2 03/18] clk: mediatek: Drop unused shared_io flag
Date: Mon, 21 Dec 2026 22:43:47 +0900
Message-ID: <20261221134402.3672780-4-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054436_531750_6F283493 
X-CRM114-Status: GOOD (  14.39  )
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

No MediaTek clock driver sets shared_io in struct mtk_clk_desc.
Moreover, the of_iomap() path enabled by this flag lacked a
corresponding iounmap() on driver removal, which would cause a
resource leak if it were ever used.

Just drop this flag and its handling.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 17 +++++------------
 drivers/clk/mediatek/clk-mtk.h |  1 -
 2 files changed, 5 insertions(+), 13 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 5d8bcd09c9b5..ab1adcb0085f 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -11,7 +11,6 @@
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
-#include <linux/of_address.h>
 #include <linux/of_platform.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -497,27 +496,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
-		if (!mcd->shared_io)
-			base = devm_platform_ioremap_resource(pdev, 0);
-		else
-			base = of_iomap(node, 0);
+		base = devm_platform_ioremap_resource(pdev, 0);
 
-		if (IS_ERR_OR_NULL(base))
-			return IS_ERR(base) ? PTR_ERR(base) : -ENOMEM;
+		if (IS_ERR(base))
+			return PTR_ERR(base);
 	}
 
 
 	if (mcd->need_runtime_pm) {
 		r = devm_pm_runtime_enable(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 		/*
 		 * Do a pm_runtime_resume_and_get() to workaround a possible
 		 * deadlock between clk_register() and the genpd framework.
 		 */
 		r = pm_runtime_resume_and_get(&pdev->dev);
 		if (r)
-			goto unmap_io;
+			return r;
 	}
 
 	/* Calculate how many clk_hw_onecell_data entries to allocate */
@@ -667,9 +663,6 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 free_base:
 	if (mcd->need_runtime_pm)
 		pm_runtime_put(&pdev->dev);
-unmap_io:
-	if (mcd->shared_io && base)
-		iounmap(base);
 	return r;
 }
 
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..1628f073eb29 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -259,7 +259,6 @@ struct mtk_clk_desc {
 	size_t num_plls;
 	const struct mtk_clk_rst_desc *rst_desc;
 	spinlock_t *clk_lock;
-	bool shared_io;
 
 	int (*clk_notifier_func)(struct device *dev, struct clk *clk);
 	unsigned int mfg_clk_idx;
-- 
2.56.1


