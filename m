Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E1860A2611
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 00:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LxhX61p0;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KMS5ZbEU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=; b=LxhX61p0FvrTaQ
	Ut8qrRjBwjTuSZxQ2DLe0tpKROFfAzRVTn2bkCjIE4ANmxXwzgxyLiJYSK/QoZVTlhoKkqBTxZwXx
	wJhpMx3CHM9ZGrm0jNGR0x3VjC68rIRKll0COWiPxghfNQX4YGZhxUq/PJFOJ7GrV7guSl/vFWSLT
	d35Ic1jR8Mbfqr4ITpmy3XAmKQzjaZPslPcd+M9CFboknnXPxZ0ozzOHFNcPtxKdsgqtFHtvxgQ5f
	/mNanVnHHgVSHxITRUWNuSBg5BAzwmfdVbEOY7vD1Tw18jljf1/HADIzzrk8RmiAQDuc3k41yEJKf
	0zj9YYyWBjBq8fvGubLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq9-0000000DUps-3TF3;
	Thu, 10 Dec 2026 00:16:53 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbRq2-0000000DUep-0wVZ
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 00:16:48 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38747f42472so2467563eec.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 16:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861805; x=1797466605; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=KMS5ZbEU4akISY3+Nzz/mPkKvM0V0nC22UouyiMbbI8ovM9QZ/HN4QAHx+WP1dq36V
         /N5MXISUpu52LDQLKN9D6hOzkiS+KgVr9FfuO6c0T6WOCpJGQbVHa9vSzI+4P1NBBkvk
         tscpJzfQFXUbUUxuG1BhPielBsdCrZzpXwh8xSyQx4K4latrM18ppgFM8FuqNOg+gE9j
         13cQlmf53hdwHZbWC4k8v6NLckHNq7zyNOP71kiZPoj3uzQ++Yx4wtR4WB9VPLqIxsCE
         iLmnVx8TN1uKEU3Jcemb9h7zhAHHy8zxDJKn849Angql7l4kqOsxnW8wLGKO07xcvRNj
         XOVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861805; x=1797466605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoctgUNN4o2oC5iEmcIym2mjQ6E8km2j4F0uJyE2GCQ=;
        b=wiS8KsF+JcNE/oncNlLSMaBwVDD2kKWpuVbfqJ5tq/GGXuyOdfhMg3vPRz/2gv27Xj
         BTIKVsHVF4CdtVMU1OOOtcz3Yl4tax6P8w4EglKLx4yFG6X6ubdvWWHURaL40fNN+Tfy
         6CjaUT0fX4ne0krKqg0ntbJFGeA3898npFMG79BSxyOIKsyUcB+rlLoJDZ9xvV3z6m61
         SMPaERCK65VrpLuzyT79Sqe0sDFTBMGWEknpj074rVRn/0R76ARXCL4NIv4wzDdXA4zL
         sxcdOKseR1k93sjhPQSs1f3Y+XAqHPOpfk8cSyl8RtvC3DwzAs0V086esPq7iyyyt8PT
         2IcA==
X-Forwarded-Encrypted: i=1; AL+hErHp7lHFvECjfs/DNQswE8TYNEiSz+zIo0dNHOKu0acJzZXK0twDJbzxBiJBUjWhzfSXLd4+Rk0ebrYQ9siXtA==@lists.infradead.org
X-Gm-Message-State: AB4q+uHXvCvee/POyBgqSlGuFSHNny3ue5nJ0a/UzOY/lFopv9TRiMPW
	JEw/6lQegznaW6yrnkA9IQKb9wTrK34r3TO9T58wiL2OGvS9mRvLcz5u
X-Gm-Gg: AZFdTZdWgqRW/fj04YYZ4s2qIg2N6MRWbg1nJsnxSb2OAY9VQswv04H9mmNwHA4Yrru
	dvDU+gVBCqQNOav0mz6HOjmE4PTxBcq8KVBqED0YxDaaAzE1YI8Ib97Fw52MZIe5Y51Gg5iRlJl
	f4aagr8MyAxgCMxeeDYBdVOU/cG9avfpttzGSj2g5m6PB6oM1KxD+NPYIRIKreShUD9bk40zG1g
	hL5iPhdaa6xZDBe8e09Sn9fqYOJc66QirZoRbdJwxTmMa0wJVffWa6Y+OVOSDJV7WYAqzU5Omgr
	etoxh7kxbeioMneIn8CvXfZJkr+OaD7JMBFJzFT6KRRRTptWW517yLudwzOfbgozNPhLyUrB2j/
	F0lMKGhLO/NhIbYGb0YjZWqnd6OKyksIFO4u1eDTmGqzA/6Bg2lUKbDvAOTy2oMR5ur2dj7jbwn
	dUDIw+a+xT4IQhFE0lStXEb4i9VLIb4VWwIuP19LWahaTE0TXUpEyXFb51rva3qtMi9hsmh9j7d
	+ZvQU61ySPy6J+q7wvDWmJ9w2HVYghl7Rk7w0HRUaHmROH7uZI/+xCvitKny5FlGK7z6LteOa8R
	22+YAtsD54JsHWFa6pEH79aNhgshnSXw6ho4GgNN4pw5hZ1GL5/SSwReoxJpz+OS7eNjfjuLNZu
	pREgjb7ybGsSO7OOhFEi9o9bH67Sy6hOaXJCXuSOSKWzgRVs9rG5MM8OsCkvgSy+5717V7NyB6A
	a+C8FylMs1HHqTV/UX8yYLs7I=
X-Received: by 2002:a05:7300:6d2c:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389bc22a2bfmr5777834eec.5.1796861805095;
        Wed, 09 Dec 2026 16:16:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:44 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 4/9] wifi: mt76: mt76x02u: stop USB register access after bus hang
Date: Wed,  9 Dec 2026 16:16:14 -0800
Message-ID: <20261210001619.110708-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_161646_298316_A9B29A66 
X-CRM114-Status: GOOD (  19.36  )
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

When an MT7612U stops answering control requests, mt76x2u keeps issuing
them. Each register access then fails only after MT_VEND_REQ_MAX_RETRY
tries of MT_VEND_REQ_TOUT_MS, about 4 seconds, and the driver never
gives up on the device:

  mt76x2u 2-5.2:1.0: vendor request req:07 off:1718 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1798 failed:-110
  mt76x2u 2-5.2:1.0: vendor request req:07 off:1134 failed:-110
  [... one every ~4 s for as long as the system stays up]

The periodic work keeps the device mutex busy with these accesses, so
the disconnect that follows blocks in mt76x02_ampdu_action() while it
holds the wiphy lock:

  INFO: task kworker/u129:39:9567 blocked for more than 122 seconds.
   mt76x02_ampdu_action+0x74/0x1f0 [mt76x02_lib]
   drv_ampdu_action+0xba/0x180 [mac80211]
   __ieee80211_stop_rx_ba_session+0xc7/0x1a0 [mac80211]
   __sta_info_destroy_part1+0x59/0x580 [mac80211]
   __sta_info_flush+0x134/0x270 [mac80211]
   ieee80211_set_disassoc+0x801/0x8f0 [mac80211]
   ieee80211_sta_connection_lost+0x5b/0xe0 [mac80211]
   cfg80211_wiphy_work+0xce/0x1c0 [cfg80211]

Every nl80211 request for the wiphy then hangs too (iw, wpa_supplicant,
NetworkManager), and the desktop locks up until a reboot.

mt76u already has a way out: when a driver sets usb.ctrl_timeout, the
first request that times out on every retry marks the bus hung, and
later requests fail with -EIO at once. Only mt792x sets it so far, since
commit e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after
bus hang"). Set it for mt76x2u and mt76x0u too, to a handler that queues
a USB reset. The reset unbinds the driver and probes the device again,
or drops it if it is gone. Also fail MCU messages early once the bus is
hung: they go over bulk endpoints, so they don't pass the check in
__mt76u_vendor_request(), and each one could otherwise wait up to two
seconds for its response. The handler is set only after the device is
registered, so a device that times out during probe still just fails
the probe instead of being reset in a loop.

Tested on an MT7612U by making one vendor request report -ETIMEDOUT
during an iperf3 download: the device was reset and probed again about
5 seconds later and reassociated, and no iw call took longer than 0.4
seconds meanwhile. The real hang did not happen again in 40
reassociations under load after the adapter was moved to another USB
port, so this was not tested against a real hang. mt76x0u is not
tested.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: ff69c75ee539 ("mt76x0: usb files")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x0/usb.c    |  2 ++
 drivers/net/wireless/mediatek/mt76/mt76x02_usb.h   |  1 +
 .../net/wireless/mediatek/mt76/mt76x02_usb_core.c  | 14 ++++++++++++++
 .../net/wireless/mediatek/mt76/mt76x02_usb_mcu.c   |  5 +++++
 drivers/net/wireless/mediatek/mt76/mt76x2/usb.c    |  2 ++
 5 files changed, 24 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 2acce121fb14..e4df8f1716d7 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -279,6 +279,8 @@ static int mt76x0u_probe(struct usb_interface *usb_intf,
 	if (ret < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
index 49ab05c1fe73..29de4be6fbc6 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb.h
@@ -22,4 +22,5 @@ int mt76x02u_tx_prepare_skb(struct mt76_dev *mdev, void *data,
 void mt76x02u_tx_complete_skb(struct mt76_dev *mdev, struct mt76_queue_entry *e);
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev);
 void mt76x02u_exit_beacon_config(struct mt76x02_dev *dev);
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err);
 #endif /* __MT76x02_USB_H */
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index a2e54a9abf4e..e65092f9c9c8 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -253,6 +253,20 @@ static void mt76x02u_beacon_enable(struct mt76x02_dev *dev, bool en)
 		mt76x02u_start_pre_tbtt_timer(dev);
 }
 
+/* Called when a control request has timed out on every retry. mt76u has
+ * already set bus_hung, so further register and MCU accesses fail at once
+ * instead of taking seconds each while holding the driver and wiphy locks.
+ * Reset the device: that unbinds and probes it again, or drops it if it is
+ * gone for good.
+ */
+void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
+{
+	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
+		 err);
+	usb_queue_reset_device(to_usb_interface(mdev->dev));
+}
+EXPORT_SYMBOL_GPL(mt76x02u_ctrl_timeout);
+
 void mt76x02u_init_beacon_config(struct mt76x02_dev *dev)
 {
 	static const struct mt76x02_beacon_ops beacon_ops = {
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
index 6f931d483bd6..8a729569e99c 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_mcu.c
@@ -79,6 +79,11 @@ __mt76x02u_mcu_send_msg(struct mt76_dev *dev, struct sk_buff *skb,
 		goto out;
 	}
 
+	if (atomic_read(&dev->bus_hung)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	if (wait_resp) {
 		seq = ++dev->mcu.msg_seq & 0xf;
 		if (!seq)
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index 3e53b357858c..2809dbf18faa 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -102,6 +102,8 @@ static int mt76x2u_probe(struct usb_interface *intf,
 	if (err < 0)
 		goto err;
 
+	mdev->usb.ctrl_timeout = mt76x02u_ctrl_timeout;
+
 	return 0;
 
 err:
-- 
2.56.1


