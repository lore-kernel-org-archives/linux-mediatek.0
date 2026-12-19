Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C686606A32F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y3mKZwQN;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mYmqclTL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=; b=Y3mKZwQNREOaHf
	zvB9wKtZjr8s+Ws0YTnXNyMWeg8AuxHf0SVedkuznHcO//monKqNvzAqQUJfzbQihqV8FCQAzNG/t
	eATgZiA2oe6/vg1JaaFX8df2AQ9Xz1pNFIIteMS8TBUlQOFCtNmhOqDOiuTcIdIyR5TnRK4rGtXWc
	+NE+jMxSABp8VgpsNDCXrj8iKQjXzdvds5d43oDA8aSIB3X3scLloYJU2p7RpX2Rf+YzPbEvUmllC
	VA/0c2oqmH/92AmJJXuABcFmojcnzR505RstNO/rH1whq7bN9MSLj45dxl6V8lO50xSzCd3kOElVZ
	pyF0nMTwfu61W91ysAnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1T-000000045n9-0Z83;
	Sat, 19 Dec 2026 05:30:23 +0000
Received: from mail-oo2-x06.google.com ([2607:f8b0:4864:31::6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1E-000000045eO-16dL
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:10 +0000
Received: by mail-oo2-x06.google.com with SMTP id 46e09a7af769-86520115f81so1011062a34.0
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 21:30:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658206; x=1798263006; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=;
        b=mYmqclTLqUDfK+m8TcCVwIqL9u7UMeq1Cd9wFNMY3je1Owhqhh9BQCZ0eciZRMtXCH
         XJU4uvKdEUzZdHsrdsCHRCssKGrimMsWFn5qqrdwMLNc/CW0OgrRkjocNvRrjgPpalNG
         2EZcUL0fOTtH3I6L42QtEp8bXKFVktY6/Px1WPUkwIMgJfxkDwEMT4cz5zq9tYtyP5XJ
         TvAMqfdlRasLJSsi/mZ5XatEcGeDA41hgeH3zBSp15XhScEVTNwbzuhxxio8cwzwUBtj
         i+qBfZyqeOaj/OPOv39ED+8J/2/lWJhrYcZdAKNHmwZYEYnMAegx+XOmFLX+jq4MOPTq
         IM2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658206; x=1798263006;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gAyjZ+0I1EPFEqrYObXiFVXG9nH2V9DbSsqvu5kKxI=;
        b=i1L+C2mb4oFnxaY1GC5Zl879JHCPBNHRpI4VhF/nUfWxaEImxDYAbcVtfTdusR0lxL
         DU0RaIEQwVYYyECra9/fOuwWchUb9IMLZ/25ybTC1uFZBgxDi/2ovHqLwI9kv5ZRw2zD
         +b3gDg0EWsWWYT+GU95ZrMFy5vpf3AdO738T9ZFCA1igAxWUXEG5r5iUn7tbZKGkdBbQ
         KO+qRhFrNqBNMotwu8aGd27qjesjsyK2gStuQsAQOf5IQgv/E1IAJX/TJf5vQagIDWs6
         +yfiGnTarNjMXfEmWnA2ydk/gs/o9oihzJ/64RP8Vo/gDwR1fI9lupSi2fEAou7jfDwJ
         nlGg==
X-Forwarded-Encrypted: i=1; AL+hErGI00UnqFzhuXzGeX738uXzpbBCiHtupyy0fxcM0xD8kPDTKMn/CqYVbiFEosCCnwvKssq7gT3/VidMf6xFEg==@lists.infradead.org
X-Gm-Message-State: AB4q+uERzbwNkU1ElcS+8yBfkr3Hx3J8cy738x6pfLYAiZUnmQ+QYtGl
	mVG5vU3LvnXw/fmsIzQMsoZcyHTXPzss10+++YCuseUoLr5mnXRi/Lwo
X-Gm-Gg: AZFdTZe/OyH7e/+SCpK49NT2oe2c2ABlhdHtbk7eXtjRX8hWc+cm99MGgIHhppH4BNC
	27ifrvh9NNVzvObo3F8dJEhD+BsOF8uEo4A61l3Y6M34d3vsnxvRR6ltdwpL4t9wj1PMl92Kq0A
	toO0URa+SWr5FpVALy+eG1+gtrVE+vx+CgYTc5dNMygFxcvQPLn3Bd7Tgov0X06oiOpKOirBK1Y
	6whHPg781sWMO/UKa5poBJmzHYTP/7gwSKw3pcJsbnAw5dOz2aoMQNNQJykgAtXOpVzDj0n/m8I
	eGT+djCCudGhd0MPHgRmqmjiJZTUkX9VU8t+338gWo6zB0yQn2tQBIm9H0OszPbzMAHU9lRyf5X
	kgLuiwaLHTp3lwhYTOC69UVVazocqpRgaXnWOA9RBcvhU3419CESDxM35kc5fFeKmLLJ8Q+68y7
	I2MUA0mACzkd5QPf0YEqgWtIOceOgw67W1HicQYbLwyRdIw+nmV6qmkyG0YpfdwxDwPgzVv5mBE
	j3B8Cf3YN05/ZqdDDaFI2tSuu32hbfQplRjQRQ6mZ1AqCpGX3cK1iBV8h0y1S38dfCNPyFQxID4
	2/waxrrj+wKxjdHJQIGO8oukvBRpWrgLwmhB9EkjnMRt+A==
X-Received: by 2002:a05:6820:c5cc:20b0:727:4d08:b9ad with SMTP id 006d021491bc7-72ec8b3d6f0mr251927eaf.48.1797658206414;
        Fri, 18 Dec 2026 21:30:06 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:05 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:57 -0600
Subject: [PATCH 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1702;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=DBnAckqYfEA5JIFHj1BdKSB4MDWaRk5s5gkkfxgQ9yY=;
 b=RhiWT8xZUn1zSyyuGawSQevYM21H1lOWxfh1g1ROFX8AyE6LOXLvI9oreOEv5TIYtAoGjE+bo
 fFBtPgYDkD0DrVcyBlRyusvHVnzzgrEY6/qzvN4pCpO95TBJUu7stS3
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213008_472994_8BA9BA7C 
X-CRM114-Status: GOOD (  10.01  )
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

mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
mt7663s in __wake_up(). Initialize it in mt76s_init() instead.

Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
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


