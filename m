Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA791606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:05:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iPRdA2R9;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iQJdKJhs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=; b=iPRdA2R9AUFE5u
	8Ul1st+/AVc9XaO2DlHRsMCoe8FM09FZgeR5wHx1e3pvAENWH9h3GA04Io24O/P9xxmldOS19pbC4
	k1BPvEzUQInlw2lRO2nSj3GIP6JbEeigLo8ExmA3Tl6+Lxdu+1oL2eXh9YbYPHeHxsK5GYK498DmC
	ChMuQXLIsWuUzWDaDrxfegXncDe0t1CNS4tFMnIBxkr9mwuRRwXPr0BKKLTaYroRHlFS5VX4UMNVv
	oQN1F1dKkbDLpIt0kUug0/En9Xgw6ZaEJMfmKoQLPnXA1KiwtVpeBJx8I2jrksNToBYRrdQPxkrv4
	hYP7xWEC6wwUyeIwLW2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4s-0000000Gy1T-2Clp;
	Fri, 11 Dec 2026 01:05:38 +0000
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbp4b-0000000GxfH-1GdR
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:05:22 +0000
Received: by mail-pg1-x536.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso317135a12.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:05:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951121; x=1797555921; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=iQJdKJhs6CpkbEiw4UOpB6Q0tAUZi9tOOnVnvvfpDcL5F7NG49gv+ou1QfPqsy6fyi
         M11gA8JQ0KPApMs/+Vrsy9YJaXZqBwkRxj7rLf8oaBpza6YS9KE2QwHXcqiTl2xudDEv
         ulJD6riyTXLRlnzO8g7BAdqKSwUPW77mE16NAiw+IhMG01azmQPIe3B+fMX6IThXWzU1
         rTvKXdGmIOQVFeX9n21pHKtkSSBLcEJvaO8d4B7+cEzL4wFGnqZvfb6ZJkWOi3KOXUgw
         l8tElzBZZu5p+WpjKz09wXjjGaUm3a3W04Z8zqhF9QJNhB06g9fO3/z9h9FaSfATj/+s
         mdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951121; x=1797555921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmMxO2UY8v9mefXjTfS8mbDx0ScaMn8NuaK1E6DGCW4=;
        b=BCyoEPBRlUkL/PXnlyGFJzyR7Y4eeJzSmUImVGD/jyyt4OAStwMtAoBYIa3s2O8Gaa
         /f4TPJMR+fbopUXTNL6/kqP5s/kgpYhfQKghcYNPvKTya9tEFnasRPUGYodQ9duXt65D
         QtcGxPcMBeqsqphkCvsIDSIQA8dNL7MLtmQkKb8C+xCaSd0ADsYBNFWXdXh0YiOgZIbJ
         VFRDZxp4jYkwELHNHAlkagLVmVovux2nlacdfo2yl1eUvweP3JJOVPfcP1g6A847xd3e
         QB1pfjccF1rIqvZlrPkEseMarXknrJFO29WAKklPK/EHBHPo+qucHrt09RQCsOMwITXg
         m+kw==
X-Forwarded-Encrypted: i=1; AL+hErHrngxy/SVFmY8yVX3/D4gSG4lYlfDJLqUeL7E3c9RuWaxO8gbSYaiTLQuoaozHSVIav7Fswrb1iyp+hjPlPg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+0lO9H7SkV4R1MU84LAvr4dxMW8zroTPMn947mZ+ntB/EGwLE3
	qtsB+7B9vdOhzqpGuuOASA5QtMuEAoo8/I4QeUUTjBKF0ZUgO2amLlpH
X-Gm-Gg: AZFdTZctx/YVngmS+ZrT4D5DXYzvEBW8Som/J596SYwICx80uyas/iVlrgGPO3dTugx
	PvxsxLnRrNEBp3EgPbjQG1OI2Decsm+RycwEAGMxAnZSktLDM6Ej7CVspLvX3f929KeyOoRPMQn
	zuc9bSL7uOVoB/oh1+WSdQKCNwdazcs0foFot2JyW9MS3CV/B9QnHcTDy/b97OeNXTLRXHNsqn0
	yAL5jkgbwCUlN02IRUh/awAgOPtAivCNVsxJmg4QOM0b+JU0Wx76gnQayBDK9QvPUb2ZruKmR6C
	OaYXllECikbDkSNEb9ahwSX6/J21gHmAHL/odZhJv/WbfLYtROcq6dCBHiioDND3LXsTt30gGVn
	nmV/6hEggd/di4uvGyp/OWpqIkLQ8LCK01ou38ahV5gykkB30tpoNR3nfNa5Y0IEF2jwuVUmekm
	oV3PIYgZsl6d0TWXs5UNwNLIUB2ofD7Kc8/KOt4x/CwT7v6nOeEsY587INl2qrxBB8cHWKNv1CG
	WDQXvKEbA2Eh1e2zY+/ro8/jAqStwggKQ41ZygT+APRmt2mziNCwBuulbj/Ccbi6ThOHmw/G5iK
	4ap0NE7RSgcL7NhmJYpdfu9C0GRmrPnxrvKhvLNpJY8rl5UHN1lUOWDSljdp5TP4IMwrBhBq0k8
	5F5zUj4JH4Lclt7NWMxfS3jzc6ldqRU1xFuQttB9KQBx3cFBte64LzPdCIJlBAJFNBQa/a0VwhD
	xfh0DFox8FRvU4KJ0FUpFRkfOQM98aDllNaWPXhg==
X-Received: by 2002:a05:6300:210f:b0:41e:acf5:af0 with SMTP id adf61e73a8af0-41f336c55f1mr910620637.67.1796951120648;
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm331872a12.23.2026.12.10.17.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:05:20 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v2 7/8] wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
Date: Thu, 10 Dec 2026 17:05:04 -0800
Message-ID: <20261211010505.625785-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211010505.625785-1-rosenp@gmail.com>
References: <20261211010505.625785-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_170521_377143_9ABEDC98 
X-CRM114-Status: GOOD (  15.33  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and set needs_binding on the interface
instead, like usb-serial does when it can't reset_resume. The USB core
then unbinds the driver right after resuming the interfaces, which
frees the queues while unregistering, before mac80211 resumes the
device, and probes it again in the PM complete phase. A reset queued
from the resume callback would instead race with the resume of the
wiphy device: the reset's unbind takes the RTNL lock and then, in
device_del(), the wiphy device lock, which the PM core holds while
wiphy_resume() waits for the RTNL lock. Treat a bus hang during the
init as a failure too, so that a reset queued by the control request
timeout handler finds the driver unbound.

Tested on an MT7612U AP with a connected client by making the init fail
during a pm_test=devices suspend cycle: the driver was unbound right
after the failed resume, probed again in the complete phase, and the
AP worked again, with no oops or warning. mt76x0u is not tested.

Fixes: 9b2fd48d36e2 ("mt76x2u: run device cleanup routine if resume fails")
Fixes: e30a655ef138 ("mt76x0: move mt76x0_init_hardware in mt76x0_register_device")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c | 12 +++++++++++-
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c | 12 +++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 8b7a5d883551..894c9ffc84e2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -329,12 +329,22 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
+	if (!ret && atomic_read(&dev->mt76.bus_hung))
+		ret = -EIO;
 	if (ret)
 		goto err;
 
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		ret);
+	usb_intf->needs_binding = 1;
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d92c6f3be983..0b6c410ba690 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -146,13 +146,23 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
+	if (!err && atomic_read(&dev->mt76.bus_hung))
+		err = -EIO;
 	if (err < 0)
 		goto err;
 
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		err);
+	intf->needs_binding = 1;
 	return err;
 }
 
-- 
2.56.1


