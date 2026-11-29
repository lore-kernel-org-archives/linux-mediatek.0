Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8451606A326
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ay3Ba1KR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddDTSUAI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=; b=Ay3Ba1KR/prfHd
	PPsvYdbjzM+dEdYpsjycR0iRtYr2bddEsxofbBrUkVy+uKoA614HQJDNRi81gHbCK4Fpt39/s9nMH
	+DVhZLSd8d11RZ3++CBhXymypPCkhLb3yzf4qvCH5vNbZEu/k+aX7lZsKmj5WDm1ZQFoSnCt5YW5t
	duOa5Zdv81Rh+G1XgJrTzSpyULJYCRpVcLZH1wYb9PuG5iPBLhyCkl4xWSIG+AbNkuyaDYfR8Y12C
	ffuGGg/QK3kn7zw9ntRWJGhT4c0fy3lXJUeB3Svfoe/pGtflPC5Wfg5y2Xv/za18v/sXPKR1Q0ABV
	yi7SPd6tNMYEaBggvfcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1C-00000001Pkc-1fMF;
	Sun, 29 Nov 2026 01:47:54 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU13-00000001Pfs-2iFy
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:47 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-3866a784546so13040851eec.0
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916865; x=1796521665; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=ddDTSUAINQ/LwrBvWhJnP2snmtJh7kbpnn0lWBLRwAY/SjNxvbKy6g0c1DqWPj5nAJ
         uuI2wXMRXeEILyQcuXhLw3xlvC+V4uCljLzGQNSzXpcjBhOCNK4GrzEJX+aMgApLCGsZ
         QY6x4OhTB9IYBgyf2irlym2xU8/a0myIol7bBfiSt7zunuGG12B2P5lG6Jlkdd9KazaQ
         Mg1Nk51xhK4bMi1kGy0HpXhQhm7h5zmG3FIa16kqbSnVxlcM1vPzDYinoxqIsQJcxKfB
         dy4o8jGWFc9BhQp5eyt0yqsW0X3fnrDmggAO2S9rdT4OcQ2vf2gq8oTKcYr/kFUEN50G
         oj7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916865; x=1796521665;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ut3bnuQNwVsgkQ7udU3Hy03eXQ/IxTSiV3XcEyi/d38=;
        b=LYv+tsKhQwslV28nrqcvb2fEkMEfFtc30yHW7ErjvUTHHws8CLyLLWrFLrAvrZncb8
         1Xa0TiYMXaNEAK+mB05dtbvQWex+zIH/eYYOqq9kad5xHDABhzZAi27Hvq+JnUvdfZlt
         CDgqsCoMfqjLSMOsT8DMASB+O1KeX0m9kbFWEsRROyAXrbpOdmUPQkuJ6rdz5qgGwl3N
         tJnM0pczYuLCodiBgFHEOoL9ppZGeFLjTk4jKIQdEXJuE87fCdM1kpX1HBSIkNP0CQPB
         7VZxxRi+x1+uMfVypKrgOPzp2hx1aD0cL3zKaQWXyDl/lVYjwb//g4HLLa1YV9KuS130
         T61w==
X-Forwarded-Encrypted: i=1; AL+hErF9Iu53OI/B1N6pAyXYUFBhAL5/idLk814+UZJ/NYoYQu9CLWniLgsvOqbdveeCbw0Bzh5wBsIXWpjNYTZh8w==@lists.infradead.org
X-Gm-Message-State: APuU4Z/tsSxsMTEKjvOBu+Y+VZkoJWlBLBMHCCUmUeVCXn99xp8HRCwG
	QPReC8GTwKbZcBYBnNpL43sOhxmlQ2L3L6A1JTMTcWJ4ekYa7JRJnruA
X-Gm-Gg: AZFdTZcwwQFy+13kc7qLaK57CT9axIxRLfF0uVFNewzqNhwtYqCPzj7fiRW3Z9zYOM2
	6yJywYZ70jGNNB33TKN/nmsoJNla3loYyzdKCQxtwIU03KejNNzR86pRC43z/T8W09Y9tJRoTf5
	h0s/BMsuEUQtLTV7+IVUPYBvnsXBQcC0LJBpqoOwu8hBAM6YnqtWJptJ8o7YRDKG2vYWZSzOtc9
	5mMa1QjsizXBCQweJhNSfDGPr2pXjjifjN9Z4jxlC/qQCi+HfyZtF+qcVziVXgb4GOd2em/jDQr
	N5Gn+jV7tL7nLNmNqKtSzQK8y819EcsZTwifcICalwa7rCjUbXDJ9rn6PBqSSbv3WuAxtHfazhL
	QRenw1Tn8IbSd1weLG0wpN0vnR/XEn2Fek2hcXxd/5581+NxGSq1YBhqn76uo6AgmajdV7o3JDA
	uY/zrXbArBp3oc1wgn5S+wRkq6WolYzldmz2c7+ghlwSf3cVTrH5kG78BLNV8+IGwDT1fj9jtSy
	I2dOGuT/cU5MNf10OghJo1CjeGlAbIutQ8N1VLWAYy81GnN0KOO8nCBeRGL/bq+qZBwjBjddVCc
	1AKTnn1KnYfwee43rwjEaV1q6otSIrcDYNTQqrG+Mw==
X-Received: by 2002:a05:7300:c011:20b0:386:b100:467f with SMTP id 5a478bee46e88-386b1004ac7mr22231249eec.11.1795916864695;
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:44 -0800 (PST)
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
Subject: [PATCH linux-next 02/33] clk: mediatek: Fix NULL pointer dereference in pdev remove
Date: Sun, 29 Nov 2026 10:47:14 +0900
Message-ID: <20261129014745.3375923-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174745_713478_9854867D 
X-CRM114-Status: GOOD (  13.62  )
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

__mtk_clk_simple_remove() only calls device_get_match_data() and does
not fall back to platform_get_device_id() to retrieve mcd,
so when removing clock drivers which are not registered from devicetree
such as mmsys, mcd becomes NULL and should cause a kernel panic due to
a NULL pointer dereference.

Extract the descriptor lookup logic into mtk_clk_get_desc() and use it
in both __mtk_clk_simple_probe() and __mtk_clk_simple_remove().

Fixes: 252091242404 ("clk: mediatek: clk-mtk: Introduce clk_mtk_pdev_{probe,remove}()")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index f5938672ba20..5d8bcd09c9b5 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -466,25 +466,34 @@ void mtk_clk_unregister_dividers(const struct mtk_clk_divider *mcds, int num,
 }
 EXPORT_SYMBOL_GPL(mtk_clk_unregister_dividers);
 
+static const struct mtk_clk_desc *mtk_clk_get_desc(struct platform_device *pdev)
+{
+	const struct platform_device_id *id;
+	const struct mtk_clk_desc *mcd;
+
+	mcd = device_get_match_data(&pdev->dev);
+	if (mcd)
+		return mcd;
+
+	/* Clock driver wasn't registered from devicetree */
+	id = platform_get_device_id(pdev);
+	if (id)
+		return (const struct mtk_clk_desc *)id->driver_data;
+
+	return NULL;
+}
+
 static int __mtk_clk_simple_probe(struct platform_device *pdev,
 				  struct device_node *node)
 {
-	const struct platform_device_id *id;
 	const struct mtk_clk_desc *mcd;
 	struct clk_hw_onecell_data *clk_data;
 	void __iomem *base = NULL;
 	int num_clks, r;
 
-	mcd = device_get_match_data(&pdev->dev);
-	if (!mcd) {
-		/* Clock driver wasn't registered from devicetree */
-		id = platform_get_device_id(pdev);
-		if (id)
-			mcd = (const struct mtk_clk_desc *)id->driver_data;
-
-		if (!mcd)
-			return -EINVAL;
-	}
+	mcd = mtk_clk_get_desc(pdev);
+	if (!mcd)
+		return -EINVAL;
 
 	/* Composite and divider clocks needs us to pass iomem pointer */
 	if (mcd->composite_clks || mcd->divider_clks) {
@@ -668,7 +677,7 @@ static void __mtk_clk_simple_remove(struct platform_device *pdev,
 				   struct device_node *node)
 {
 	struct clk_hw_onecell_data *clk_data = platform_get_drvdata(pdev);
-	const struct mtk_clk_desc *mcd = device_get_match_data(&pdev->dev);
+	const struct mtk_clk_desc *mcd = mtk_clk_get_desc(pdev);
 
 	if (mcd->populate_children)
 		of_platform_depopulate(&pdev->dev);
-- 
2.56.0


