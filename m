Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53AA606A33E
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 15:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GkKkcJFu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u8CJqEhF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=; b=GkKkcJFuxJP/VE0vMVBEwm97ia
	L3FYTLPHexZqVUzUUGDp9ZSRYXE5o0H9fdGq/WYKgaGNsFI3xbhGI2lSztl/fSDkO9YvBf5vglalw
	NNt7hqOp3cefSu1f11d9Qyu1pJ8r5NvZVfeEUlQAs6/Aix1pWCFZ0AY/qRVzt3sf3BRiqHn6ogleZ
	NPpQkmDkFuHbWEHLcbIjA676U6OHhJ1Spab5BI1CUcfGE+iVgIoazOP1t1HqBZT1PFGRzKe2avOIK
	YtszlBYk520ImDMuCjKIbJ6lKuCoRoeVTBixAfvTmQng7ytqsadSGqpvc9Sqcu0e1sNcWPMMQVRGj
	NnJfMk5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaY6-0000000694V-1c5v;
	Mon, 07 Dec 2026 15:22:42 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaaY3-00000006938-02Pt
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 15:22:41 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so23978005e9.2
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656957; x=1797261757; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=u8CJqEhFTMGzJGCTfQO5GHrwkeptxxj9hFwuvuY4DWGUEbriKNatvOfr/6oFLy+uCV
         bQoU4rmusE2Vs3rXwuL+oJnbejfLwy2npzcMzyfEjiGhophvdFJbpWScEl0LM7Z8QpG6
         fpWj0OaesoqAF9I5N5OxbLVQ+LtsRESD3NQONfJ7iq57/U2fx9dLhItfMAvhqGwHU2+Q
         NHX1y9D/p69FmRZUw1DGSiAuIK0OlJM7IqeV27/bKtMFE7br9w9wVtgOl++nq0RgG4Q1
         +33PfuABJ/YSiqujH1ejmXGBMoq+B4wsFctrWYQsQ8jUPpTMwXw1MAw7lxoGYAvuCPRF
         LM/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656957; x=1797261757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=WyLWVS9xxOKkINa5LCHw3+vZyRusW6jD4R3s/sc15vU8SP6lMaCHTdoIR/CiNG9j4z
         ma56Z/HbhjvfiwnhRqWexkqQqrWBu90xRVb0DaqTNI/pwCgoRoRaHAqPXlDaLiibns+n
         T/UeocGptQwdiDfR5Izf3IXBeUR2f+j1FbPbqYmOpPvp092YN+wT3RFubVFLYKyt1BTL
         pl+P+/nk9b1cofBkhjwT0G7L71JXMCzuqjxesYC05ZvJeGOMqSaPZw34sXzVKM/MYwAD
         v1M79plqiyfxEnylrGByuUw5kCWYt6joq27Xs+six+/vh1gEgcuVE00LlpUoXgRq1Xmk
         wIoQ==
X-Forwarded-Encrypted: i=1; AL+hErHgp9rvPJ+lmA2d4ILXJoRK1Yxmu8uH9zJLhjBddcurlgLEZ0Lo22MqANd3upFgsvaPSCceeom4VK6jG6frQg==@lists.infradead.org
X-Gm-Message-State: APuU4Z8JVme13CVYgRHLOUfonELe9/O3YGYHBLQ8iinr5HMFuEpxFyOp
	c/dH9yPRocnS/B4W4ogj6AFpC+7lVM0JuTAfdg0XPEEg9yNDcilMDCpY
X-Gm-Gg: AZFdTZdPgZxHnGY0KnVZPfLXwFwZUaYM2HGlBKoh4v6T99YibOumvs76mT+fN/nd8Qy
	89AO4akNo3D4QTYGB4o5wtvdQL3bK+NewrH8yCwa5tAzuFHn/iGtxwvzqjHBr4SFXL5sakxLgo6
	l1uYUMMSKCElgLjZ17iyUsZYVucltFY44ZDo8zG77D5FlgTr/brXCsePK15w+CJObeg3vxsERD6
	xGpfH8q6aNfKd1dFCp0e9tO0sL72k/EjBdBCCKK1xdaY/MbOGX9omiQdI3TeLVVvMfoLtLhbCvz
	9phRUb6Jos7Htco1pC5r0R+ZCf5v5ik7jFtCiOi3H1AcRefnwD9TFk7jNEJ07dJ0a/UGbXtEI/p
	SodqtL1BZDeI66eMqshTV985il9jJ4jq9JLxbCf8teLgoCS6NlLw/uBf7Yt0fDgfZSOmoXN8J+K
	lkGaK3aO7seZ9lBcbV7Yo9hgkXZyv7BD+X2fs8MNVpAaped8dHIvmvTYR3rPmDAkGTsWpxZmck5
	z730rSKETDm1tC6fj9OFCkY/RhrudRG+zoT2zPLKmH9ihua0y/vkEk8X5JPP9NNYf+vHQufLQi2
	j1rBy0IHWNMrPLiAEO2oSSpPBswtx2uy/6SZevNYk0OTnyUSp8Cjqi0Lktkuwo4c1jx7jmGi5mu
	mLuLn5UV9OwVF+gCH8JzHv4d2I03jXqI=
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr228915595e9.25.1796656956468;
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm27287543f8f.41.2026.12.07.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Bin Liu <b-liu@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rajan Yadav <rajanyadav0307@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Ferrari <loreferro01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: musb: mediatek: Release the usb_phy before unregistering it
Date: Mon,  7 Dec 2026 16:22:17 +0100
Message-ID: <20261207152217.23218-1-loreferro01@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_072239_077534_5E638115 
X-CRM114-Status: GOOD (  17.75  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_musb_probe() creates a usb_phy_generic device and takes a reference
to it with devm_usb_get_phy(). On removal, and on the probe error paths,
the device is unregistered before the reference is dropped:

1. mtk_musb_remove() unregisters the usb_phy_generic device, which
   frees its struct usb_phy.
2. devres then calls devm_usb_phy_release(), and usb_put_phy() reads
   the freed usb_phy: use-after-free, then a NULL pointer dereference.

Reproduced in QEMU with KASAN and a test module that registers and
unbinds a device laid out like mtk_musb_probe()/mtk_musb_remove():

  BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0xfa/0x110
  Read of size 8 at addr ffff888009c9c038 by task sh/81
  Call Trace:
   devm_usb_phy_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   device_release_driver_internal
   unbind_store

Unregister the device with a devm action registered before
devm_usb_get_phy(). devres releases in reverse order, so the reference
is dropped first, and the usb_phy stays valid until then.

Rajan Yadav pointed out this problem while fixing the same one in the
sunxi glue.

Fixes: 0990366bab3c ("usb: musb: Add support for MediaTek musb controller")
Cc: stable@vger.kernel.org
Reported-by: Rajan Yadav <rajanyadav0307@gmail.com>
Link: https://lore.kernel.org/all/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com/
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
---
Found by code inspection, after the same issue in sunxi.c. Not tested
on MediaTek hardware.

With this patch, the test module above gives no KASAN report on unbind,
on rmmod, or when probe fails at the clk_bulk_prepare_enable() or
musb-hdrc registration step. devres drops the reference before the
device is unregistered, no usb_phy_generic device is left behind, and
the musb-hdrc child can be unbound and bound again. The same holds over
ten unbind/bind cycles with lockdep, DEBUG_ATOMIC_SLEEP,
DETECT_HUNG_TASK and DEBUG_OBJECTS enabled.

Compile-tested with W=1 for ARM (multi_v7_defconfig, clang) and x86_64
(COMPILE_TEST).

 drivers/usb/musb/mediatek.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/musb/mediatek.c b/drivers/usb/musb/mediatek.c
index 45eea9aaa8..a3821505dd 100644
--- a/drivers/usb/musb/mediatek.c
+++ b/drivers/usb/musb/mediatek.c
@@ -397,6 +397,11 @@ static const struct platform_device_info mtk_dev_info = {
 	.dma_mask = DMA_BIT_MASK(32),
 };
 
+static void mtk_musb_unregister_usb_phy(void *usb_phy)
+{
+	usb_phy_generic_unregister(usb_phy);
+}
+
 static int mtk_musb_probe(struct platform_device *pdev)
 {
 	struct musb_hdrc_platform_data *pdata;
@@ -461,11 +466,20 @@ static int mtk_musb_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(glue->usb_phy),
 				"fail to registering usb-phy\n");
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(dev, mtk_musb_unregister_usb_phy,
+				       glue->usb_phy);
+	if (ret)
+		return ret;
+
 	glue->xceiv = devm_usb_get_phy(dev, USB_PHY_TYPE_USB2);
 	if (IS_ERR(glue->xceiv)) {
 		ret = PTR_ERR(glue->xceiv);
 		dev_err(dev, "fail to getting usb-phy %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, glue);
@@ -499,18 +513,14 @@ static int mtk_musb_probe(struct platform_device *pdev)
 err_enable_clk:
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
-err_unregister_usb_phy:
-	usb_phy_generic_unregister(glue->usb_phy);
 	return ret;
 }
 
 static void mtk_musb_remove(struct platform_device *pdev)
 {
 	struct mtk_glue *glue = platform_get_drvdata(pdev);
-	struct platform_device *usb_phy = glue->usb_phy;
 
 	platform_device_unregister(glue->musb_pdev);
-	usb_phy_generic_unregister(usb_phy);
 }
 
 #ifdef CONFIG_OF

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
-- 
2.56.1


