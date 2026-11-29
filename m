Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C98A606A33E
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 01:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QCUBInpp;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YEnVUwGO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=; b=QCUBInppUE3YN1
	SdnKoNrC1PDT9fgUnqvKlXwYyHQPnLC1+gOp0Z+ShdNauQrXQ7VsoAw2EG3j3cbyKxuNY50DjGzUm
	BwHQPIcN/lOs74DqTaRTyM5WRqdddRgAAVIBeWqSYjjmRLtgbl+7pLJ/zHPWkMkqcoLIDJN+5U3P5
	erU4kYWkXKHcLKzbsN5fNSbpE4x4VQ77Zz3BLrlQnNVgH/IS/5sugUHI4iRmD+QPwMKJs5GpMP98a
	Txylz2NnmPQrtuJqEyRZ/SyBMRe1t/EhHhEkrFTfhXe+gnsTqLE7RfRhBrTWtBxl1VnD91v20mlHk
	Zxrbf48U9PZ69oxs4vSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU1D-00000001PmG-0SIj;
	Sun, 29 Nov 2026 01:47:55 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXU19-00000001PiI-0cj7
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 01:47:52 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386ab9ab619so13392917eec.1
        for <linux-mediatek@lists.infradead.org>; Sat, 28 Nov 2026 17:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916870; x=1796521670; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=YEnVUwGOS1nqP7Jkb4mvOJrOcEOTm4Jhig1pq/2yUMCpYJEQ9hgGEdvTPFSlYZFQ1n
         UUQqdQWKluRMuN12al31IzNZA/+Uy7pPkN/xnlpanUaWOX3OiZBEwQ2G2WBOsLT/hxAZ
         XNO9+D4NINCzKJPl7FC+/zNtxgr5lOxjKik/dv6Sdv97YlwFnwmjILJKbKiVZ1I4Y7Tw
         /TgbaMIUd50UWjMfDZcbpiE6gGesROkgb1u302AJY0L7z908KRXRDwLywrnvglnEgqj5
         qcMw1kcUN7OEoC2hnmCEeKnq2oTgboHGAI9Vi9NEp08OmQ2jXe60810EWwU2f7OGS9Yg
         3izw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916870; x=1796521670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CO2OehO+5ukGxVBqAilLlGztiqABcKtJIPKEI6Pc8UI=;
        b=k0BRlkYwH5nfKW+LNxfCQv2B9Ru95YW71rmmGuHCQrUmb49x6kCm4uCKgqnkOIXSDd
         Dlxd0nFOIpI/lCamwfTIoSwToVub2mCYBeBQWCTrgycW6a2vqechSkUyWQat+sK+aTzV
         +WK7UKwykcse45L3Cq0aZBlISCweTTNWAIDetobfoUPQWB6y6UtEJHbhbLfK7+jhQ9+W
         FCAEvNJhkqQghCyH9HQkxoVN0liaBFONI50xKLqRiCkS6T43QqkmeW0CviJAHCTAbYZZ
         hGd1K3lC2ZOsgs+FV/KBR6vj9pgJdTZw90yEgl20g6/AAHGOtzH3KmdnDL9QZo0mqFGb
         ZbHg==
X-Forwarded-Encrypted: i=1; AL+hErGQbbBDV3Nvi97XH6Oczz8pz18H7XzRNYRFEL56Xq3gm+qzRSo97Cb/EpLdhYz9ZmuZmSOvYZVEOFTw9tajCg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8bd9uBZP1Es5+0XNHb2CzvI8/lpgQaCUWI7xNK8QiQ7/V/zg8B
	JaMyUF6MWIfYXUZ1EsU8T9dXLiyMRx79b4kzYEXpDFF3MP/jCwUEaTjh
X-Gm-Gg: AZFdTZeOolaSd8qRUyIib0CWwi4tnET33NWiWPSUISrp65wQ+9tcr+9wwqR2nQGSXkO
	bksQzcTQC55ywq9gN/mK/UVg9i2pTobh6XKYIb4WOm1iWWLxZXEbqJN/iff0AenH5n9n7O62e55
	noGHb/sLQ+r4EydD+1vFlxf3C/h1gscx9EhArwdvRek3P+wxV0H+6IObUbKMR+Wc2oTXSlmmDZp
	XHUErRe7gZFFqT+7AKtRKJcDMcKUnaN0ot0qYUL7UqRwgkOQPiox3idjLbRPa8vPhRj45zX9bew
	l/do4P5MqfZBiYF4ddDNwfLqJ5TncNPhI29CArHrFkKY0faXHaPuZ2MlAxUFE9De4mLS6fcZykU
	i2Ctiy4RJuknpKirKmQSOK5ysEzXIIWZSO1PCEkXWQXhOVAJalwS9Wr+SfkKSWURdBnqUUlShup
	QGSaTpwv/JvySIDGZFBDZZ0Dyijg504j8VDtPV2JiqeKTWCTv/nzD/OyoIJXRmDbz3itLEPTtuM
	j5QMfRVJdxH6DOgFsH4Nnlb/99boPMrhAYsZb6uojO0IaVu4A0HZogu41oS4hSfenq0x1AIxeu7
	Jyi25UnSiPi8KXAHWYI5biFHcaxm4g7nwAugSkzuLo9CsSC+qOFyA1PdDM97EWI=
X-Received: by 2002:a05:7301:5093:b0:36a:31b2:8643 with SMTP id 5a478bee46e88-386992b3f3bmr24948499eec.38.1795916870224;
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b40:a18::2ff:66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm107620417eec.11.2026.11.28.17.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:47:50 -0800 (PST)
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
Subject: [PATCH linux-next 04/33] clk: mediatek: Pass node to of_platform_populate() in common probe
Date: Sun, 29 Nov 2026 10:47:16 +0900
Message-ID: <20261129014745.3375923-5-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129014745.3375923-1-akkun11.open@gmail.com>
References: <20261129014745.3375923-1-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_174751_182035_AD493FBA 
X-CRM114-Status: GOOD (  11.33  )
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

__mtk_clk_simple_probe() passes pdev->dev.of_node instead of node to
of_platform_populate(). When probed via mtk_clk_pdev_probe(),
pdev->dev.of_node is NULL, causing of_platform_populate() to populate
the entire root devicetree.
All drivers which use populate_children are probed from Device Tree,
so the issue is not currently occurring.

Fixes: afcec47eb847 ("clk: mediatek: Add child-device population to probe/remove helpers")
Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 drivers/clk/mediatek/clk-mtk.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index ab1adcb0085f..604d3a7d21b0 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -612,8 +612,7 @@ static int __mtk_clk_simple_probe(struct platform_device *pdev,
 	}
 
 	if (mcd->populate_children) {
-		r = of_platform_populate(pdev->dev.of_node, NULL, NULL,
-					 &pdev->dev);
+		r = of_platform_populate(node, NULL, NULL, &pdev->dev);
 		if (r) {
 			of_platform_depopulate(&pdev->dev);
 			goto unregister_provider;
-- 
2.56.0


