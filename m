Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981D1606A68F
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3dLbMz9s;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdAHNzVv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=; b=3dLbMz9sayQllK
	fpC9m4AG5X64WCfpTLgRQuJyphqsZ8cMCxrIgCMSOCirnxdo6Oh243RO2AQbtmW5gtGcNk8kbUx0K
	9wmGnymBf85jbNIg+oS0lY9/JlqavxqCaVb0LlC7DO1AjU/uA5PIQFsTBuz0zZJ15QBB6kDcuJejq
	aBib/f8DOioftSMBrkaQ/+2k6FAjuyHGz7y8E1R8mOzC0zHgmqbhxFBCOE4P9SNvONkzfTnMAozZi
	TrIPfv0CxomySnFCDw1wO4yu0esv/Uz/92oEyLFgbWvBrNydM545dHQcVgP2WE7JHp67XctPSHWNd
	7Fs1xbRqLX7e/nImbiuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq7-0000000DUmH-15ky;
	Thu, 10 Dec 2026 00:16:51 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq1-0000000DUdF-0Mp0
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:46 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-386c336eab8so486961eec.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861804; x=1797466604; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=AdAHNzVvVzY+Fzdcow1wroe5EWJNJf1/SP6e0VCP0xXB98SMURtro9s23Tk+4YSce0
         rkjKjUraVTCYIW+zmNNMicFbgEJ1pdmpbJjCSy0L/WkQ/Lqi3p4HX/WPDcJo/wTO1IsY
         xDrIVisTkiF3yD2RjiJTMwHnUMKtXH5IKaD0msW6UEs9TJcm+hboD7USbrno12jKsFND
         SrLSCOXf1cTURYBLXjXN/dOVixda1p2dq2aW4jFJvOxoECBDgJLion4Nz4Jg8fg6Ma8H
         hIGZ9Rwcl5P6dzm5d0vFnIZFXSdeB0+vPpnOFOUtgYG3ELb2JU5Hje7w8vJX++yam88v
         oc5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861804; x=1797466604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YtbUHJN2mLZrnU7P09BkqIjXJfoit5tRld8kCzr+Bek=;
        b=ax+nqbttjKKZXVOxsE1/rh2QnQYIhkvDF0DjAEtdymfuos4AuPoa46HL2BvgqVxvoI
         NGkmR+4HIspgLvNL+lgFRZzWHhSbQp00vdd1ZFf3330e5Cice9SeO5/vrlomNtDQzFII
         tm+H1M5UWkpEDC57d/Gn3SF/bRmCD3s2xKQmp5D4gMCm7GA/wjNQQu555QNL+FKlnEXa
         ljpTuh8dQIOSTgvqLl6OQlU7dRB36ixOR4PMrHRqiOJpRbPkl3Xbafjob8UZYbueTe7F
         jKsf/mR4NYaCph9YWaiGU9EJi2nkS1BzXhzSZDi1JhBc/5FlmO5wVg1PLr/3IM2XzIvE
         Y1XQ==
X-Forwarded-Encrypted: i=1; AL+hErFmjnlkF5TrTL/H5NwHhwWfJJzusdYdjlvpjjas9Auk4av5epTEQv8kq/6fQsjFbHhfgFKIv5pkxHNxmnKrHg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHUMY77j5i3KcOWHzjvqRe6oBxur4fPlwitnlTI0+ZBH06k5Gkp
	HCf4Nm8GzAgJnvwxWKnusuR/Zqkyyd3uDkM58CuAYfMlJo3i3bcKsXnqe66kpQ==
X-Gm-Gg: AZFdTZc0PQ+er+7LTuyrdr2CqQnMzQBEsDRDCHdKj6cXQOQ5jFGGVpFRa1hI7A2o4oO
	NF9mFRtSN+CIKXYIlWgfCm7ppoSBuhrBr8PNm353oZ5mpLe5oZxrMcxclT6r/GhgPTRYYl8SzAy
	d+LWT8SA0dDB2h7Dk5qcIRVAFTNgAjOOKqGx6zwENERlvyf2IBn3AbnUl+0Qfk9EcrW5mbKhbMb
	dFkiLKHAHWs2XGLP5EeXCPYqb00jsGq6xr/dnddNxWNaGIZT4X/el92lqJp1RpLL8DlaiNoX4uA
	ey6EWgy20Xe1OdjXxR3uF+Q1xYn8inaY8C/Q3PiOcmSuHlCTNRmXNy/AR1n2VHh+jMbxBnCBpH+
	U83KDXOGUSqf8sKgb2lPFpXL5jLxzQhHL8SWOH9j2oxn+gqofcIOu5FFKv8MC1xZagferH4xCyW
	T6APi6KewdKCEtjiPS5jPLok8mocsd9qkH3iv2kRwqAa9Z83JQKf/E39G6Au2PTZ4xcbsNIL7Mi
	H31QocLIWCGwsH463CSztQTsDICqm+OjqzNzjw23mJ1yRnufUPE2eQpVSz7rlF6SYE2lyNPWGWc
	rBoQUzHTuxW4+kaV5dUPoWROCg3mSnk8rRpvVglY1/Uzgjuz6+4foXqAHTO1bKrS4tAIZUIiaad
	d52pOcURRIUsaFwsrR3BtNBOgeJPRqe4V79cUXWW570WbAIYT68hb8dB9urk3bs1zbOfNL4AgKx
	ca4ZLrbwqpRvLhePybK2o4QtU=
X-Received: by 2002:a05:7301:f30:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-389cc94a3bamr1087891eec.0.1796861803764;
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 3/9] wifi: mt76: mt76x02: don't send rate probes ahead of the queued frames
Date: Wed,  9 Dec 2026 16:16:13 -0800
Message-ID: <20261210001619.110708-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161645_151881_D13BDB9B 
X-CRM114-Status: GOOD (  15.10  )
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

mt76x02 puts frames with a tx status packet id that belong to a block
ack session, in practice the rate control probes, on the management
queue instead of the EDCA queue, so that they aren't aggregated with
other traffic and go out at the probing rate. They then overtake the
frames queued before them, which was meant to be fixed up by the
receiver's reordering.

That only works while a probe overtakes fewer frames than the receiver's
block ack window. At low rates, and in particular on USB with its deep
hardware queues, a probe goes out more than 64 sequence numbers ahead of
the oldest queued frame. The receiver moves its window to the probe and
drops the frames that arrive after it as old, answering their A-MPDUs
with empty block acks while the hardware retries them until it gives
up. TCP sees every one of them as lost.

On an MT7612U AP sending TCP to an Intel AC 3168 at 5 GHz, HT20 MCS 7,
an air capture showed a single frame at a higher MCS (a probe) every
few hundred frames, 80 or so sequence numbers ahead, followed by up to
half of the block acks being empty. The same client got 53 Mbit/s with
no retransmissions from a b43 AP in the same place, and 7-15 Mbit/s with
400-650 retransmissions from the MT7612U, with 0.5 s ping latency under
load.

Keep the probes on the EDCA queue. The TXWI already sets a block ack
window of 0 for them, which stops the hardware from aggregating them,
and their TXWI carries the probing rate either way.

With this, on the same setup:
- HT20 to the Intel client: 38-41 Mbit/s, 0-1 retransmissions, ping
  p95 under load 49-69 ms instead of 270-600 ms
- VHT80 to the Intel client: 124-151 Mbit/s instead of 35-68 Mbit/s,
  ping p95 15-29 ms instead of 300-1100 ms
- HT20 to a b43 client: no retransmissions instead of 300-430
- as a client of an ath11k AP (VHT80): unchanged throughput (255-272
  Mbit/s TCP up), with no retransmissions instead of 60-130

Only the USB variant was tested; mt76x02_tx_prepare_skb() for MT76x2e
and MT76x0e had the same condition and gets the same change.

Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c     | 4 ----
 drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c | 3 +--
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
index 301b43180006..3b40a8ff587a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_txrx.c
@@ -142,7 +142,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	struct ieee80211_hdr *hdr = (struct ieee80211_hdr *)tx_info->skb->data;
 	struct mt76x02_txwi *txwi = txwi_ptr;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	int hdrlen, len, pid, qsel = MT_QSEL_EDCA;
 
 	if (qid == MT_TXQ_PSD && wcid && wcid->idx < 128)
@@ -163,9 +162,6 @@ int mt76x02_tx_prepare_skb(struct mt76_dev *mdev, void *txwi_ptr,
 
 	txwi->pktid = pid;
 
-	if (mt76_is_skb_pktid(pid) && ampdu)
-		qsel = MT_QSEL_MGMT;
-
 	tx_info->info = FIELD_PREP(MT_TXD_INFO_QSEL, qsel) |
 			MT_TXD_INFO_80211;
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a28a8cc1338..a2e54a9abf4e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -69,7 +69,6 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 	struct mt76x02_dev *dev = container_of(mdev, struct mt76x02_dev, mt76);
 	int pid, len = tx_info->skb->len, ep = dev->mphy.q_tx[qid]->ep;
 	struct mt76x02_txwi *txwi;
-	bool ampdu = IEEE80211_SKB_CB(tx_info->skb)->flags & IEEE80211_TX_CTL_AMPDU;
 	enum mt76_qsel qsel;
 	u32 flags;
 	int err;
@@ -91,7 +90,7 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 
 	txwi->pktid = pid;
 
-	if ((mt76_is_skb_pktid(pid) && ampdu) || ep == MT_EP_OUT_HCCA)
+	if (ep == MT_EP_OUT_HCCA)
 		qsel = MT_QSEL_MGMT;
 	else
 		qsel = MT_QSEL_EDCA;
-- 
2.56.1


