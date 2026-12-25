Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9D8606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 02:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I+a6NRYh;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hi+Zsk8Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=; b=I+a6NRYhxhAzXIMx7eNZrPctkC
	PbtyLgOy/kqSij6WIOkW4ro0bQEoY04ZT9iL3j2YiXOKtodZHhpCMz1VQCdKHAhwCUMXn6dpPvgg5
	4eVHW6x2lbN8Wd/q0bKqgU/ED7X/Xs4siVy+vNAkFk+zBqh7fl2nrfaMkn8Vxk4/pmbK2M2CjJg4y
	cX5zWU9Ap0NzChFWG6KEz+ZRR/qoLKiKrRCJczyujS230yvgSWydpT14b7ioV6M751DxE41E7TOZv
	88RgQDfEN7T7ATR9lrQBN16TkJPLzce7CvdZsZ0P48HmBFum9GfIfCAUvFaM0TqMQ6X1avb3JkvxW
	e8vfDE+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv9y-0000000FuYO-3tag;
	Fri, 25 Dec 2026 02:35:58 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv9w-0000000FuXk-3XxT
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 02:35:58 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-38ab8092b33so5206134eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 18:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798166156; x=1798770956; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=Hi+Zsk8ZQ4jC3dLLqZTjebvJCAAQxjgwQ6b5oEYWtVqsWONRcnpEfc3RJ8nf6XhxhM
         J/Ty+0GhBc0SXaB6BI7JAdHoSQ4Bp337przbh9tHkfsDoGFRnoaRqI5nax5XfjfUbTfj
         PLKiuMgyPwV8iSeuO03pssQxn1Ebq6Sb9Bkca6g1fxjOAT0olNKvAQq2KYraiZaAd+EL
         9Gtl3Ra70s92EhJHCMZf5/UN6EwZYIHaFcB2R721Ra8o6SSK0AT9rJhJrYRf9rMFZmwN
         7GdxE8V0Ege81JsYPfWaBbJE+IeHzmJSBduAPXKTFNTerVw97ux8FFnjXao/lBPDkXhu
         2ipQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798166156; x=1798770956;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E93lkHn5AIivabH5o49N5gbXfHQFpNRdd0lUAW34DCE=;
        b=PamC6OtvardFeuANtCAZwJdU94rrkUfIEbm5Bvrq7G+JGEONKbb/4gvT18ZzAIYNHM
         2PHfLPIpVktgV8nSBpKISFjjcN0+STiMvXnfS4+Iuc4X1nAipA3Kxzms6CGw9XcoEdXn
         OOmC7NvCGnolVYuSNIEj37997qsojFuwv8fG+MpxXrP6EtLyAlQqDhG+MAHZqqvbRIwv
         p8BgW/dDMoCM2aQTLRAvZAL1rCuTz8radxiJ12mUsTPN0r6tHBBlQOouNTc8H9In62b3
         gvMK1JxvV9EXPhIcPs16mfSrh2K5na/OuNGsR0E4uCd0gjExSzjzzota7NS6dTW3pfKA
         kSsQ==
X-Forwarded-Encrypted: i=1; AL+hErHYhRlvrUraITPXt+AZc2I/Ep07A+KxTP9l4TL/anyNCFlcvhrIqdhm4jQFo1jEf4B9BZEvRKWldXm8ndbLYg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHIpB40Xlas6GvxzHpoccv/kbioLQMtl2hwbvfo6S3NeyY1REQy
	hXRzdqZwjZLuXvViMGpLB04l+PqO3JIY8ssfoiNN4UJtjJr7enG2B/w+
X-Gm-Gg: AZFdTZdt07meurj6tLNk8r2q+ocrkDbUc+tgxCHvf4Jb3z8DBxAH+eukk1BizdSRVGB
	BPssdwUvE8Dt/dt81PGLWLXIivXTUim1RUnbHQMb+8HRd2biNtGJy9NQQyDjgRQseWiKYFgPcSW
	mhuPOL87MSF8KdGNfrqBXz23rqzAMBL/UfKpwAJqiTC+t/4i1ktE+MdKE9Y/5f9l5C1nsl33rxJ
	IEZOMWWdizf1jAVYu/+CR2DyqR7DmdKytZ+bIWKGfr2GB0XAP0a4xQngLMur9HgYzmNvO/6GHhA
	kPLjKjyDWkotvvUjD6TMHv/+dJ2UACyfCWkoAcIQCE5NPiJz3eIiDThUGiioNVfHdYd2cDHkgcq
	VkgzNvzjQH9kDfEAZb2WkO5ZH2PXU3ODNW3apheSQrldk06ED3Rxz/CSMCEj2mgsu0TZFd5rAnl
	chHMjUbS18gC5yvax3zvBlRa9RfLqfD3TROSsktsOEROlkfnvoQ+WlaNomjLzX3JGxudE25dY2t
	yR/G4e7O3rwdNeB+nogBieOrdw2E5UteOZ7kudJkEZyqN3VKzWmJPYjLJBLGvQgJQ/p3N/xebdz
	gt709XLTcRIyx4xVZB6VfpQHUePaL9+ZTkTYw59HcVrRDGP/svLUd4efatlXJ9JFqrRWi30krgk
	ydZcvx7pZqzLlxkC0PQuWlGPZSbWvsSH6TsjSemUF4BvtGgeLJ0x5D5jI
X-Received: by 2002:a05:7300:2148:b0:38d:1c2:d945 with SMTP id 5a478bee46e88-38d01c2dae6mr13476081eec.17.1798166155658;
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
Received: from Gris-Laptop.cdoffice.cucloud.cn ([112.193.201.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm52647896c88.9.2026.12.24.18.35.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:35:55 -0800 (PST)
From: Gris Ge <cnfourt@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Gris Ge <cnfourt@gmail.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	JB Tsai <jb.tsai@mediatek.com>,
	Quan Zhou <quan.zhou@mediatek.com>,
	Charlie-cy Wu <charlie-cy.wu@mediatek.corp-partner.google.com>,
	Mark Anthony Agarro <markanthonyagarro@gmail.com>,
	Leon Yen <leon.yen@mediatek.com>,
	Ming Yen Hsieh <mingyen.hsieh@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
Date: Fri, 25 Dec 2026 10:35:28 +0800
Message-ID: <20261225023530.75263-1-cnfourt@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_183556_894355_B5A7E003 
X-CRM114-Status: GOOD (  13.35  )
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

`mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
`mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
without holding that mutex. The worker therefore races with a concurrent
teardown: mac80211 frees the reserved channel context (calling
`drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
worker, so it can use a context that was just cleared and freed.

`mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
wiphy mutex; the worker is not.

Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
Keep a local pointer so the context can neither become NULL nor be freed
while it is being used.

`mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
back to the current phy chandef, so this race does not always crash, but
it can still dereference a freed context and silently program the wrong
channel.

Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
Cc: stable@vger.kernel.org # 6.14+
Signed-off-by: Gris Ge <cnfourt@gmail.com>
---
Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/

 drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
index 9b13e9c25cf3..6a575a2763f0 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
@@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	dev->new_ctx = ctx;
+	mutex_unlock(&dev->mt76.mutex);
+
 	return 0;
 }
 
@@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
 {
 	struct mt792x_dev *dev = mt792x_hw_dev(hw);
 
+	mutex_lock(&dev->mt76.mutex);
 	if (dev->new_ctx == ctx)
 		dev->new_ctx = NULL;
+	mutex_unlock(&dev->mt76.mutex);
 }
 
 static void
@@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
 
 void mt7921_csa_work(struct work_struct *work)
 {
+	struct ieee80211_chanctx_conf *ctx;
 	struct mt792x_vif *mvif;
 	struct mt792x_dev *dev;
 	struct ieee80211_vif *vif;
@@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
 	vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
 
 	mt792x_mutex_acquire(dev);
+	ctx = dev->new_ctx;
+	if (!ctx) {
+		mt792x_mutex_release(dev);
+		return;
+	}
+
 	ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
-					    dev->new_ctx);
+					    ctx);
 	mt792x_mutex_release(dev);
 
 	ieee80211_chswitch_done(vif, !ret, 0);
-- 
2.98.0


