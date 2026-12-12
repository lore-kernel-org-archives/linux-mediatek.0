Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441BC606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WZERcgQy;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0hF7OT3w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=; b=WZERcgQyTgE1eU
	amh7QhmBkP2PRf666xIx8gO23QAcONXpFKV3zvj0020ewMvxWM7Drp3MH3rVLQFyySsgWTzv8xkCZ
	CiYN6JtlLcFQkaEk/H+vpX6Svyc/B+fVwny6qLUzMy686OS1vIFYEbtHTQut/drDTeYr5CG/EpRPq
	dr1A/D5lD3EvCy/Emq1HejrnP5G/l8tmvmdQI2mUMft5AfmLgOIztm85L1bskZ5FFCNBIqbIkwgHQ
	uvvRRPIoQuGu9OGSwOmafKG+d0m4ZJ86GITIboFGX1GO7u1JjBzLo3/RDBFz2Pt1h5Oeh8A4izkG1
	ssRgjwk1+lSS8hEDqx5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF9M-00000002VpV-2tKS;
	Sat, 12 Dec 2026 04:56:00 +0000
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcF99-00000002Vb9-1tg4
	for linux-mediatek@lists.infradead.org;
	Sat, 12 Dec 2026 04:55:48 +0000
Received: by mail-pl1-x630.google.com with SMTP id d9443c01a7336-2f04bea9a93so14370315ad.3
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 20:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051346; x=1797656146; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=;
        b=0hF7OT3wpx3ngB950FwDQg2aUxAIawg2MxxcDQqT2+oYIDzLEiZpq0MDUw20c2zSMu
         IYageO5YVO9Lpo+bOYwW4+vWUExlpJpVL6aCoNtQOUBNYg0Itz56UDe4dwNOykXCBY3s
         aiS6iXneLu2tq2+ZR71Cc8C6pTV+YVCBZ4V8VjVyQoKWv8knaT1zNtILhu+0XQfsOFiu
         pawb6z1hnAxzMzCWlu6GBwaQwinuH8lLuWmuF1yy7rdqi/6XyhOnKDcEncNZtN2dVLFK
         hcZBxKIeSgqbgDk72IUm2wXgrgPmmcfOhoO1TG8+30eQ44m3N3B5x0kTDoMgxWEbwLpb
         fedA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051346; x=1797656146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKup7uNv4X6V+KM5FODke+elcIaEsk7xyaKQ9JEziL4=;
        b=clJnqpi9tqKU50ZSv3ueSC+cL0eUiifjJnwPIUHHaBDEdWj2eWJC+7phh5nSZSRRMz
         KkQchdqldWQjP/eoBV1ruPih3eBeYBfDbki/+/IhsWMtSd20rxIGnb0p2Qh0Nj5m5Jzt
         Mc8d2Ji6qr4NXUnAAXXK3Bz1h0CzO+dlr5OcZYSwJO/YEdvTDB1QzFMW9LTvvNdztzlq
         7ZOV8Y94tI9epsuJgOnKbvQQgGQT5t46fvsYhNG2zOJzl4N7Vo9Cowi7umfTaM7a5a5C
         2/Wn9JOXGEX45GHQzsmfraAovpw1OPtfvr7phZ82CbWFVmqHqnVHI0ty8BvvyRXREJXa
         Ewpw==
X-Forwarded-Encrypted: i=1; AL+hErGdNABBS6UjSGNKd3R9r+1Jyq+rRALQNL7DO/YIoMd/sIL3/IQEVKL0Kx86ZFZz5HtKUpuNJcspzW8V6GgB2A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEm4Sd21tnBy9nYSH+LQKI7K7cWVnyDdngLOdL4c/FryE4lH7Cm
	xe0Hb5w1hHLL5G4JnG8MNsV61FF7hO45LYOrhDwuYrJpQAZkGmFaEgub
X-Gm-Gg: AZFdTZcwoilUVlRpFEVYbiQoxS7kdmeSP9iotKPnzB4CXHPjKVDNIIKYw+QYZvGsFqQ
	pLJgTwoK2MRgqgOktaP+DdNOqSCxXuWX2ZIAfglggREbj0jhYpvKAZ7irpoI7PEnd47qB6Kr7qO
	d9TNVyeozWzrOa3HvK8tSwWWjXaIWQyV9XaT+S9i5B/jtUmAStxDzGHb+cVbQuGWmrZrfOmXkEu
	2GjG/OKdXSzByZaVn+FGf/Fnt8xjaTNI2bTwJNcSckTktb0s22ZHoSHbib7wzluLXSuuRTYiXHC
	XGJeUM1uLuIkNoai6yGQgLmRFJYCGuBM+VPQ5cSPOyl17rQ4kVHjpN4i6S518/u0wsFJL1lpyQ0
	F+jB5whBqy8c/t28ckYsUkwEIzh6jy/3+G9djp71gCNTSFXaLyzGnSJDJLKGY2QK+avXfsC0po7
	gukLksxM1uyhR9m0QqJf+MDvpTAeYqjajxuSfpqkH7uUVGc9wDCBwSaGH2ay8cakT/KRMfZaFEM
	jWBoyVkSedEqDIUM8kFbNwpX+xlt8geRYerUXTZ4ccSlBEAQfAk3e2fcsuHaYsgxyM8+J9A2xKS
	duNrcOnPXcR8jrBnr3o0fOaoPbZFAGFaFpTbbNSTAuGf7eHpmeJMkgwqCcVsR9R/hD/UQLv2g72
	qdmNV3CYB9Y5sAA4k/xv78noynxmxkDYmI5uCsyTQxjhCORK06psjTF6wTJ71jAMV1pZ1+Df4iv
	lOyaI4mEycj2XjDqlqCClPj+ykRuhLr3oTUJ4coPqejg6YIli1rtlAZ6VEUBZF
X-Received: by 2002:a17:903:32c8:b0:2f1:7883:53fd with SMTP id d9443c01a7336-2f4a951792fmr28245ad.34.1797051346471;
        Fri, 11 Dec 2026 20:55:46 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:46 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 08/10] wifi: mt76: mt76x2u, mt76x0u: rebind the driver when resume fails
Date: Fri, 11 Dec 2026 20:55:25 -0800
Message-ID: <20261212045527.1437149-9-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_205547_563349_53601F9C 
X-CRM114-Status: GOOD (  20.24  )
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When the hardware init fails on resume, mt76x2u and mt76x0u free their
USB queues with mt76u_queues_deinit(). The device stays registered with
mac80211 though, which resumes it next and transmits, and the tx worker
then dereferences the freed URB pointers:

  mt76x2u 3-10:1.0: error: MCU resp evt:9 seq:1-0
  Oops: general protection fault, kernel NULL pointer dereference 0x88
  RIP: 0010:mt76u_tx_queue_skb+0xbe/0x1f0 [mt76_usb]
   mt76_txq_schedule_pending_wcid+0x207/0x2c0 [mt76]
   mt76_txq_schedule_pending+0x146/0x1c0 [mt76]
   mt76_tx_worker+0x27/0x180 [mt76]

Keep the queues and set needs_binding on the interface
instead, like usb-serial does when it can't reset_resume. The USB core
then unbinds the driver right after resuming the interfaces, which
frees the queues while unregistering, before mac80211 resumes the
device, and probes it again in the PM complete phase. A reset queued
from the resume callback would instead race with the resume of the
wiphy device: the reset's unbind takes the RTNL lock and then, in
device_del(), the wiphy device lock, which the PM core holds while
wiphy_resume() waits for the RTNL lock. Treat a bus hang during the
init as a failure too, and have the control request timeout handler
leave the device to the USB core during resume instead of queueing a
reset: the reset would race with the wiphy resume the same way, and if
it ran after the device was probed again, it would reset the new
instance.

Tested on an MT7612U AP with a connected client by making the init fail
during a pm_test=devices suspend cycle: the driver was unbound right
after the failed resume and probed again in the complete phase, with no
oops or warning, and the new instance worked as an AP once hostapd was
started on it again (cfg80211 stops APs on suspend without WoWLAN).
With a control request timeout simulated during the resume instead, no
reset was queued, the driver was unbound and probed once, and the new
instance worked as an AP the same way. A timeout injected after a
successful resume still reset the device. mt76x0u is not tested.

Fixes: 9b2fd48d36e2 ("mt76x2u: run device cleanup routine if resume fails")
Fixes: e30a655ef138 ("mt76x0: move mt76x0_init_hardware in mt76x0_register_device")
Link: https://github.com/openwrt/mt76/issues/1121
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x0/usb.c    | 18 +++++++++++++++++-
 .../wireless/mediatek/mt76/mt76x02_usb_core.c  |  6 ++++++
 .../net/wireless/mediatek/mt76/mt76x2/usb.c    | 18 +++++++++++++++++-
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
index 8b7a5d883551..23017eaaafff 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x0/usb.c
@@ -324,17 +324,33 @@ static int __maybe_unused mt76x0_resume(struct usb_interface *usb_intf)
 	struct mt76x02_dev *dev = usb_get_intfdata(usb_intf);
 	int ret;
 
+	/* Have mt76x02u_ctrl_timeout() leave a hung device to the USB core,
+	 * which unbinds and probes it again for a failed resume.
+	 */
+	set_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+
 	ret = mt76u_resume_rx(&dev->mt76);
 	if (ret < 0)
 		goto err;
 
 	ret = mt76x0u_init_hardware(dev, false);
+	if (!ret && atomic_read(&dev->mt76.bus_hung))
+		ret = -EIO;
 	if (ret)
 		goto err;
 
+	clear_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
 	return 0;
 err:
-	mt76x0u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		ret);
+	usb_intf->needs_binding = 1;
 	return ret;
 }
 
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
index 3a3c5ad5b57d..38432067e54e 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_usb_core.c
@@ -324,6 +324,12 @@ static void mt76x02u_ctrl_timeout(struct mt76_dev *mdev, int err)
 {
 	WRITE_ONCE(mdev->bus, &mt76x02u_bus_hung_ops);
 
+	/* A failed resume has the USB core probe the device again. A reset
+	 * queued here could run after that and reset the new instance.
+	 */
+	if (test_bit(MT76_STATE_SUSPEND, &mdev->phy.state))
+		return;
+
 	dev_warn(mdev->dev, "device stopped responding (%d), resetting it\n",
 		 err);
 	usb_queue_reset_device(to_usb_interface(mdev->dev));
diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
index d92c6f3be983..8cdedab6587b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb.c
@@ -141,18 +141,34 @@ static int __maybe_unused mt76x2u_resume(struct usb_interface *intf)
 	struct mt76x02_dev *dev = usb_get_intfdata(intf);
 	int err;
 
+	/* Have mt76x02u_ctrl_timeout() leave a hung device to the USB core,
+	 * which unbinds and probes it again for a failed resume.
+	 */
+	set_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
+
 	err = mt76u_resume_rx(&dev->mt76);
 	if (err < 0)
 		goto err;
 
 	err = mt76x2u_init_hardware(dev);
+	if (!err && atomic_read(&dev->mt76.bus_hung))
+		err = -EIO;
 	if (err < 0)
 		goto err;
 
+	clear_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
 	return 0;
 
 err:
-	mt76x2u_cleanup(dev);
+	/* The device stays registered with mac80211, which resumes it
+	 * next and sends frames, so the queues must not be freed here.
+	 * Have the USB core unbind the driver instead, which frees them,
+	 * before mac80211 resumes the device, and probe it again once the
+	 * system has resumed.
+	 */
+	dev_err(dev->mt76.dev, "resume failed (%d), probing the device again\n",
+		err);
+	intf->needs_binding = 1;
 	return err;
 }
 
-- 
2.56.1


