Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022A9606A335
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=G8fv26lr;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hheeUcE2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=; b=G8fv26lr7ULYmm
	0P5Bf5Ps5QLSKMX8u4w/pboIhRQ2TxSaLr7zgW3/dYlZAySPq188d+Uw3qoLcNY4e/eXSTrlQiobo
	JzI/bHSsnB6scarIpZ/3fBRW/LfYRgguU37ThM+3bq0QJlk8ek4wAzZsYDSdAmIg7y8fCV0/LFXV1
	wHB/EiipLZT+eY4oSGaLVqMhyMUILsT94RDj4ngitOB8uYKkUBTNz+lAPm6sJGyAr2E2N/vyCRRkN
	g/JKewiOBForDAj5fFBk8DEozH4tgCHDGL1x6KSDIAiQQ0axSc9ADqMEQdssMN2guG4eKYbqhDu6j
	viFOiFHUk/Fafz+lBrcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhP-00000008B5n-273i;
	Mon, 21 Dec 2026 13:45:11 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdhG-00000008AuY-0lAk
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 13:45:05 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2785891eec.0
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 05:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797860701; x=1798465501; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=hheeUcE2o+bepwXTyo5hfdL7QlA1cYvMNueW/BWI2E6UuHxLJ/n+3mYbdiPd83+zAK
         IkesDpQXGFynqF6vgt1U5dYUs79EONtyn2SzC2i+G7WFnwmmZ5HG3+FlREDTH/mIVqKu
         KwmaFTdoUhZsVU6VzZNxWHVQujq6B1C5PYR58a6c6Q15UrIm80RpxXf+mZ2tmLNCvP8b
         v5FQyiU7lt8izha/JSnINMmEFv55T3wF21vkZU6kKjIQwTyMrbzupnd6MsisjNGw5kzg
         z1IZawzV0AcCBI4hhFhCI3838CYjvYA4bdRYj8n6k6apmsa26N4MX2xGs2CnbEq0wGpJ
         6EMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860701; x=1798465501;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HT2RY+30bixJkzT4tsRTLSl3DuaCsTgNkgTIHdSz6+o=;
        b=yVk6+PBgydISzNIoAoLRbX6ct1vCSsXVGMdtXJcl6u2TyRUrY3GSoNpelVUKR2fctT
         Fdf5r7LDGO72CWuXgryCWaPlvC8Jf3fiYuZqv5gRT0lRbpnWDv7Lr8LZcZ5G81dK1i6x
         BqU/v3Bhpl6EbLstagUxg4JB3oHEL+qbdENU/G8IIjLGj94ZkgbBy/NLbh8/LxUbuJTa
         wKt2HFLok+TQnR86s0HclP8hG9K5uxU76q3ytOkJw9qu9SPjpWnVhoahuYQ95bYNozwO
         fGTLfronQgwCmUKS//one0tk6A4zbRosKrJMGJ5paDtHFF3J/RWTEucMtWYisjyxocrI
         HDmw==
X-Forwarded-Encrypted: i=1; AL+hErG3VvwJNnyIaVZ1+N4yEW1t6AVl4BJJOTUzB9gRrPr0M4PCWv3oeAYRblV/2yqtdHPmeUvqeEIuvAyjgdt0nQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uETej2Sdals1EeIjpxAjm5wicCtObgTIFxAasib7yBFfAewHvyV
	hYqaoPvHwxqaX09qXORSqWj4QN5KMcj5da6ztNzjKbSh+y6EMcb3F81P
X-Gm-Gg: AZFdTZcjJWywHLh/+j8kHPruyDQNWKIXjeVOe5lgOgVM/2Gae6cEjyx94cz/GG0t5HO
	JAxp+/AvoRhcI4my8WzrTIP0qZEwUyatJb44XUDpxs+p7SwpCVtiTrHIM8JMnLlIYJhYcB+mO6X
	WXLcRBaZ5fDW8TWIL1gtFkJA4orrWxzBWZFExK8KOJQc3VtBstPZPGfQ84mBn3qdxdr8XLLXy2u
	aMRXfKA8AGd70eQ3ztNQRuGfH0rXjU54HXYkcYKoXYksP8kKGpevWgTuL8jkPRehwVQ3srA1DuD
	IJmeQcE7hHarZjh5ubjvvywD4Lzkzzwd8nAF5Sy0vLXOZLazPtJXnh7Z+zLSiAhK1wK/3XdKsRx
	NwNJtKgq03m+O/BIdV5ufPI9iMpbampVgCOUdxKENhAkakHMtI0uMky4hdvWOOJ1Z00Bzt9g+/Z
	rFTRGBtWJaLThhKu2wx7PBbP2uKV/lTam5WPz4hCBN6FZE+kKNVUWEwbyPx7ksubyUhTXgLSJxV
	H6iKDVM8emLsoidTfVse17BzqsLgmARrP1byh6WnXJRU90uOwPaU0Ic6dafXLRPqi6BJdPHs7Ep
	xh4xutmrVkKHjfIR0sI6XzjWaWj99rOr+ENXqifh6yRFvObq+Sik6MpsV4JnLP87+AOUFKCak3M
	jIEb+TQnT
X-Received: by 2002:a05:7300:6145:b0:387:2e08:8085 with SMTP id 5a478bee46e88-38a9a4d9148mr11310872eec.31.1797860701282;
        Mon, 21 Dec 2026 05:45:01 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm25041143eec.1.2026.12.21.05.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:45:00 -0800 (PST)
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
Subject: [PATCH v2 10/18] clk: mediatek: mt8167: Keep muxes descriptors alive
Date: Mon, 21 Dec 2026 22:43:54 +0900
Message-ID: <20261221134402.3672780-11-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221134402.3672780-1-akkun11.open@gmail.com>
References: <20261221134402.3672780-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_054502_246339_F494378E 
X-CRM114-Status: GOOD (  12.11  )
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

The MT8167 topckgen clock provider uses the common probe/remove
helpers. Its remove path calls mtk_clk_unregister_composites(),
which walks the original descriptor array to unregister the muxes.

Drop the __initdata annotation from top_muxes[] so the descriptors
remain available until the clock provider is removed.

Fixes: beb47f194207 ("clk: mediatek: mt8167: Convert to mtk_clk_simple_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mt8167.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/clk-mt8167.c b/drivers/clk/mediatek/clk-mt8167.c
index c88c41aa7fdf..d05523294251 100644
--- a/drivers/clk/mediatek/clk-mt8167.c
+++ b/drivers/clk/mediatek/clk-mt8167.c
@@ -519,7 +519,7 @@ static const char * const nfiecc_parents[] = {
 	"csw_nfiecc_sel"
 };
 
-static struct mtk_composite top_muxes[] __initdata = {
+static struct mtk_composite top_muxes[] = {
 	/* CLK_MUX_SEL0 */
 	MUX(CLK_TOP_UART0_SEL, "uart0_sel", uart0_parents,
 		0x000, 0, 1),
-- 
2.56.1


