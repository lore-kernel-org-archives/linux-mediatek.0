Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6949F606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzbcG2DE;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CvJ22ml8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=; b=xzbcG2DE/MYJMT
	Pj6wTblLuvjS0hf67jM6bN1uRAhKvnkkG/DH1xJx+afG8eq3WJjVjFUnYwIVFOuXNkWGpjd0odRct
	tCkVUVDpScNBm4gmQqP0Is0RsZkg4dgn1mRtr+StCVAt5XHnnwGzSVZTVJrOYm9mzoQ+uN9QMUYC8
	meb8QO/I982x4QTUHFbyLg6v4VjF/Kr9ZMLxkpoCvkD5oUHGwLYDjez2zN8IOgKXjGRV+6CY4Jocc
	Of/Rec6SglyFKViptpdHvU3Yr9Hr+d8Al2LJ0MfZoVoegc7tTtcOvyyyB5WZAC9Wi8l+Tye9j0xNC
	5fIi2lv7lO0xzI5ZEC5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9L-00000002Vng-3ohr;
	Sat, 12 Dec 2026 04:55:59 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF98-00000002VZc-0VDe
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:47 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f1a4443407so7184565ad.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051345; x=1797656145; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=CvJ22ml8EsgF8eACixaZXDNXgDjAhY63rYeAEhurtILiZveUJauTnXes/taXh/kULu
         0dse830yWeBEj5PrJBfwjHPyfsklBKP510NAWhFHeJQDHvjG0Y1xKc0rndtDk9h+Rq5q
         9d7GWVUxlkiE9KBoAUt25AkztiJlRDUagxPpNObAi9B2FdUYMs7SdjoOMEuSN+SYtzES
         +4Q6qyJnfCJZmp44OXITefkJqf59SNEh0C5gqQFn1dzuMDE1yl7u3UdOAdwajVSbRUVK
         Fmkq6hVXCD2689r0O4xCRsQhxEFHtokHd+zqgUTzC8+8pnYTIAsA41AHxb4CKWQ4DVjU
         yY1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051345; x=1797656145;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IarYw9WhX6r2vhjBLm3Y2xWJ/ipNh2O7mc50mujokwo=;
        b=O1QqZ7smf/52PhuCp5G89lCRLEcGaiJBM/GvWaEHVj2bcFLIzANUwY0iJQ84D2Qi+/
         Z0veyC86abJOqQy8v9gu83J5x8l9WE5UHDfSRG6zXo//Vqx3IXHjYkv0Mppn2dUQ4J8J
         +cmECbseUV/H4yLQXtCJh3IOUemRteUBN+Vo0xEmq51B1zNmgX1t/gwOi9ZkKmrrOtgm
         KdIepGCjD/HrUIcdMevbh+CbOPVsYL4csVz9YAa0qWs1yjkytxzMAmQhF5n5OonVS/a7
         y6KPRyeZlVwgmtmRyu6FUu/tyfbxkMbRHxkkzztZF6ebqZt5lBzDalGWKYEBMoF3Gnvl
         d0aw==
X-Forwarded-Encrypted: i=1; AL+hErHDaJQFWcSMzwFb9VgBcJ7kDghcKdS0ThkncNbVuSWse58Ktx+q4zoJtFvuqPBTjjkEfXeX4M0GV+pVUQO+Qw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9uG7Y0tH6LqMuyW58uGX0fVJRZpnquZAz3U8LPEom+oFcMDWr8
	p7xD6GtgLMj3txOTxuI5A+MYWP5SqBtPX84Ty5gLNjUeHdWPZd42Piqi
X-Gm-Gg: AZFdTZf1p5DgZuKkwl26cZ3TM1f8Fjrm9LkT93zhbnxE1VkQ8gJLS2NyTWzzE14nVZ7
	PyxETMdFFyz86aoJSB0f+L6zJv/wc3jJNMwMp7XJWvyGfWMAk/kWVkFkAThvDRot9iGYRA9rZ2q
	ThynwgxYfdDcO8WIXzpsbhU+OL8pJN3khF3F7aMGKY6WKN3nua6olrsGnXSYHfEeDEJq2h/FEHu
	mPkr3zIAf0M3C5I83ixJwntItRQKcD2XLMj8Xra0tmI77fSxKO+98wPHlmA3hi14jH+bFHZMZm4
	LsQbhzSywxwLNH5wfXKoB9wuAcOLpR3w0bgv61UseJI3ZHidwhWaW/B5kznPrks06Zo5mlNNJFw
	MpAgL5f0MmLdpAnntcsjyVgleF9K4Brzgn381cz58sJACmqM02RHRe4tsb5OesymWJ/lYMrkd7s
	DgC7kSJsi2Ey6NGEMo4mv+713cl68GciyIof4LF6QmzTcbxxU+i/EhxPsXgTMhvabMRkCzOJrnt
	TS3fJEG4Bt/nhTn1lV0bnwtyrwUxDeWnIlc1qwVkJAQ0/JuDRoAzhvoxnyH6FverOnicsb1YNNZ
	ZEH+EZOfRRQzU03JUqmYpy6BM5tNt/Xr/oZi5Y/hgXsLvRsm0SRIxjNWu3l7lqJPmxgxF7QczzO
	3e7kcsl78Bcv56LsduXl178mBy5bUUvFULMUJG3uYgayLKHyTP2F390PX8BuQ5m0Z+eBn5lIPFU
	U5wD3a2wCoZMkP37sAKqi8EaE0j9K0OqMW9BwlV6ferrKaChjY4Jn4Lpfp5rQA5mDZEJOlRqrMj
	ve6K15g
X-Received: by 2002:a17:902:cf42:b0:2f3:c6cb:2484 with SMTP id d9443c01a7336-2f4a92cf77fmr67465ad.27.1797051345166;
        Fri, 11 Dec 2026 20:55:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:44 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 07/10] wifi: mt76: mt76x2u: don't calibrate the channel being scanned
Date: Fri, 11 Dec 2026 20:55:24 -0800
Message-ID: <20261212045527.1437149-8-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205546_341371_ED9A5D9E 
X-CRM114-Status: GOOD (  18.19  )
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

mt76x2u_phy_set_channel() clears channel_cal_done and skips the channel
calibration while scanning. The calibration work runs every second
regardless, finds channel_cal_done clear and calibrates the scan
channel: it stops the MAC with mt76x2u_mac_stop() and runs the MCU
calibrations, about 1.15 s on an MT7612U, on a channel that the scan
leaves again shortly after. A single-channel off-channel scan took 2.8 s
instead of 1.5 s because of it. mt76x2u_set_channel() used to cancel the
work on every channel change, until commit f4fdd7716290 ("wifi: mt76:
partially move channel change code to core") moved the channel change
to the core.

Cancel the calibration work when a scan starts, waiting for a run that
has already started, and skip it while scanning, without queueing it
again: mt76x2u_phy_set_channel() queues it on every channel change.
mt76x02_sw_scan_complete() queues it to run at once when the scan is
done, which does nothing while the work is still pending, so a pending
run left over from before the scan would also have delayed the
calibration of the operating channel by up to a second.

With this, a single-channel off-channel scan takes 0.77 s, and the
calibration work runs right after mt76x02_sw_scan_complete() (traced on
an MT7612U).

Fixes: f4fdd7716290 ("wifi: mt76: partially move channel change code to core")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../wireless/mediatek/mt76/mt76x2/usb_main.c   | 18 +++++++++++++++++-
 .../wireless/mediatek/mt76/mt76x2/usb_phy.c    | 10 ++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
index 57550ab3b7da..cb5653021972 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_main.c
@@ -89,6 +89,22 @@ mt76x2u_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 	return err;
 }
 
+static void
+mt76x2u_sw_scan(struct ieee80211_hw *hw, struct ieee80211_vif *vif,
+		const u8 *mac)
+{
+	struct mt76x02_dev *dev = hw->priv;
+
+	mt76_sw_scan(hw, vif, mac);
+
+	/* Calibration stops the MAC for over a second, so it must not run
+	 * on the channels being scanned. Wait for a run that has already
+	 * started, and drop a pending one: mt76x02_sw_scan_complete()
+	 * queues it again, and that is a no-op while it is still pending.
+	 */
+	cancel_delayed_work_sync(&dev->cal_work);
+}
+
 const struct ieee80211_ops mt76x2u_ops = {
 	.add_chanctx = ieee80211_emulate_add_chanctx,
 	.remove_chanctx = ieee80211_emulate_remove_chanctx,
@@ -108,7 +124,7 @@ const struct ieee80211_ops mt76x2u_ops = {
 	.bss_info_changed = mt76x02_bss_info_changed,
 	.configure_filter = mt76x02_configure_filter,
 	.conf_tx = mt76x02_conf_tx,
-	.sw_scan_start = mt76_sw_scan,
+	.sw_scan_start = mt76x2u_sw_scan,
 	.sw_scan_complete = mt76x02_sw_scan_complete,
 	.sta_rate_tbl_update = mt76x02_sta_rate_tbl_update,
 	.get_txpower = mt76_get_txpower,
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
index b63dd7f3ee80..6a70f7575172 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_phy.c
@@ -45,6 +45,16 @@ void mt76x2u_phy_calibrate(struct work_struct *work)
 
 	dev = container_of(work, struct mt76x02_dev, cal_work.work);
 
+	/* Don't calibrate the channel being scanned: it is left again
+	 * shortly, and the calibration stops the MAC for over a second.
+	 * Don't queue the work again either, or the immediate run that
+	 * mt76x02_sw_scan_complete() queues would wait for it.
+	 * mt76x2u_sw_scan() cancels the work when a scan starts, but
+	 * mt76x2u_phy_set_channel() queues it again for every channel.
+	 */
+	if (test_bit(MT76_SCANNING, &dev->mphy.state))
+		return;
+
 	mutex_lock(&dev->mt76.mutex);
 
 	mt76x2u_phy_channel_calibrate(dev, false);
-- 
2.56.1


