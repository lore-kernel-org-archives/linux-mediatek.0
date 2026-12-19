Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51296606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJf1I83R;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wu9S8XB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=; b=lJf1I83RDFIFdB
	N/gJe7wgxw9qU0QMUECkG6/OwcsgG4aywy+jLeGXPJCYryKXYFnqCifRCO3F8dwPCSncyyDkRL7cQ
	frPaRnGU3Lc1EE4hrhKj/SVG+d82kgbQmPsI59YrpvWVarZJD43STYjwdJVYVGPFF7EuK6UOQRBug
	P1LIaXJXGNypUVLHtPHMlBw3EMndtQEH+bi+czSobQ+WIhaxm7EOjAn5MRCn9hX8KzxfjtmqpaN0/
	J2pRoe4BIIOKGAlZ8oS+NAkAHGdkg5eeefFoljnj3parPJy5St29XDArb1+5Jj1z619KBrLMuynYL
	E26/psY4BSTtmOmN8h0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1u-000000045yP-2Dq4;
	Sat, 19 Dec 2026 05:30:54 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1K-000000045iQ-1MN0
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:17 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so863503eaf.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 21:30:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658213; x=1798263013; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=0wu9S8XBTtf3+lHlFjb29jecllhOLxjEWKDKU971jsmkAm9uHRTTeAQJzsNLiOEmqQ
         dAy1Z+v78YoVLSWTwfDABQiE2yH8SVkFyXNtyf0cnwTPoJmO39c+QxGAmkBaa/LwKQti
         V7kAhLISRVSPE2uY7aL3iS3OKumrRvTPBEwi1CXbytTkqsYLymlxVkaR6MLoCCLjLGJe
         SgJ3S17nIE9XtgXK+8UwqNRMF2ZTrJqhNxxTICEj7r3XCxUnbFohdz9kim1VkI6MoGhE
         tL17jzIaYhcQ2bcjYutovd/b5CEoIQ3J9pD0nSTBbU8kJD+DtZ+4UVFT8DOwuuNVyh5b
         j5/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658213; x=1798263013;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95m+XULWvYVdHT7N+NKxegyKiGGgMcgI26U4qmGyvgY=;
        b=pDk3ZbRthDMD/TU1M0sVn8GOIMGTPSVmjzhS8EvdAa0JAorEjOZKkM9oJXDQC30y4j
         hIoEcMHFqBpMlDHUmdF0fkPkBHhT/ykVDHypAggJ7vs013xuUrD75E1JsS3PXNNHaCFo
         x2KIhrf4L4SWAo4smPX/nbnYQIZ1vhIJc/z1WxigsliLKNq98wvH1KHICCNs1/q4ys1y
         ulv+ZoMlvyG/WhMogoui2OLos/csoyO5ibK+xsuHtyy28tqIdUzUkGaH5pGUwkSKqye0
         4yI71olTm1WY69OpOFJZSm/hDRy2MyGw5vvteKNcZtFDXp/yP6XQuejk2rwdFMFzFItR
         Ef7g==
X-Forwarded-Encrypted: i=1; AL+hErFJixAi48X02lp5X9/lAfl0iFN92YKkezP+6VVoE10dB4ITwmth0bzZX66tqLBg8/16TTEN2W/w5k+igzSlfg==@lists.infradead.org
X-Gm-Message-State: AB4q+uEWHJ43Uv1C6A95kwrT+v2A1iJrAf4ZUzQHfpt5lJvKBy6VYDZv
	3DmlHxhCRGXrzHvxqDl+dWMNmXZ+wfuWgvHeZGdV0rvWoHL/A0TJb5I8
X-Gm-Gg: AZFdTZfmAqsy3mlDp+PS+hwxTTOAr+Qs5fcF93oprUMnmCCaqpDVl209RH+KyZI0f7h
	dDzxW3miRjZtMVrwQbdH5DmriGAIeSkB/lWQwgVZjiZeNE5EcODlpWG0qrL+EtHiBZly5rs+Cxv
	rKLZEnXr3I/rfPENPpaVwYYqDo/S1H+oy+NLhNJu2F2FG21sMO7GqRfbtUDNjCtgh5EKEsknK9D
	+eMSYY27Mh+ayTXewKBSWWwxxd63H1zXyKyxkU+FkkWX8lyfBglAh6qAr26VHAyIZlGVjZWU2wj
	l+2BzkKBKnPc6qH9ug26bDaFw+ZlHJkcU5sgeuWyc3/M/g1nqnwA5G6RWMlvpCUnajJRMP/r8kM
	vFS9NePZ6YG7zdFOoyQbrGZEFXB9J0Q/RGbYhjXQcdXU4fEquJtYQ3rEfy6N2+OStFPll8l0Hvh
	uJ6yX+/kcQW1Rbatepe/vIDmvV943LdGrOCp1ebnzt6EwFBOtiUiHj0QI1uxiVgO8WAmiDH9cc6
	NVUwqavdoSQ1X4zrZn0567sssNAagmwe8e2zElegwxLM9+o9QTy9C5QqR109E68YWL37FqUchUm
	7g2UeiVOFLSp/MSxTqdn6zbC5OBtVdtH4evURtwjYqisQw==
X-Received: by 2002:a05:6820:2d09:b0:72f:5928:e2fa with SMTP id 006d021491bc7-72f59291b7fmr115849eaf.38.1797658213550;
        Fri, 18 Dec 2026 21:30:13 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:12 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:30:00 -0600
Subject: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=1108;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=/eVtvAwUgb6Xu2GtiCHb0vlhhrfbh+GzShuPgxUXVIA=;
 b=M5KnmTnvrXndZCZzfhTaDnh/64/Qo8ZDIMTIVuQbsiKl2FlrFw1zt4JlbRKMZMgmzEOy3ZCsl
 dKELO4RDjKJB9Bqclu/f0hd6qRK67ae5ZSzms8GbkCCUCjDqEWV/sNA
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213014_407567_7FBC6BDD 
X-CRM114-Status: UNSURE (   8.36  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 3b40c4be089b..1423d00b1fdb 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mt76_worker_enable(&mdev->mt76.tx_worker);

-- 
2.56.1


