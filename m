Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844D2606A6A6
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FD/nvSQH;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjspoxhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=; b=FD/nvSQHGlGKt6
	uyx+UcbW6d3MBkgTtDQqCtL4UgwxszuIGAx9AqNjbHx23gCThzlTpONA97zVd5DQeAgiv1leKQabD
	TDUpCpM6IapviIjXeD5aZlb/Plmi0+jHPKhjcxhn+oBSUp3E7FcouN47GvEak1dFsuNYHVjpsbcFE
	R4RfpdzQrg4ZX/uWwJfV7Ttef6MoY5xtGD0DRvhNLTUfz6yBE33N4bWwChWhwVHyJF1aGYUDLXOVj
	qchySO+YacPA4+PgQ1JsiY0m1Qvvje+TnFgyPaw1NO5Z4xTqF2T0b7c+Xu6CkTAWP/S+01M7gWkQk
	7OXtMT8YURDhsCC/LGNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmx-0000000Fclp-14bL;
	Thu, 24 Dec 2026 18:43:43 +0000
Received: from mail-oo2-x0a.google.com ([2607:f8b0:4864:31::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnmv-0000000FckD-10eO
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:42 +0000
Received: by mail-oo2-x0a.google.com with SMTP id 46e09a7af769-8668acf2465so311184a34.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137820; x=1798742620; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=vjspoxhAKWuwaDUtODjdVayX1/Kpows7Qd+43mD6xvbk9NDJHoHjOlpEZiec092doI
         WwDg/LowHYnttn5I0NLzFcYmL27QOEpgE7fPxjIIZx4bEZc93Itgn/IKK5LuVPPwzF2R
         rCzyWSD/DC9cX4XkvDu1ct+OhJzSdFX+djtPzoJxnay/pefefeGODHBCIL68kiCCBSqa
         qIM+8TU4WeIgWRyRHqpDUbBJJSmW6BhYpDS13pSiIFY243pvylHlRa1hKCUls7eRp2lA
         c7B5GdF7owuFxm2wy4M6Qu6SD2QYUkjwOXtCFvi/s03Am//TBm9A1+vFtelQLhA4WLHG
         sT+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137820; x=1798742620;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EA/varn2hGjRfd9eGrDxSNiW3WqXvbc+SeCOwbBKmsw=;
        b=y6B9G+/VFjmuIptdFK8I7WgcRZkpQdeF8oheRmxdKnmbnsEo2sSs/oDHZtGFu/gocW
         dslz7hK/kQ4XMG0KrEB5D7Bhy2NjRTV9ypQIV4d1smV5vY0StoHuH+4sNDO94Xvm9+Ae
         +8bHJkPUZq2acANdQTgqCm2/9uo/jVFVW1c0EKVMOM5XlISMS9FrXChLX1z2UGlVAte6
         +vQzcyspL+5zas+M7hprGIy0YWNN9qbhFIRxq3yNev9M2VVKm2C1c6ZGDXEMnwnS+zWM
         FI+ouTSNsm+8B7rrNDymkucR2Dz64fG//fNnDnT3Sp2obBlvMoV1xUP76aWKkOtOzM78
         0pyA==
X-Forwarded-Encrypted: i=1; AL+hErHkJF/TLHf8GZm7lNs1lzuU/mQ7q5c2d70VfRsKa8+bGbHENra+DxJiLGOtXtfaV5lW0v20zeaDAsMJex8iqA==@lists.infradead.org
X-Gm-Message-State: AB4q+uEVX/IZLvpOyd+0CpQ4QWmfjPP3Bj7loVurbNY6F6fBChG3enhv
	GEdr/73afHoFEPT2UzG5E4ON66UWJN8KA8UwYG2QRcdVDMumbIUnHUAx
X-Gm-Gg: AZFdTZeE3waicIwsjyvu4ixp2TsWOqJM6easmst7tQCSdZK/ETt2T9Oxy1itCaDxuD+
	jE4NpzRWDKylLGsao+PHap9+J+7C1B6QIsUJJgVaCeuYHjdp1TUuGURWHxb1ogEvDGFyKWgY8tW
	f17tManCFP5jmqLxsztSzrWqrkKFgWATicgnOEO3/tocBeO/cfkBODWamAIbtyJ7SI7Ma8BtsFZ
	xJ5LRavbIDmDEdT5SzzLLiRQVE7OVXYPL/RK9wAafkJlbMjVgm1dg2LWhxl2iLLPogxi8pwlpLt
	wKcXxrmYQTrWa5w8aZkrezWtStORk3vxpgJU7CdADv+tpDs6VsLbUQ3j+1ILtxBJk7EIQWrfWGz
	zN7Nm9O7GBnVAL26dHX3e2ePLcTMYYgX/u20VrR5SxbJT1RAZyCDeKkvcolGkSsziWqwaZwPQSW
	85rdY597O3zIJNARwdidYUBRwVTws5NQsck0kku6K5l8h+68XTnsgBhJB1Vqh+RLLKqoASYMPf9
	evFNCH/ZupAPTU6Ut5vo4DtSPAS8aUTiILoL/48Q6e84NZ8ndf//Fwx0Htkl8wRZNH++jjKqaO2
	IsLF0fK+/uNWiq3ilysop2AhelcqO3XFzDcnMLM2yHJpwspTx9j0C3Uh
X-Received: by 2002:a05:6830:6782:b0:866:c784:27f7 with SMTP id 46e09a7af769-866c78486b3mr330080a34.7.1798137820032;
        Thu, 24 Dec 2026 10:43:40 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:38 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:33 -0600
Subject: [PATCH v2 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-1-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1754;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=9v2pGhJ7+C64meKKn8t5l0vi0wGCSXHI+UsEWHRZFvY=;
 b=i2j/yl9C2RzsnIo9316WCYaz5tI32IqpZS2nzikH5uzQcbhpwtOycnw2fJW3FakSDvgGIvJ1A
 gA3jeJXyVTAA0mEQ4i5X4TXoi0P/wtM1aK5aW7FGVED4134enI8Tk1c
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104341_293657_EB33D777 
X-CRM114-Status: UNSURE (   9.70  )
X-CRM114-Notice: Please train this message.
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

mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
mt7663s in __wake_up(). Initialize it in mt76s_init() instead.

Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
 drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
index 2a33c8f2a156..0c3d2f13df7f 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
@@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
 	mutex_init(&dev->pm.mutex);
 	init_waitqueue_head(&dev->pm.wait);
 	init_waitqueue_head(&dev->wait);
-	if (mt76_is_sdio(&dev->mt76))
-		init_waitqueue_head(&dev->mt76.sdio.wait);
 	spin_lock_init(&dev->pm.txq_lock);
 	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
 	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wireless/mediatek/mt76/sdio.c
index 3aab588eb87f..e37f1531ced0 100644
--- a/drivers/net/wireless/mediatek/mt76/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/sdio.c
@@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func *func,
 	u32 host_max_cap;
 	int err;
 
+	init_waitqueue_head(&sdio->wait);
+
 	err = mt76_worker_setup(dev->hw, &sdio->status_worker,
 				mt76s_status_worker, "sdio-status");
 	if (err)

-- 
2.56.1


