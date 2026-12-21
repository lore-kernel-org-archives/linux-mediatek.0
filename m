Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E962C606A335
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kxjUKsxc;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aDzJmx3T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=; b=kxjUKsxcVryFBO
	P3QAa5dOl7fgYQBoOUZeifunwaVduK4leaE/xH1MNVoYCsRUXdSu6CIP+fp7X1It3cuPzJqgClm29
	pmr3jOtHWwdGfBjZWJoj+YAONEagzRVmHBYRdN2m+E+d+U2CRgiHuT/iYz13DjpJPF0kZfXETKRjg
	agykc1XnWwtXXswDGWxyjiLV2EzqwphtGlj/alfh+5d/Xv+I2grT7Lg3eLhUQg60SkuB1dIdd2kEv
	cvRP/dfU8d6Ea6R0UNMjmzudbNjYWrB/qRP4ov8a9eXsakpk6gugkQ76KyFKLgQER492ByVd9Tb1v
	JUmOCwRtHOeFEFO8hGiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhG-00000008AvL-2UYq;
	Mon, 21 Dec 2026 13:45:02 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdgx-00000008AcZ-2LKR
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:44:44 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38ac0618b8fso1588961eec.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860683; x=1798465483; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=aDzJmx3TCGWm3FiM62QeEHO38IoBh8AyF0aO+6+Vd8rc1WSSmzuWgPGjxgy0gkbtZn
         M7lnW49n3OoZtgkStjrZ2YFeFGMq6a9XmDczMuOMAzSZqlQkDkiS61ojX8MFSJE8i6IG
         0n3H/HQerVjl7Xgqz4TELbNqZuk8H4RM/9/UKakPORIw8vBgE12wjLzmPNGokXx2gM43
         4LGIww7Zk79bX12SJj4Zvtq77qLL/Poa5MVaBmLTMnSCvSiTqJM9cstrfQKHuJVZIjij
         00p6AXseXoWrDK1q6RX3zUEtswdwNLUp5J6yLv0a//8b1wJFz0a/5qM5VuTz2vAYq/ul
         gW1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860683; x=1798465483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eaTkBUWShiN8yiTaqzYmyfHLNfs51BIphPaKs/LATNs=;
        b=kwDiX1m/1393PpeXDPmcDLJ2ZPu5xSZlwazY8QmbyQ4ZrHGGZsvtFVhrpiKi6+i8Bn
         hACOE2bvPofiZfPRLyDysmvOv9T5A/qb5wlhZswtLQVCYLAjivWg4UrHiFumNeDjKQZ3
         Z/15sOIbxfUKoze0kbstwC1NYGIWAtMBTut4vQPDlRHp9iG0B0A2fqJmqeHvEKUVGeBy
         IlhQHFlpAnoc9ODLVGlHQRYUrf1AHvrU+g0ea5f2WmUFDE0SQN0BcTRggeiI2sUp/ioD
         oNto9c9F21EvWF4+MXmr59PtuPjREvETcJcue1BpoptuzGvaVEiLjh00Ij8BVy6u/a6F
         vJPQ==
X-Forwarded-Encrypted: i=1; AL+hErEIE0gtlw9u5zQ5JUssHZQo3I/4eR1FHdqJ9qoqjNvvI6GSkictNjGWSADgzADWlDbzOl5bgQLg+2rAeZdQ1w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEAlGxXBsvjQXo7RE1QOxqwiK8TIsf/4J6CAPDsGyDHYzNxmzeV
	FX4lGroEjI4+XDzRyX4TA1KWjj9FnILVKqjTc1ZvaAgrok4ifXtS8vvx
X-Gm-Gg: AZFdTZeJSUt1R8mghSlZ4I5ShhZs0GnLpgt/s9x3EgmOa1FMsyuOsGFi7Iyielkatkr
	5HXDw3eiKKSXKlKtihlJkN95kmQSrk4CuSFG5ELfNbBmtlyacw3ZNwSmLyD81/ac0SjcC/TcjJJ
	ebuXW1PnH/sZJrJ9+BwORbfk/FvcxnnGziwEwRGRoAMbZWEinVPxTrwKzaoQzT9MRPWgWNz6iK1
	KXdjDNlL3HvWO3NSp1TrKOyDRPYs6SubJh+vnS0YlLhLFgN40416Drv6gLK/drbwMByj2CHcprV
	6bg1mvdDt58XcEtV9LGV6klqJwT1tDCebkxAjf3iScrHMk86NCfpwXNXRt7byWIRAW8gLs26R9A
	JIHv/oqkMNcJUb1MQ6k1e5wTM+UwdCntbgAEkj/frzSCcFiuSXoykZBlB107lllF3ctcLfKWFVk
	BLm4CTl82gDbRZYq1bk+FLgUEUWR18P7qp+yTjM8OcXxRJY85wW8FZecmyRxoDz4rUUkSftk1k2
	rG7dgQcWSW94YeXM225ewYn6yrPBaYuFVRUar9KJ8HkHzyuoIk5a5JTlcM4cNPISk0uAJ/y5aN5
	PxAnOiy83FEZ4P0JiEpJuyLki3h9mUhj6iQjBFbHHTBnFJZ4xhzA6DSvGG5DN1I=
X-Received: by 2002:a05:7300:7b91:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38a9cfe7f82mr10319285eec.7.1797860682567;
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:44:42 -0800 (PST)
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
Subject: [PATCH v2 05/18] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Mon, 21 Dec 2026 22:43:49 +0900
Message-ID: <20261221134402.3672780-6-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054443_620786_964F63F1 
X-CRM114-Status: GOOD (  13.03  )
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

The MFG mux notifier is registered through mcd->clk_notifier_func()
using devm_mtk_clk_mux_notifier_register(). However, clocks registered
by the common probe helper are unregistered in its error paths and in
__mtk_clk_simple_remove().

devm resources are released only after the probe callback returns or
the driver's remove callback completes. As a result, the remove paths
free struct clk and cause a use-after-free.

Place the resources acquired by the notifier callback in a devres group
and release the group before unregistering the clocks. This ensures
that the notifier is unregistered while its clock is still valid,
both on probe failures and during driver removal.

Fixes: fd9fe654f41c ("clk: mediatek: clk-mtk: Register MFG notifier in mtk_clk_simple_probe()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..d15099b4cab4 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -591,16 +591,24 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->clk_notifier_func) {
-		struct clk *mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
+		struct clk *mfg_mux;
+
+		if (!devres_open_group(&pdev->dev, clk_data, GFP_KERNEL)) {
+			r = -ENOMEM;
+			goto unregister_clks;
+		}
+
+		mfg_mux = clk_data->hws[mcd->mfg_clk_idx]->clk;
 
 		r = mcd->clk_notifier_func(&pdev->dev, mfg_mux);
+		devres_close_group(&pdev->dev, clk_data);
 		if (r)
-			goto unregister_clks;
+			goto unregister_notifier;
 	}
 
 	r = of_clk_add_hw_provider(node, of_clk_hw_onecell_get, clk_data);
 	if (r)
-		goto unregister_clks;
+		goto unregister_notifier;
 
 	platform_set_drvdata(pdev, clk_data);
 
@@ -628,6 +636,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -676,6 +687,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.1


