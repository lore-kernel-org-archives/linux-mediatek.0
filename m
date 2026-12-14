Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DAC606A6B4
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U8UXAi/l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpN/0M/V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1vfVBHSYxTfdzzQjb3xmvx3nJ681z6RiQNasm4ky/z0=; b=U8UXAi/lPkPFEHnb+sGK97x9Gm
	gsq1ZSYUnnoPgO5il/JAK7RVDCZ7QM4k85H6Z6CLYDs1UEOlBaSZFyXGWRqnkvY+la2bxC+mHNYdl
	lAbiPAeu2DWIDsH+H1nkmFmm2mh05mo/eNT+DSigzBjZtGfQf6tzMw9Tcp4RFDOesc2ew5Qnu/na5
	LtFYJqFIIQ8z/wsUG2KAapLzzu8gWSHyuTQudDL5wl2X//cjvjVvrOePM3F9IEqa6nNij6UhDM9LA
	88W25DXW5Efxz4FtgoMEerhkfNkflYhtYi/V6wvvw6ZJ/7b+cZZu2bewLLlg8ZJn4AtG8VXJ/ZMja
	Gb65ktMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9N6-00000008Iu1-10JA;
	Mon, 14 Dec 2026 16:57:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9N5-00000008IsF-1cPK;
	Mon, 14 Dec 2026 16:57:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2962040219;
	Mon, 14 Dec 2026 16:57:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267475;
	b=YxPT3ccITrLh48b8sK+mA0R0ZD9TPeXfHjeoyIkFzFDBhN+6iXZM7wsbNk358e9Ic1lO
	 RfuKP/OZYam2iOewHSInFoa6KC68wxxwnzkv89Zr2TdK9hheblv3C3FMJnAX8uFu1dxeE
	 +rSpi/67hrrqrcUCxQfWTE4IWRG2ZO3cRRYiVJ7dF9NRnKdfnLpdW+2Ky3GUG7DaDbnDM
	 NbTaR6omdhKNLYbHxexqD/iscDErmYGYi+4sk3mITdhMyTYiaeiNKiTSISHULfmu6pG54
	 jYOjmiFV0VgCHHOQYLBx1QBNOLPXI/cUSmjBgxKkL8Mm90rZYYNTUkZ0Jm4ALwRUUXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1vfVBHSYxTfdzzQjb3xmvx3nJ681z6RiQNasm4ky/z0=;
	b=aiL+6OihgPvmLEACI8/v6qv89Pjin4HNC00evDCp9qL8o5N6aH1mIk38Ki7d9PKN+T6V
	 FK5JWKg13DFt9PTHa744riTIO7ZT3gTcyH3BKh5bGuzmjapOnhBRzk72zhJVW6jz2+CPe
	 5bBDD27KjBVYP9Jf1eLAU1jqifo0KxYwTvyb+ZVQGqsgkM04gvphHnT3vB2NNUx3/1PLT
	 LMiB5y4ebcwp0RwKSNmnQEydd+betgLT5PYAb0KvsxgmrLRkxImhKBfBzmysKVT0cyPHa
	 1Z/4T+mVwdGSjzo5pKwckg3FbP+XAK4pfQjcLcBoJLj58nJ4eez2nhPFc3bdyhlD6qg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E09C91F01566;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267475;
	bh=1vfVBHSYxTfdzzQjb3xmvx3nJ681z6RiQNasm4ky/z0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HpN/0M/V/sp8T9R78CRMmy0xygEdXs2M+OkucEDLhrTBxlkFArvZEeJprL07OZBMM
	 4LDrR1m5TG6KymgfEwujb6PCFAp+7UFM6IEUPNOfPYbEXRwWe9RUA+aWKj0EWhpmuu
	 HeviXB8mcpA8+dx4NeNhedqGlQrHTA4+B42HQvjzSvN2Jhd8BOnraB4M1mebpMcp43
	 GezX0t97ZsVkAQWM1XQFSmxJ0MfkwwhX4eGaPj8ZKiTssVnENIK5dP40/rc3UXr3ZS
	 dtVl8VMmXMQ9TF1NEz38JHs+ABJK3UWdsst2H/CNMCnOINDyUhwXJCn9D/7QHvQPx6
	 UP9kWpzOdcbHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6ADF653C75;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:54 -0500
Subject: [PATCH mt76 3/4] wifi: mt76: mt792x: do not reset the USB device
 during a system sleep
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-disp-5716648d-v1-3-1a1f97cb997e@proton.me>
References: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
In-Reply-To: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=6420;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=dHkMvEpPvyU8K5A1vfDQ177VAo/DA/dEeFbexFswNNQ=;
 b=BYE1vDAA9labEkAwDuQ25Bvw2VuWpxzKuwSOA/zvWxVUjuYR47YnbajDdpiPZC28ONL/tZQbQ
 +NwOBuPKNO2BGYbAySYujrW/E+NR+dl7E0vWBWFuFvXukXK8cObDo64
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: hexlabsecurity@proton.me
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

A control request that keeps failing marks the bus hung and queues a
USB device reset. During a system sleep, that reset can be lost. When
the request fails in the chip reset queued by a failed suspend, the
device is suspended, and usb_lock_device_for_reset() refuses a
suspended device. When it fails in the resume callback, the PM core
holds the device lock while the callback runs, and
usb_lock_device_for_reset() gives up after 1 s. The callback runs
longer than that when the chip does not answer the HIF resume command
either. Nothing queues another reset, so the bus stays marked hung and
every register access is a no-op from then on.

When the reset does get the lock, it unbinds the driver while the
system is still resuming. wiphy_unregister() calls device_del() on the
wiphy device with the RTNL held. The PM core holds that device's lock
while wiphy_resume() waits for the RTNL, so the two can deadlock.

Queue the reset work on the freezable workqueue, so it runs after the
system sleep is over. Outside a system sleep, nothing changes.

Fixes: 161596f033e8 ("wifi: mt76: mt7921u: escalate broken USB transport to device reset")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. "Before" is mt76 0519add28b3a,
"after" adds this patch. Each case was also run with a test build that
queues the work on system_long_wq (same result as "before"), and with
4/4 on top (same result as "after"). With 4/4 on top, the model in the
third case was set to stop answering MCU commands too.

A system sleep (s2idle, pm_test "devices"), three cases:

  the model does not answer the suspend command, and the suspend
  callback fails with -110:
      before:  the chip reset queued by the failed suspend runs while
               the device is suspended. Its first register read fails
               with -EHOSTUNREACH, the bus is marked hung and the USB
               reset is queued; usb_lock_device_for_reset() returns
               -EHOSTUNREACH. No port reset in the 70 s after the
               resume, and the chip id register reads 0
      after:   the reset work calls usb_lock_device_for_reset() 0.05 ms
               after "Restarting tasks: Starting". It returns 0, the
               port is reset, the driver probes again and the new
               interface reads the chip id

  the model answers the suspend command, and after that it answers no
  vendor request and no MCU command. The first vendor request in the
  resume callback times out, the bus is marked hung, the reset is
  queued, and the callback then waits 3 s for the HIF resume command:
      before:  usb_lock_device_for_reset() returns -EBUSY 1.008 s after
               the reset was queued. No port reset in the next 60 s,
               and the chip id register reads 0
      after:   the reset runs after the tasks are restarted, and the
               device comes back as above

  the model stops answering only vendor requests, so the callback
  returns 1 ms after it queued the reset. A test hook holds the PM
  core's thread for 5 s at the start of wiphy_resume():
      before:  the reset work gets the device lock and unbinds the
               driver. It blocks in device_del(), called from
               wiphy_unregister(). After the 5 s, the PM core's thread
               blocks on the first lock in wiphy_resume(). The resume
               does not finish (the test's watchdog fires after 90 s
               and shows both tasks blocked)
      after:   the reset runs after the tasks are restarted, the
               resume finishes, and the device comes back

In the second case, mac80211 cannot start the driver again in the
resume, and wiphy_resume() gives two warnings: "Hardware became
unavailable upon resume" in ieee80211_reconfig(), and the warning in
drv_stop() when the interface is then closed. Both happen before and
after this patch.

I could not reproduce the deadlock without the hook. I ran the last
case 20 times with no hook and without this patch: 5 times on mt76
0519add28b3a, and 15 on wireless-next cf8d283d5db6 (5 of them with
pm_async off). Each time, the reset work got the device lock about
16 ms after it was queued, wiphy_resume() had returned by then, and
the device came back. With hold times of 10, 30, 100 and 300 ms
instead of 5 s (3 runs each, on wireless-next), 10 ms gave no
deadlock, and 30 ms and longer deadlocked every time.

What this patch does not change: the chip reset queued by a failed
suspend still runs during the sleep and marks the bus hung there (seen
in the first case, before and after). The next two are by reading, not
run. A reset that finds the device lock held for over 1 s outside a
sleep is still dropped. And only mt76's own work waits for the thaw,
so if this work handed a reset to usb_queue_reset_device() just before
the freeze, that reset runs as before.

Outside a system sleep, the freezable workqueue runs the work as
before. The two 4/4 cases queue the reset with no sleep (at probe, and
with the interface up). They were also run with this patch alone: the
port is reset and the driver probes again, as before.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 4d4933601655..32ab9139527d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -36,9 +36,14 @@ static void mt792xu_reset_work(struct work_struct *work)
 
 static void mt792xu_queue_usb_reset(struct mt792x_dev *dev, int err)
 {
-	/* schedule_work() fails once the teardown has disabled the work */
+	/* Use the freezable workqueue so that the reset does not run during
+	 * a system sleep: a suspended device is not reset, and until the
+	 * resume is over, the PM core holds the locks that the reset and its
+	 * unbind need. queue_work() fails once the teardown has disabled
+	 * the work.
+	 */
 	if (!atomic_xchg(&dev->usb_reset_pending, 1) &&
-	    schedule_work(&dev->usb_reset_work))
+	    queue_work(system_freezable_wq, &dev->usb_reset_work))
 		dev_warn(dev->mt76.dev,
 			 "USB transport access failed (%d), queueing device reset\n",
 			 err);

-- 
2.56.1



