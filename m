Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D275606A686
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hvOxjBiq;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBsi0+9A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=; b=hvOxjBiqN/UAWg
	HNcbe4CBJSUofWCd0p6Cfzjho4Fcn66vHmWoG17Nn+n5Q3J953q5DMAMcr7O2qaLn4R2EQtwWYpi7
	flA2mBXX9ZitElIXgxBr15BAtMDbe365OK2dDwhFxzc9Q0ZvhkVX/BxQaVHmJWjU2GrVNvzAM12rh
	gqQSTGz894LX++F79STHizCaKv5j+tOhHawKG4GVNgiEeAjq287oRR5E/IOd5H+UGmyefTHd50wdF
	BPNN0qgBLC9alditE6pCog1plRWfoQ6ACM10E0P94DG0BjvvQzK3NBc5S3rCkyIKm9otB9sV38rRe
	3fVujiwCdeg/VCTzCZUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Pjx-0mGS;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU10-00000001Pen-3rBZ
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:44 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-33fb4680717so7707720eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916862; x=1796521662; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=NBsi0+9AEG4AMBwBgIbqTEWZqvqsVB8PO0Tc5UW4eo1xo5p8CeWWptglwEmNM8o3lf
         zPIvqtaxoEHB5GT5B34MDAqvh5f/G40nbSOmXBc9RTHtGMmU59aw7+aoDVnyPuN9rO/v
         8bYdIu+jmtK4oQKpf73d0uAlefEbtzQ7W9+B/SK+jNrAjJUXHm0WUYmT8SwPgqXqVCi6
         QP1KEiXRMhH88yYfiH1UEB+IDyCRfmxCW4o8j0QxfamrTF0aZvLGHI0smEDMP/KFmEGv
         rggBnIgXLR2t2Z4EzB5KshWB2kuVcArnSBYYt/S99chSFdtqcggtMaAwwPaSAr7DvpkT
         Hf2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916862; x=1796521662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mvfHqDriEeYluYMcAytSrIm1xnINdZjUJ4rLNXHc+fo=;
        b=NAuLIlu+ke9NTjEPb+Q5cLTacAgjxb+tG8BhzT76MFZ9dxauinb/qS1YDkE5xBCEkA
         9/gbvUS8d7Sohz9nNBQYpjDPtbAMA0GFRjTXtl0C4N7xF3rEgmepKyj8mJQVRab0mZ+5
         AOUEgi3MlA0Vcst8td7aYxfQNTS0j5KFxAEGrJJfJCcNr3LwErDXQ1ncJfSbZEs7qSLh
         CE0hhUtQqaf99iOBqX06sANmtVwpP7LiX/kKKGy4fguXhZcyBSHscpi42PB/fRphDEij
         d/2WJ+iolWmLQ7JeYhbVQdUUe6TQ+7G+yWIbGvGg3pYvBvb34wcOWvAfjZnyblvkk5J2
         R1QA==
X-Forwarded-Encrypted: i=1; AL+hErF4CZXq0Yaj5bM5sgRZKmT+ObUXRJ6wqpCGBWKLeee0MPheUKzlEkRepJTrek+ykPYltMymCF90WBZ6cvrW7Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z9kue1QHwF8yGZizJstGMgVJe/nRuKHZIZZE5P1dACVzfp7vrAO
	OmxTrKwFS/Y2vIA7Uz12wMSqNCIcB4LtuSOq8WByi6a4glR4I+xvZZta
X-Gm-Gg: AZFdTZc6GlHlM32E4IEaXNnW4jvURtnapKQzkXjbR4iSoQqyiRjyPRLO482IsMe7PQ0
	cZ7hIROiomh9rVIldKEyjDkWR7WlyU6W/Ejjw5nRwEfnmfAwVrdseQWtRvU3JwZc3jz1K4qJX5Y
	wNzgdpnmTSEwYhZVC9rZ3X/QK0nxXlRANHSX3J949eFzan9ee+bJqVe9kqnxbW9CnQkqYTOvrqz
	dqeqoTLSpbz4bnaHMIczLvPxhtzb2j5KJMQgYJ/lXktg7WjLpPWiUmuFiXxNZo8TToAb7/jl3HM
	ibYa7qMh7McT95brEhiaXL/s4VYjiD14s9RHilHz+V1PSylusnm5lJa23ygchZTogfF0puRCucf
	ivn+4mZ6wZBoE94h80CHYt+cDtvg9Ivo2VASn1SF/mAgEHFll44MITzraD6Sgj7tpzTW/Z4LlcN
	0k+EKXhF/y5YGtuEHTDAe1HY896Mnp3EYM5Vco+zbuHXNtnce/U5NAVD1sUVJWsa6BexpKx6pCC
	zwjTy7WX1frsenT8/jDuBave5bvsLcbamFMbo5oHcfxhlbncWzBWPvmowFqmet+mOplI5xX+40Z
	/pFOvxNAOoTxd5SFHQw2Vnq1EBn71wkB8+mUWgUG5Q==
X-Received: by 2002:a05:693c:41d4:20b0:386:cedf:5e51 with SMTP id 5a478bee46e88-386cedf61efmr13533988eec.26.1795916861926;
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:41 -0800 (PST)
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
Subject: [PATCH linux-next 01/33] clk: mediatek: Skip common MMIO mapping for PLL-only controllers
Date: Sun, 29 Nov 2026 10:47:13 +0900
Message-ID: <20261129014745.3375923-2-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174742_958191_BEFCFDEE 
X-CRM114-Status: GOOD (  13.02  )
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

mtk_clk_register_plls() maps the PLL registers itself and does not use
the base address passed by __mtk_clk_simple_probe(). The common mapping
is therefore redundant when a descriptor only provides PLL clocks.

This change was mistakenly added when adding PLL support to the common
helpers.
Limit the common mapping to composite and divider clocks, which
actually use the base address.

Fixes: 5a5a9ce0c656 ("clk: mediatek: Add PLL support to common probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f5938672ba20 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -487,7 +487,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
-	if (mcd->composite_clks || mcd->divider_clks || mcd->plls) {
+	if (mcd->composite_clks || mcd->divider_clks) {
 		if (!mcd->shared_io)
 			base = devm_platform_ioremap_resource(pdev, 0);
 		else
-- 
2.56.0


