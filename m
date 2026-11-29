Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D783F606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e97FJVYs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfjQ1G+7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=; b=e97FJVYsGzh359
	NcWQmR2ziVMVv33WW0FBy5F6Hjsey/tpSSZAQmuXqycA9gxlwFSWB0DrNDpAJsFKGWjbwtGzbv6J4
	bR0e3+OhhZLkU2OYaxQ5ZvfCjFQLUNmqhpzcn5jhQ7f9AkvwXW4rmopXbldDFioMegxE8HCRcW/Ly
	Zktb2dhFpyEQA4GXBKVIIo+YHJHR4SQf/si61I2flzPDePybBc0sMB2qkVSDZ7LjJOi2mz4xKnw2C
	gkUm+1RZ9YDh7cluh0XaTP9awFObeOrwTc2iWrHNGb6UhdU1unb+mvK7x5txh2FZ0reGmCR7WyaLm
	E53Pn/rSK7IlydnFpTMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1E-00000001PpT-2Bko;
	Sun, 29 Nov 2026 01:47:56 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1B-00000001PjK-3C8L
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392996eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916873; x=1796521673; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=dfjQ1G+7MGMIxgUqDwt6n0pjAHzAj45Ss5zZ3oXd2yHM347+Pjgm3sj1fwdsbnCqee
         i3Rjfz7FfV9no0oT/5tU+Tjy1Z6m1ku9+4+SUZ08HA+cHXUNWhVFZFJBajNx/GmsGcwz
         baE6o6+Jjj6iAZ6iHrWveNXregVKOHRBowOeK4UWGMUowuCK8AfuQV+/9gA5vkQw4LPt
         z/2joeQw5chojuyNifh2iL+j1aSNrkYQOfAXFInSBonPUKSshfSwtaG629B/0lJRtabY
         oP5Kjwkw5fKoAyV2T1ZeXibRC0KPT04RioWPsb8PGOwYdBWDKWdE4qTi3LwKgH7C2rRR
         I1+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916873; x=1796521673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hI5XeCo61hqhGglKxmNVIKXNsHoBDs4LyLn/04asOGU=;
        b=hjP40OvuOXPXlfjLDibaq290iGLtubGO7of1MZt7hXZketqkOi4hcQ8nwAPV94sJj/
         01hMsVEadZVLc5LEMlGNp/ase/a6KsBpncLAoIWA1fAtIb8oxh9k3zv4xRzsuMTPEWSH
         fIJ9QU1QIjS08comqlVqgsfQWzR/T4inee0t+Fs9RODcUI7QGPy4fg6+E/lIQRe58Hsu
         iPkSROZlFCXFHZUNwRFwUhFKVyhRr3oXIq5vBSmy9OXmXzOgpuoTDV2kmBSU5S3P3kmR
         S3dIzONx9Ts9bL9byA0OUQ8vd9aqeN81OmYkuvn1HENRlEOZuloyhdx9qvp/2JEUYhiU
         a1cQ==
X-Forwarded-Encrypted: i=1; AL+hErHkI2LWRqwLgeMWzXw+5SsKrENoE5ZwFbgozNzkPHUMQdraoRBpBMRUE6ELAih/SOIFzyZ0M0uB215bDbp6pQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9tw0EARJgWP50LXGqeYLFYHSprePAWlXrLE9k6QCTCWzd7+5rP
	lL7tE9q2em0xmPjKqrU1VKUM4gxl82fPRq3j5MAZOC5/wNnX3Oe32PT2
X-Gm-Gg: AZFdTZcARAQD+XRY02dfy3WYoHjYWRZSj8ySKwlHiWtSsML/4DM4JJMT3UswyRUyEin
	CqVrlVyU98sIC6ZU1rTZJt7EtLWXtHP6kWBUhFtvvihdP4+t8GUtCYXklaoSrW9ZtQ4v+vqEUtD
	gCamc+LiEOBiAALJU4KeqZSWqaBhi3W4K5HxEGXVQm9iukkyj7ns/qM8AwiaHgv3VNGBJEwZ3KF
	rysbaQ1pp+2Pgmk6CJ5rF7cg0iNzL/OqcoEVl9N3zJYiArbhv2sAcWtACCVmCFNGl0+uBSILBYF
	UCuwYbrr9jSMF+vUvrBIFUloXRFGzdCkqLzHipBfZaM+Kvijf4X5wD9cHBDLbDtCXlTryi4er5R
	/TYLMnQnPK4aluH1HnonsMq+JyYilmuxtOlMsqkDxPKW8mMtiD+4AptzzUopZfFMLAEyOpskgGh
	7Pdao4hXFXqCoBbObvWOozGjkLt1ATUeYV4FC9AY/Fmp41qO75bP8URBlaTJr/hlRoiDIeXGpLU
	3O8mz0HReCDO3XuPnDlINCjJQIVGxdprLS3dQLgZ8yHMCheD1B6mR0n2xodiUnxVBIapkbk3+8A
	x/JyZF/EYgiySzwMziCLiDdu8021edkXR7VOTV/M/EaxcygLfm9lrs7xT2pVzRw=
X-Received: by 2002:a05:7300:f496:b0:385:551d:854a with SMTP id 5a478bee46e88-38570845477mr27453887eec.28.1795916873026;
        Sat, 28 Nov 2026 17:47:53 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:52 -0800 (PST)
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
Subject: [PATCH linux-next 05/33] clk: mediatek: Fix MFG mux notifier use-after-free
Date: Sun, 29 Nov 2026 10:47:17 +0900
Message-ID: <20261129014745.3375923-6-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174753_802547_36422ABC 
X-CRM114-Status: GOOD (  12.26  )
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
index 604d3a7d21b0..d09efe7eb2e5 100644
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
 
@@ -627,6 +635,9 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 unregister_provider:
 	of_clk_del_provider(node);
 	platform_set_drvdata(pdev, NULL);
+unregister_notifier:
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 unregister_clks:
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
@@ -675,6 +686,8 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 		of_platform_depopulate(&pdev->dev);
 
 	of_clk_del_provider(node);
+	if (mcd->clk_notifier_func)
+		devres_release_group(&pdev->dev, clk_data);
 	if (mcd->clks)
 		mtk_clk_unregister_gates(mcd->clks, mcd->num_clks, clk_data);
 	if (mcd->divider_clks)
-- 
2.56.0


