Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1952F606A691
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WefTDZ7+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gZjNhYnU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=; b=WefTDZ7+XrX1uM
	8hZcR9OM+TC2QJOAVYFgj6bOQAQaM+4rfVTWxDATXH0/zsp0VDBE6SXG3m6NurRKYnprHVsDHTu9D
	4cy2tGBwwsjtHFhxX2562I5/3JwkpV75B+eVwiFaImSn3sAUmk230Ctq4BYzktLYD0j7WmEfT/2P7
	1ZguDJ7f3HX6DAtjT5e9dnrV8B75VRKjCTYYRR9krD+hKtXel8ltNJDA9HWm2+TBmX8af2RJnIScB
	rkGpmPLzbobBq8g3OTqerjPxL0PeQCPQs4+5txypdBT8/82CAcECNF4npLC+jgeRjZ3odVhsjBQVK
	TfDiJq1OPQyyGFTqKmVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnnG-0000000Fcxw-3Llz;
	Thu, 24 Dec 2026 18:44:02 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmy-0000000FcnB-2Ear
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:45 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-8667f7cff71so1203424a34.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137824; x=1798742624; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=gZjNhYnU3/PLUJqcL5n8P6UAUZlU3EneWhfbofQrUbquFTQZpnJiRWyLAmRb0NLQIv
         FuPoerkc0r9WOznWfu2WFp1ASUMup3qi0qgi+9ww6N84IrT/Ubi9DWj8yARvjKx+o/h8
         NwUT/Vj6wY1wRF67zDEhqaDkyhYYrYxBbSKk+63Is5ZzbCg77wHMYMl2VmfcrFANSIkz
         yhboI7KpG3a1H9q7n6d9pDlFA9aOA9YKkiKUCJkcd3h1fbKf0wGs/CV7Msmf/EtY3xE8
         ujiLyWPqy0bsPDYM7bvgWxAZZWSVnWqS37qCndQnjlFW9ol3YOLVuT+8jz2sXGvpkNFl
         eemg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137824; x=1798742624;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iw9QtHADjtkFGawzTmBraZwDM4a752yML0I1nNVZjlM=;
        b=K6xl5Sv4hFodfKGrbrvu/v/stGKlM4KzpOBK35RefDC2Nvd+FlxddKMO4KTQu7uw5P
         nypkr0/sgZLd4p/OmrP78jjHDdmkq5H5b40X9cLDJmPNk3O1FStJNFoFQKwEmWq7yS5l
         KmgkXQuxGcPYBJoFFPYc4BH7bzMI4XXicsZi61/a4dhiHfQSCHiic5AGzGF3hDMwd101
         D9nLeW0M3QE7v7t0i9VVtWaPlx5aBq2FZb6iZVRxQU3KRDbCywXRDA/CMcKOZMPJXOje
         EDLnx3O+6d0uv6P4K3A9N35952F67LZNJKYEYDTrwxhlcf5kUtHeg+NpI0Lbm8ST2M4d
         AnIA==
X-Forwarded-Encrypted: i=1; AL+hErHDY1/TZfxCPbWu9Ah1KYd/KTx+gop90nXzO2Zv022rDkWgfaDKHy8dCVp6mRWtZ/KBpBueKhOs8vlJQSadBw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFxKYhd04Aa6+P05XM5maY31BaT+0p9RekQeYb3O0em077AFKbK
	gdqVaf5VqVHMrIq3MA+GFxG2ZpEE4yqzRhb6CiKKd4PcARy+tzH7q5Ix
X-Gm-Gg: AZFdTZdgFZDsFZjVNq8gt7INHW2ElZjny+sq8pYO9Uj7uB3R76eZ8w5qbNTPUI/NPUQ
	BSRj0u+HA6ThGcAj1ZfBBQaBIvs+R5rsfaISY7SpCIBx0uY+cFyXFc2TjavD5tWErOcDtm+B4Km
	Xb02aYE+PCit6Jil3+t6G9rpCW29wcQw81/PtXM02hA2oyHjFIwYEbPDoFmyQgBpppUEeStD+wn
	e9nwyRq2ngH23FDK4FQERURc8R1Kb9+D8Jmb2Kjf8bGIsnO+FzWTUqEgJ8aKKD5PXW42wJnHmzZ
	X1jnRPpQk92Pl6JfIioiFGL+IIC47+DVNiWjBJJBZN6cNrhF4xcGMy7d3S5m3Za3Tl4PxGlpOob
	kejpht9nc0c19RrccKiUOSu1Vt6qTKnefLoQNyP2RnNWfctZ2Rd5u7/KjdUTb5R1NABSdBPv2JJ
	UpOpX4bb7T8YQMQ5COjGRlwWMaeHLdW8NQfy+LlhjignY3cz8D7he7XSnfsYDOFNQdfDq9tksOQ
	y42SVSivx372P97OIhp9+ZKq3TN7DAsGrVzC1cuOKYugpSNuWIFgnd+i41qa51TtefB5BhWJ3v9
	OoOieB+4GxGS1ablyQQq63MI7hJNiHLymAJ5seyBqBNkLeEVQdfBqeeb/tmfGFoujP/wsxv2IL9
	36Q==
X-Received: by 2002:a05:6830:264b:b0:866:7a1a:fd72 with SMTP id 46e09a7af769-86684003509mr8654452a34.11.1798137823779;
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:43 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:35 -0600
Subject: [PATCH v2 3/4] wifi: mt76: mt7615: keep the rate and stats works
 off a suspended chip
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-3-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=3696;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=3Oad8E4QxNIVFE6Qls51QsKpzYb1VAZ72vHJt5UAix0=;
 b=hoesa6UFI0tvB9m30Sosn0fDt13A5G9fC/qrc1/tlB7H8wbCy1ckszVEa95PdnQsNN+agSYse
 KHhZD7JgqGYAFS+iNt8u6eelnX9ZZbohPPOZXJrsN1LtKGWRS9BMxiy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104344_598473_8A83EB9C 
X-CRM114-Status: GOOD (  14.10  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
rate work and the SDIO stat worker can still send some. Each waits 20 s
with the driver mutex held, which blocks the resume. Skip both while
suspended, and clear the flag if the suspend or the resume fails, so that
they don't stay off.

Taking the mutex also wakes the chip up, so set pm.suspended on mt7663s
to prevent that, as mt7921s does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/main.c     | 6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 4 ++++
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c | 6 ++++--
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
index b79de84b80d5..afda931fe945 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
@@ -1289,8 +1289,11 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
 					    mt76_connac_mcu_set_suspend_iter,
 					    phy->mt76);
 
-	if (!mt7615_dev_running(dev))
+	if (!mt7615_dev_running(dev)) {
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
+		if (err < 0)
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
+	}
 
 	mt7615_mutex_release(dev);
 
@@ -1323,6 +1326,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
 
 		err = mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
 		if (err < 0) {
+			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
 			mt7615_mutex_release(dev);
 			return err;
 		}
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index c4806723892f..e5708a66af76 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,6 +201,8 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mdev->pm.suspended = true;
+
 	/* The TX worker would take the chip back from the firmware. */
 	mt76_worker_disable(&mdev->mt76.tx_worker);
 
@@ -230,6 +232,7 @@ static int mt7663s_suspend(struct device *dev)
 
 restore_tx_worker:
 	mt76_worker_enable(&mdev->mt76.tx_worker);
+	mdev->pm.suspended = false;
 
 	return err;
 }
@@ -246,6 +249,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mdev->pm.suspended = false;
 	if (err)
 		return err;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
index 9525d8062b44..7187535e2686 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
@@ -146,7 +146,8 @@ static void mt7663_usb_sdio_rate_work(struct work_struct *work)
 		list_del(&wrd->node);
 
 		mt7615_mutex_acquire(dev);
-		mt7663_usb_sdio_set_rates(dev, wrd);
+		if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+			mt7663_usb_sdio_set_rates(dev, wrd);
 		mt7615_mutex_release(dev);
 
 		kfree(wrd);
@@ -158,7 +159,8 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev *mdev, u8 *update)
 	struct mt7615_dev *dev = container_of(mdev, struct mt7615_dev, mt76);
 
 	mt7615_mutex_acquire(dev);
-	mt7615_mac_sta_poll(dev);
+	if (!test_bit(MT76_STATE_SUSPEND, &dev->mphy.state))
+		mt7615_mac_sta_poll(dev);
 	mt7615_mutex_release(dev);
 
 	return false;

-- 
2.56.1


