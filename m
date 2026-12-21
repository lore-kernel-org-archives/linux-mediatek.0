Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4AF4606A332
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KoqBo8qX;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UizkXn37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=; b=KoqBo8qXFUQYXXVXWsUAFEITjU
	vEY11BoPAoYkZudfzKxGi4KqDPBcLZDFys2wGpS4+kwB+8Im4WZ40D0HB7PRmzmTwMnrk5bsOoLNA
	0y4y6LERqgly/zZS16NMLmhgJhOL1Twa+5hr7D09Rguscwkpcsqjy9Rur/GA+eqds1DikwF2xYcDg
	PB43ateNoCs53Yp+ezH+RLZ78oAE9uA45G1BsBj/2mbqCnAnlPK/QZfpgzx9EaV+bezRq7PxjSKbe
	ym6ySbUoSxbYFxUAk+4FG0P/ri8q/nVrcGtIsPxVbUFcRF5jlhemkGs9Gri/ci8SXnq/Zs3wratax
	W8iKtc+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcBQ-00000007woz-2GXT;
	Mon, 21 Dec 2026 12:08:04 +0000
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcAQ-00000007wms-1qGL
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 12:07:24 +0000
Received: by mail-dl1-x122b.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3885198c88.1
        for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 04:06:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797854818; x=1798459618; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=UizkXn377Vr/giyNT/RQv+ALGD8/WVHAfXLxk/8pdnuUxL4qs50wCtO0IGD8AL6/cj
         SwToynDOYg9UCGS4Xz0JnoiHhhTLX5WZ9DyPxFmx8dkScrETwuqz6xwBjwsWFhIUpKgQ
         CFyoJVgf92QRt1PhDT3eDFcusTVqHOea4RxAw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854818; x=1798459618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VaPcBbWJa3/Ewsu5MG4Gz6Y/LZwOsmxmMUqM0CcJy1M=;
        b=SoECMT+QSqcjqxo4WBGrS1o/LZzpAv1bjzf8krr9f8RIqFl7+Okp7tzNh9eRYick3t
         Gp+6Oo64diczgh5C42soYVARx8FEbu/e3e9caHG+1W6e44U4bSL7cotxzLTv8IenkUQD
         qXsuniCM9kIbHLKMqH755SfmEAiAfWS0/TvhuLLxcZR9m6YuVooup5I6OYy+OuyZ0iec
         uLyvQJwpCzVMBt1HRlruXZ/xqcN/VIG8ZxtqvbK2Cp57SPy1eIRRA8rWsLJ+Kp1ImcYA
         ANEZhCFjYp1OuV4z5n0DSv1KrF7yo/xij/+eW82EC01skrCXdPLtleL5klraR1/NsrWs
         Qblw==
X-Forwarded-Encrypted: i=1; AL+hErFyQ4S4YeZ785QhraeVImUVv176wGPYnYV3T5gAm029DrL5cnzQ8h3EmGUYfeZ9sBka2Oq9bstM9yWGILbkBA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH+FyqMQrKY5M3i/zGPJieTCMicnbxxNause7eCS/jYXxqBRi/W
	DuitcUdqyyYoKYiQaBpK2s6jagoCRIHJ0Xz91/cBaohOmsCZZ4AcRh9FWgH4snxBGA==
X-Gm-Gg: AZFdTZenQK/Hb16+of1dtWZzZAjDgWAXWhohaFvKLgH3I61bgQJbnTGq6cFe2OlQvIv
	9z9lA6vmCWg4NDd+bRG3UaJ7caAXB1sgKtlGAqsyIs+6Dwt9ZeikgWSY9QaAqIJu7HVwYTDkXYZ
	WRNw7es3U99YCKPGoAe2KKMxo2gyOJNqbRQnFgEXcqy2Wt8uhANjmz3vmaRioK/VfRnsuYP3cua
	mhMD/6KPykoo0prMKQT6sVNtUrNAtBrIUx1Bbzcmhikj3sWWEfNl2IOpi3iK596nn8xOromtfDX
	c/sl5dMDNN26r6ypV7iuSwbcxWGq8X3EWD+/I/N7iB23v2tS5452Mf78AhXJ0q4DeVR2X6mb9r9
	x9cH1fDC+S2LFN6MJaw+Iilw0IY9dGJLsJEsaWyUS962waHLVvVVQQEqrzDNYXNStpVt6XLun7x
	vh/HTpiAhhAcQKeYtzfW4xad4OukQC+3FpUe9dmPS9uOiJY82iR27GUCtNqwaANpHpdkuQ62YNN
	p5+0OYhpbZfqPSkzsMokvzx1HbXnmDwr2dNnczATbRzBOcxm33S69FTHs4kqMNCMmR+4k2sNIfA
	WaUu2m1SOfV1bBbw2f64lJ9/d2SY018rZWR5LymCzKNS8Z9B8gx4CfhODInjfVSRYpcYgl4dwIs
	8b89ybxpqpulb613gBkM=
X-Received: by 2002:a05:701a:cc1c:20b0:1ba:5489:6067 with SMTP id a92af1059eb24-1c1c3fba7bdmr6038897c88.31.1797854817854;
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
Received: from localhost (108.126.126.34.bc.googleusercontent.com. [34.126.126.108])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1c15f8c886csm26016777c88.10.2026.12.21.04.06.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:06:57 -0800 (PST)
From: Padmini K M <padminikm@chromium.org>
To: linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Mark Chen <mark-yw.chen@mediatek.com>,
	Chih-Ying Chiang <chih-yin.chiang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Padmini K M <padminikm@chromium.org>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
Date: Mon, 21 Dec 2026 12:06:49 +0000
Message-ID: <20261221120649.1263452-1-padminikm@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_040702_472643_422D03B0 
X-CRM114-Status: GOOD (  12.34  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In btmtksdio_probe(), devm_device_init_wakeup() and
devm_gpiod_get_optional() are called after hci_register_dev() has
already succeeded and published the hci_dev (including queuing
hdev->power_on work). If either call returns an error (such as
-EPROBE_DEFER from devm_gpiod_get_optional() or -ENOMEM from
devm_device_init_wakeup()), btmtksdio_probe() returns that error
without calling hci_unregister_dev() or hci_free_dev().

The driver core then runs devres_release_all() and frees the
devm-allocated struct btmtksdio_dev while the stranded hci_dev remains
registered on hci_dev_list, causing a use-after-free when the queued
power-on worker (btmtksdio_open() / btmtksdio_setup()) or a subsequent
HCI operation dereferences hci_get_drvdata(hdev).

Calling devm_gpiod_get_optional() after hci_register_dev() also races
with btmtksdio_setup(), which reads bdev->reset asynchronously.

Initialize device wakeup and acquire the optional reset GPIO before
allocating and registering the HCI device so that no fallible operation
remains after hci_register_dev() succeeds.

Fixes: ce64b3e94919 ("Bluetooth: mt7921s: Support wake on bluetooth")
Fixes: 8fafe702253d ("Bluetooth: mt7921s: support bluetooth reset mechanism")
Cc: stable@vger.kernel.org
Signed-off-by: Padmini K M <padminikm@chromium.org>
---
 drivers/bluetooth/btmtksdio.c | 51 +++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 23 deletions(-)

diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..679ccdd21c48 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -1428,6 +1428,33 @@ static int btmtksdio_probe(struct sdio_func *func,
 	INIT_WORK(&bdev->txrx_work, btmtksdio_txrx_work);
 	skb_queue_head_init(&bdev->txq);
 
+	/*
+	 * Acquire wakeup and optional reset GPIO before publishing hdev so
+	 * probe cannot fail after hci_register_dev() has succeeded.
+	 */
+	err = devm_device_init_wakeup(bdev->dev);
+	if (err) {
+		dev_err(&func->dev, "failed to initialize device wakeup\n");
+		return err;
+	}
+
+	restore_node = false;
+	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
+		restore_node = true;
+		old_node = bdev->dev->of_node;
+		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
+							     "mediatek,mt7921s-bluetooth");
+	}
+
+	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
+					      GPIOD_OUT_LOW);
+	if (restore_node) {
+		of_node_put(bdev->dev->of_node);
+		bdev->dev->of_node = old_node;
+	}
+	if (IS_ERR(bdev->reset))
+		return PTR_ERR(bdev->reset);
+
 	/* Initialize and register HCI device */
 	hdev = hci_alloc_dev();
 	if (!hdev) {
@@ -1491,29 +1518,7 @@ static int btmtksdio_probe(struct sdio_func *func,
 	 */
 	pm_runtime_put_noidle(bdev->dev);
 
-	err = devm_device_init_wakeup(bdev->dev);
-	if (err)
-		bt_dev_err(hdev, "failed to initialize device wakeup");
-
-	restore_node = false;
-	if (!of_device_is_compatible(bdev->dev->of_node, "mediatek,mt7921s-bluetooth")) {
-		restore_node = true;
-		old_node = bdev->dev->of_node;
-		bdev->dev->of_node = of_find_compatible_node(NULL, NULL,
-							     "mediatek,mt7921s-bluetooth");
-	}
-
-	bdev->reset = devm_gpiod_get_optional(bdev->dev, "reset",
-					      GPIOD_OUT_LOW);
-	if (IS_ERR(bdev->reset))
-		err = PTR_ERR(bdev->reset);
-
-	if (restore_node) {
-		of_node_put(bdev->dev->of_node);
-		bdev->dev->of_node = old_node;
-	}
-
-	return err;
+	return 0;
 }
 
 static void btmtksdio_remove(struct sdio_func *func)

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.98.0.rc2.307.g244b56dba8-goog


