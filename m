Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77BF460A6F45
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:51:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VqEDL0ep;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NeNmu3GR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=; b=VqEDL0epeRX636
	yT1voqngNZxybZEyBUvDRBeRzF3ShNNurDY7Ac17JCnjm38tMU/uzXHCazjAYkeHre+YvU+O9c0Xb
	WyRRP+EK5ZMdxVO8kJcdjLOCFVdJhmFIa2/9vwnqfVqYqnM34mmOhPryaTVQqnPvOgXJbqun4GkDe
	iFmzgVu3r1oklwlMhfWiIrHSvXXN7CXOUkR+Rq+jMxOGQLyRRHcJ78bgx97Iv8jHam8ex5iB9Rvy8
	bTwUs+JmLYoNHkSUGegWF+mXSOegIzDhCdaC8gdvzmS5FA4+miHq7LO5OQFaFlftypRhA07eYyl10
	i0HXotg9GHv4asxFj5pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnK-0000000H3Xv-0pKU;
	Fri, 11 Dec 2026 01:51:34 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpnI-0000000H3Wq-3DUh
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:51:33 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38190551625so551415eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953892; x=1797558692; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=;
        b=NeNmu3GR0AoU1T2JJ6YIE4zp65myJSRdGLCR5WBEKHQsUSFjsz3l1hpexUSNcFMYOe
         EkcXy//oOBY8UT8BPFcri9Nnoq6VBGIchUSxWxFDbYMLtx3WHrd8t4g5m+cou6BtBINT
         O02Qp/jJ4quz96LNc7egxr8e17AdfVMCmlKQf0duEv7Q69WY/bAl6dxUdrqIFPSUOnPl
         8GHdNeRfKvzDb5L5IJXPOBi9qRWhgfbBqnO3V86Fq09nfoi/cxsitfLXxU2kJ07Pgm1o
         fR3oANeYO/ma3I11EzsL7fMcjhoa1CxqziijZmCnCtIgNUhltzbed83wETr8i6NXYJQh
         GocQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953892; x=1797558692;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9KFpUQSqVDfDb8FoeEwM9z1y7SOYwglf02pjDvJTe9A=;
        b=tiKAJztNEw4ZUhH/zr4XjpagnwNYOHXzSrNEGKxKFmKZjHvyffuQWlPfJNSGVdFgrn
         YPuokmZC19/WtnbbTjN88jSMicFXV0cRmFU4GOOy6n3ArMqBvSiWkBSlVSRjtkgNoWzt
         YZROQXHX89tK8v7t86zfQxQQCDsgdZu9kAhpmaix/CkkiPailBlOF85+Oh2MVxSmHCwP
         JpR6nWmZAm+AIQqJ6Z5Y57p/0YV2eK3HxOhzdHMG40B2VGieUYfRaqS3FgdJUm9nxUyu
         J1RCym8uhfs5B7kkU+bPM8oOdhJW0G9HslxhbRF/Z2SNdlSe76ba6R/Su8GUaW9tTnD2
         quGw==
X-Forwarded-Encrypted: i=1; AL+hErEEoHm+epyNlBXPtShdZciTOiGj9+pmSt+oo/5XtzsFY9cgj5N5fofk+T5TqNyO6/EClmYupt331kugGo1NXQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFCi3aMdgLjBztMANuwml4r6WPfcNJW+Vvy2V5ie3xgnGhYHAxQ
	MKWVF1kQsU8WV1utLbkTrmJvrgmSdMcLkfthDCZv+f27ZBRvJbME6Gqm
X-Gm-Gg: AZFdTZdXXI90QoI9R6rjRYiSuZQISymCsjgnotLg9BtPW+po8Ae+/+qp4rM2cQz0iuM
	e6puCnecJ2fE3UuOSJD89WafqdBht/Qdt9ek7nMnxbSuoOE4sv6qUK/XQs7F/jk5flTaQe+cAAm
	OVhItu1gwsUED8eZdSja4XotYzfmrwdW7tnteIW1IEkr6yXj3DxcAR4lHlomJc5F8JdzbrdMjqh
	QBUot3Z0Sfvh1jf+Y8sj/rmlmghGDfxVPfgzz8umMwx1FVm7RtZ0WWmtnIAhgznPRjsmssRwugp
	xMTlWrCGIRJTO4+gibKD3g3WTflP4mq4WYN13kvzwHv6zUITq5JGufPpFpQOvwfrcu/i8RspFRe
	oqzu+sY4cL2jMLVSK6bFDBtXDVzWKRdANBZC6I7Ddm16FwnnP6P0nidp3iCwL6rzM7JIBLGZyb5
	GKytjdLatTL+6qmhH8jMzIifCFZNvVgzQXX7JOLudmA5uiJKJCJzbDSzDuWBPM/iqDwi8PwdtFz
	PS9VbA8idTeOu5IsEh6vysYdCbg90jUo+0/M8LKisujf6I+s6CpSiEEd15oDGVGtCLYmRhNaDHY
	Owx6s2CeMoqdlVBLCUhqDHmJw4TMtZJzWlk26j4e9bcx4ikQpiPZkvJeYw==
X-Received: by 2002:a05:7301:4587:b0:386:95e7:8497 with SMTP id 5a478bee46e88-389e368c3d0mr988016eec.28.1796953891969;
        Thu, 10 Dec 2026 17:51:31 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77b8d7bsm400648eec.23.2026.12.10.17.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:51:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH wireless-next 2/2] wifi: mt76: mt7996: track clear-on-read PLE A-MSDU counters per device
Date: Thu, 10 Dec 2026 17:51:20 -0800
Message-ID: <20261211015120.2961638-3-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211015120.2961638-1-yyh94306@gmail.com>
References: <20261211015120.2961638-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_175132_814916_0A7306A2 
X-CRM114-Status: GOOD (  13.91  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

MT_PLE_AMSDU_PACK_MSDU_CNT(0..7) are chip-wide clear-on-read PLE
counters, not per-band MIB registers. Reading them inside
mt7996_mac_update_stats(phy) splits counts arbitrarily across whichever
band polled last and makes per-band tx_stats and ethtool output
misleading.

Accumulate MT_PLE_AMSDU_PACK_MSDU_CNT(0..7) into device-wide u64
counters on struct mt7996_dev via mt7996_mac_update_ple_stats() under
dev->mt76.mutex (polled in mt7996_mac_work(), mt7996_tx_stats_show(),
and mt7996_get_et_stats()), and print a single device-wide Tx MSDU
section in debugfs tx_stats using 64-bit div64_u64() percentage math
against the summed bucket total.

Fixes: 98686cd21624 ("wifi: mt76: mt7996: add driver for MediaTek Wi-Fi 7 (802.11be) devices")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 mt7996/debugfs.c | 31 +++++++++++++++++--------------
 mt7996/mac.c     | 17 +++++++++++------
 mt7996/main.c    |  5 +++--
 mt7996/mt7996.h  |  4 ++++
 4 files changed, 35 insertions(+), 22 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
index 246009dd..915a1f38 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/debugfs.c
@@ -505,7 +505,6 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 {
 	struct mt76_mib_stats *mib = &phy->mib;
 	u64 attempts, success;
-	int i;
 
 	mt7996_mac_update_stats(phy);
 	mt7996_ampdu_stat_read_phy(phy, file);
@@ -524,19 +523,6 @@ mt7996_tx_stats_show_phy(struct seq_file *file, struct mt7996_phy *phy)
 	}
 
 	mt7996_txbf_stat_read_phy(phy, file);
-
-	/* Tx amsdu info */
-	seq_puts(file, "Tx MSDU statistics:\n");
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
-			   i + 1, mib->tx_amsdu[i]);
-		if (mib->tx_amsdu_cnt)
-			seq_printf(file, "(%3llu%%)\n",
-				   div64_u64(mib->tx_amsdu[i] * 100,
-					     mib->tx_amsdu_cnt));
-		else
-			seq_puts(file, "\n");
-	}
 }
 
 static int
@@ -544,6 +530,8 @@ mt7996_tx_stats_show(struct seq_file *file, void *data)
 {
 	struct mt7996_dev *dev = file->private;
 	struct mt7996_phy *phy = &dev->phy;
+	u64 amsdu_cnt = 0;
+	int i;
 
 	mutex_lock(&dev->mt76.mutex);
 
@@ -555,6 +543,21 @@ mt7996_tx_stats_show(struct seq_file *file, void *data)
 	if (phy)
 		mt7996_tx_stats_show_phy(file, phy);
 
+	mt7996_mac_update_ple_stats(dev);
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		amsdu_cnt += dev->tx_amsdu[i];
+
+	seq_puts(file, "Tx MSDU statistics (device-wide):\n");
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++) {
+		seq_printf(file, "AMSDU pack count of %d MSDU in TXD: %8llu ",
+			   i + 1, dev->tx_amsdu[i]);
+		if (amsdu_cnt)
+			seq_printf(file, "(%3llu%%)\n",
+				   div64_u64(dev->tx_amsdu[i] * 100, amsdu_cnt));
+		else
+			seq_puts(file, "\n");
+	}
+
 	mutex_unlock(&dev->mt76.mutex);
 
 	return 0;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
index 73e76e07..bec07f87 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mac.c
@@ -3060,12 +3060,6 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	cnt = mt76_rr(dev, MT_MIB_BSCR17(band_idx));
 	mib->tx_bf_fb_cpl_cnt += cnt;
 
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++) {
-		cnt = mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
-		mib->tx_amsdu[i] += cnt;
-		mib->tx_amsdu_cnt += cnt;
-	}
-
 	/* rts count */
 	cnt = mt76_rr(dev, MT_MIB_BTSCR5(band_idx));
 	mib->rts_cnt += cnt;
@@ -3088,6 +3082,16 @@ void mt7996_mac_update_stats(struct mt7996_phy *phy)
 	}
 }
 
+void mt7996_mac_update_ple_stats(struct mt7996_dev *dev)
+{
+	int i;
+
+	lockdep_assert_held(&dev->mt76.mutex);
+
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		dev->tx_amsdu[i] += mt76_rr(dev, MT_PLE_AMSDU_PACK_MSDU_CNT(i));
+}
+
 void mt7996_mac_sta_rc_work(struct work_struct *work)
 {
 	struct mt7996_dev *dev = container_of(work, struct mt7996_dev, rc_work);
@@ -3155,6 +3159,7 @@ void mt7996_mac_work(struct work_struct *work)
 		mphy->mac_work_count = 0;
 
 		mt7996_mac_update_stats(phy);
+		mt7996_mac_update_ple_stats(phy->dev);
 
 		mt7996_mcu_get_all_sta_info(phy, UNI_ALL_STA_TXRX_RATE);
 		if (mtk_wed_device_active(&phy->dev->mt76.mmio.wed)) {
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/main.c b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
index 3ab9b537..50a408f2 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/main.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/main.c
@@ -3093,6 +3093,7 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 	mutex_lock(&dev->mt76.mutex);
 
 	mt7996_mac_update_stats(phy);
+	mt7996_mac_update_ple_stats(dev);
 
 	data[ei++] = mib->tx_ampdu_cnt;
 	data[ei++] = mib->tx_stop_q_empty_cnt;
@@ -3133,8 +3134,8 @@ void mt7996_get_et_stats(struct ieee80211_hw *hw,
 	data[ei++] = mib->tx_su_acked_mpdu_cnt;
 
 	/* Tx amsdu info (pack-count histogram) */
-	for (i = 0; i < ARRAY_SIZE(mib->tx_amsdu); i++)
-		data[ei++] = mib->tx_amsdu[i];
+	for (i = 0; i < ARRAY_SIZE(dev->tx_amsdu); i++)
+		data[ei++] = dev->tx_amsdu[i];
 
 	/* rx counters */
 	data[ei++] = mib->rx_fifo_full_cnt;
diff --git a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
index b11143fb..538a39e8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
+++ b/drivers/net/wireless/mediatek/mt76/mt7996/mt7996.h
@@ -589,6 +589,9 @@ struct mt7996_dev {
 
 	spinlock_t reg_lock;
 
+	/* protected by dev->mt76.mutex */
+	u64 tx_amsdu[8];
+
 	u8 wtbl_size_group;
 	struct {
 		u8 type:4;
@@ -1022,6 +1025,7 @@ void mt7996_mac_reset_work(struct work_struct *work);
 void mt7996_mac_dump_work(struct work_struct *work);
 void mt7996_mac_sta_rc_work(struct work_struct *work);
 void mt7996_mac_update_stats(struct mt7996_phy *phy);
+void mt7996_mac_update_ple_stats(struct mt7996_dev *dev);
 void mt7996_mac_twt_teardown_flow(struct mt7996_dev *dev,
 				  struct mt7996_vif_link *link,
 				  struct mt7996_sta_link *msta_link,
-- 
2.43.0


