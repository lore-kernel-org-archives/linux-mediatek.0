Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF3E606A6AD
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZBgQ7di3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDC1992
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=; b=ZBgQ7di3mIpXyt
	nmRNuo4gb7bnzTkJksL1GcW50oMuqlYzxaDxHqzBUAN5yB5L2eQ04qPIQFr2CMzmg18r61m5zfQi1
	Lff8hYapdF1HBczi8KD23RnUo5X4NMcibac4q3+19cluIM1HB6FBUymdko3roQpFpTJpueJyAVb2D
	CU32eLwN5LR3acciXp8slMGRqlklkA4TCHA08UHXiltR/Z2SDQwxTwwtBZ/gc6uW7mSvcvNxfcfd7
	vfFmElE8oYoDsdj64wHUGy1+ctHZyYgfcqh/roSiQ26o9iCo7cUi2nnWI7VjxWrlM5Vf+DZyNaiiQ
	MSlWfwKLnERGKx4XtHew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnn6-0000000Fcrq-1qih;
	Thu, 24 Dec 2026 18:43:52 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmx-0000000FclU-1xIW
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:44 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 46e09a7af769-863208c7496so1162952a34.0
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137822; x=1798742622; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=zHDC1992iHIX1/yyDmbZrC1wYCxdh6KwjJcL3CSOwCILyB35WP2KwTWCfhf0ItKUqA
         Sjc3Hd5QaE3rXWLMo0C8D5DBUEV7uwksVKwzn2nqh44klRqON0O/gEY+AgSHu/QM4F66
         VpI4L0LLb8o/S1PRT+Tvv+CxdE9vQ1IwqPVq/YUTPMOgcLuVPk651ZIQbAMnzoNqtRUA
         Ee3aL6ofvzhMkDR25iIs5vm5t+Kdn6GPp1YLBgSt6xyMQhIfrwxvIXqdBpq33ADoucqn
         /JJFZ0o36Pv9LNUWLh9tpZCgv/QwH5C49UaBOYz8j26HeUnHL7BW8ZnsQbn5yvrIp+gY
         Ahhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137822; x=1798742622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hKgOy/2FSPS7QI4PcFexi8U6LQfwCuae6elCO/nUQ78=;
        b=XiUIAT/9Pk1gPlxRJsCkvaGdaiTfCDVrHcgWXNbH3vQXBVprm5F5wu9FcR9UX3lSM7
         +viqi/14ig1MyL1htPOSPSjvY7e/0UUeQJtxmkNek8ux8LVfaiDFttZUn1bIJo8THWrC
         XTiD5yygHkJOyzU0tJVy1pAEGZ1esVeBcCezyd8rnx2fsA0tqtZHVwkx2Z1gVmJX3FMW
         B+i3ycqXKpCng24oiKdogMKByA1pqd9SodQDCUUIZN643LnbtPvRcBeKf+7rkaHhwxa0
         IoTvopO2D2ejno5M3ju6xp9PZpOdXYsF7D1bdcqyohEfST049c//XNjMuKedQgE2tsXu
         Bi3Q==
X-Forwarded-Encrypted: i=1; AL+hErHZVkp7FkatPwSppGf22n04Q8HyeMTUt7YfyJ+7M1t1jTrzp8zJNEjh3Lswm11bHeQB3s4fQX0g9QFwlYCcUw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHYzqWRvpgS8ej+57LkxPiYoq8u5MLWNXPhosxufyzLMKqNRsfL
	xh13qBw8a93p3c2tHUGoluFSS1SD00AarX+zv9Y/TF5K4PxCSU4TP6hM
X-Gm-Gg: AZFdTZdlH0lvjNL3a+w1wSMSPKfdKAk8wx2pS8HkC3mSxQHZtoZqfaGGA5V3adJanPh
	TP5+FFZjIEFG0sJcF/3S0SBnMXc3oCjXFJQQ6JopeLypYd/3N+c+z8jBFgS2k80ygQTfFCC7jRr
	2/j7qj8Ip3lRLsKWwP+B38prTz47TC/iXJV4n6cyPrXC0DH5KFKXwYxzlOc6K7BjDEocIWSLdcU
	X0JaFBbEMb7Co1gKehmhy3M/M/8Hx6N/J3fvjTz0bm+RM2o+yV30BZMJ4Bx8eiIWCoESnBnWUsY
	p9PC2xB3CmTB9qKFWJoUfQhydmjai0mAtqEtWlVOobyAMfGWO2VPcR1tWyIaPLJW3AzPw3fuYbf
	knXX63ktAOI6jh7Gj8GCRlzWaMYRHZTRr14aFXUydorB5+BXc/0DtgtS/Cl+szzPV9TBFVFEQiA
	0Otpe/h/4ga52rPYpa4updAxXGmNdrhDkCvpdb0o3ALePf9FYvhQBU/2eEe9v5YNTgyj9Tck0De
	4rQ3WMHX25sW1Qgc+ckeRJYFL8o9mM/z0RX7ffqw2PZFcE7/b6XMMtf6vMcOq5K0HOy8hdL142x
	+jWyohl0QppQPbG6D6Fs48uHun+zFnEb7MsHzi1zUUku+yTaYwF/ODOh
X-Received: by 2002:a05:6830:25c2:b0:866:1217:169c with SMTP id 46e09a7af769-8668402647dmr8367697a34.5.1798137822263;
        Thu, 24 Dec 2026 10:43:42 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:41 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:34 -0600
Subject: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=2164;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=CS0E25tj0qZPEjtbXNIhf0HA6BHkeBLTZ7Q31PhuuZg=;
 b=1MDA1TJak5wuaaMsDsnTXvH/BVx5b8Lc4MX9CptTZVlnzmZopC6/NGUkxBa5xmkls/mwOJN7h
 64QRvCiIAY/B0zdGTt+T0x4Eky6ANTOJQYLutTiQ4w9hSxFO1Cpt5sy
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104343_563357_40CB9009 
X-CRM114-Status: GOOD (  11.17  )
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

During a WoWLAN suspend the TX worker keeps running and takes the chip
back from the firmware. Every MCU command in mt7615_resume() then times
out after 20 s, and the resume hangs. Park the worker across suspend, as
the mt7615 PCIe driver does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 51cfd5951cc5..c4806723892f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	/* The TX worker would take the chip back from the firmware. */
+	mt76_worker_disable(&mdev->mt76.tx_worker);
+
 	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
 	    mt7615_firmware_offload(mdev)) {
-		int err;
-
 		err = mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
 		if (err < 0)
-			return err;
+			goto restore_tx_worker;
 	}
 
 	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
 
 	err = mt7615_mcu_set_fw_ctrl(mdev);
 	if (err)
-		return err;
+		goto restore_tx_worker;
 
 	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
@@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
 	mt76_tx_status_check(&mdev->mt76, true);
 
 	return 0;
+
+restore_tx_worker:
+	mt76_worker_enable(&mdev->mt76.tx_worker);
+
+	return err;
 }
 
 static int mt7663s_resume(struct device *dev)
@@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);

-- 
2.56.1


