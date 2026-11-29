Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0521606A32A
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 19:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1RADlgIE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdmfzONp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=; b=1RADlgIE85FuqNHsOBudSELA0R
	TBENJB2F7WMCBqWiG5djjmzNfAMZZ+r4IEw7uYHVCAq+dTGgR1ier39S7jn77nuibooe0HgGnMn8o
	Oh/EHGOmMyTvrtElQ19p5fhXXYIQBDwBrkYz7nd1FGVHZXqrRwaj+sFKNnJ2/rTuWjLivApoVkGdd
	B/8Wl0f+0yRipAQ73SHZn/gbOz0NxljeeGbgIzeNrXmyotlKFIb3hBvs66hYcZKWJtbFrkI4gX4kg
	8b2EwqjCM8R0+DBuGrhLeXo1pDQEP4Y7LPCqc7EGfRj0cVwFKsSOWLccnFsoZzYVoSmQWwYYBMf/q
	j78vlKlg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdp-00000002Oip-1BFx;
	Sun, 29 Nov 2026 19:32:53 +0000
Received: from mail-lf1-x12d.google.com ([2a00:1450:4864:20::12d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdl-00000002Og2-0tEK
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 19:32:52 +0000
Received: by mail-lf1-x12d.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso6759765e87.0
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 11:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980767; x=1796585567; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=DdmfzONpBbLp/o2ChTT+Hmb0XgNA4yeS7c3pqA6AnBLj++j1+i2Tvv/YBRiFmiHj3D
         XzbdIknzl9thwlIKT/AaS0cHnF3HBSquijYHFwwSUiNrPvBEjOZSV9PB5paBE8vvOjgc
         vTDfgj9ND0qT0DJCygiwtd0IwDHuj13Ohrlcp1i/wrkNrjwriLh6HzxeSDk/ac6hh2DE
         zJcKT66DlrwBthBguNjVj8Cn/C0Nhq5t26BByNsVEkCi/LxFVinOoPnzuSEnGDpbl6S8
         RkCXQ5NEaeJ0yVBzg6O6IyFt7Txe07EgF/aPvisSgtc8K71yJlgHhBBQhlD5nEyLd53l
         2YMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980767; x=1796585567;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=brYaekldFT3x6ZLTMGXvb4OA1dPMlRmSbktkEcUZSEw=;
        b=i0CgDU26V2YAwKZt8shpOjFoYx+Bajujoc4swQIwKrtSkdYVSeF9El6TCaud2w40QT
         YbvyMe/dAqrjEY6u2YWMhRWVEL3/BinfhJjvMPIFC15zwV2LNTSC2Ql821EbkPq3JkTe
         Yg5UJoduwZ+SlBGph6PYT1KGJPf5V+RLRmLhON0lR4yVHKvl/1j8EmkVjX7ualudMEEH
         jcztGBdFWnuBv439i4DlXpj7LLFygfuY50CgATz0W0mI5vJJWGZfAFhtxUk286QYUcQF
         s54uKn0ZZBQxombkZY4m5uX/qut8zZCVsN4xWjsYMfjo/3UtrxpLRakBan8I5UAXloU5
         vJyg==
X-Forwarded-Encrypted: i=1; AL+hErEM7biKOHZI8NLKIqDziPe82rBp80AxyCUeQkUl/3FNGRJIh7AoYohaOBzIPyiSnS4ltaBk0PDck43cqughOQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z9kF7pTdnUiadLLJKj0TvJ+vl1kpb55Gwhw4xfIH4V4CT9JkXMB
	LAfduvWSLhlCwtWxCcSUC6S5nskp3R8zlHyw4SWykY49Tp175lhv+urW
X-Gm-Gg: AZFdTZf7g6RAm4wG6SgiKm1UvP82++KRxVKch2z30z4snUJaoSLeIvzfXlcKt0Ewq5j
	nJK+r3zUaPIeL0kh/SiROBZIOEUKFJUnp6954iNufIQk70jtfHOzr5xDmcEPGR1PGTJVwnLCTAK
	3wHYA/vCALqrWYFAc6dpo5+q9Oq1MZwi5N7A40CjjJZa1GzFoZiK5iM7xfeWYbPLQnrNYS7UL+g
	Np5RVcI9iQuv8OVVIIUTtaNbsSK2x33LMfW852x9ODy++BfqtneVFNjqZnHgMlbUZfCeOTrMnHS
	k4D6/s/ktEcWOCDWj3mswb/qhHdszcBPkYzsPX6GRCOtEK4FU4BwWJUPUTX29vZmHW1DSC4+7kk
	bcVhZPpFViqhOu4oL8kAl7HF/8oALkwkfUCiBPnybDyLxxmid5WUlfZmLh85vvDa5112gg+FF1+
	Mg31NX9X5HCyY/kZe1cueXlzksQzSeScEhWmkbb2G6+oF3gntRVY5MhnQ44vjYTNCGsvNCfH9RG
	LQ4Gg4DuGtG46qS1jqpfbXyS7zJMkTaz6non5b1BupRYUOMz8jIAwCLS62FJGT7zuiHESbR291U
	GOx8RLuqnzxUxWl85L3Fq87QjI9l6A==
X-Received: by 2002:a05:6512:3983:b0:5c1:5704:e088 with SMTP id 2adb3069b0e04-5c1bc80e60dmr9769204e87.47.1795980766927;
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.32.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:32:46 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: [PATCH] pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033854.2.10041105705350334400.pattern-ext-091.12@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113251_012424_3C5F3C1F 
X-CRM114-Status: GOOD (  13.40  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MT8196 variant can fail to prepare the EB clock if its provider is
removed after lookup and no managed device link serializes removal
with probe. mtk_mfg_mt8196_init() ignores the error and reads the
revision register without acquiring a clock reference. If the read
returns, the unmatched release can trigger the clock framework's
already-disabled and already-unprepared warnings when the respective
counts are zero. Variant initialization then reports success.

Return the clock error before reading the revision register. The
existing dev_err_probe() path reports and propagates the error. After
a successful clock enable, release the temporary clock reference after the
read.

Static review verified the error
and success paths, and the driver object built with arm64 defconfig.
git diff --check and checkpatch.pl passed. Runtime and hardware
reproduction were not performed.

Fixes: f08e7a4e8d6a ("pmdomain: mediatek: Add support for MFlexGraphics")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 093f8fac2a2cd..a52e71b3912af 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_regulators[] = {
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;
-- 
2.34.1

