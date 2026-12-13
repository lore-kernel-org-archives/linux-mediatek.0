Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42F00606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 13:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ex9J1FjJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nURJBG3t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:Message-Id:Content-Type:MIME-Version:Subject:
	Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fYgjyja89u6jQCa+6TBsliPhUQ9p3YT6vD8ShEyoTDM=; b=Ex9J1FjJzh8hIWTA80wMHIg61T
	d9Evtpjz9gL8ShPuvMshyZ53VUoLB4nf5YEw1BqDSlejsfe89vbqVuvlNSe8K8+ePmm12xZnYxakU
	YX8jXZk9KedjcskX5n20gcVUMOuU433Je67hLqZoUMvo4mzHSmuGfBk/ivKOeCVJTTsfae1fxdxGw
	aPMtozo7mLXvJzFcaKSoRZQ/455fozZGVK9ua8gOSP5dEi/kSUrOftFzD/2ezol1TQdFjl6aN3sk1
	RbwhF+o6BcWmPythO5VdG6WfzyMMdm65Lhkeo1enZ285P5++i+/ZmVgKXuFd5GPjxlOUzbAIu7h50
	EJo5iZMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjzm-000000052Qs-4C45;
	Sun, 13 Dec 2026 13:52:11 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjzl-000000052QQ-1TQ9;
	Sun, 13 Dec 2026 13:52:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C214460A6D;
	Sun, 13 Dec 2026 13:52:08 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169928;
	b=w4dP4JpVfn5IyD4jYdMKlERjLAlCX68NFs3G0vAEq9JuMdVzqOC6sBQDtnUd7x/b00E3
	 BDSICkEaj4x1T2wjcb1oJPf8mw/GA+XifkMOvmw19qkAfSWPxyNhpY2YLb/3KW9FUxtp5
	 ddzvIMFBSayQK0g7KtKHymTFoPgfVRE4oS2iZ94yZ9/W2KJCgUl59m1AtatI1S8BnBdoj
	 /ZgZaee3c4/uZ8FJTk1BJ60vPyxP1hrxF8i9C4VXWEpVi0tFkIeBK8gt6utM9wEyupJKJ
	 Z4ig7hIvFgU5XFH0sd4vGmB7MvBcyCSy+pmC9xNBxoqs7hJhIkiXF7f+cqr2UmPfubQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169928;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fYgjyja89u6jQCa+6TBsliPhUQ9p3YT6vD8ShEyoTDM=;
	b=zp1rGfTPHOoy8ru5RDRIzyY+9HxHKzxypz0NLo1sXBZJ7QuRl9XpG6Nv16Rn1GFbyW3p
	 PGakbw0g43RyyFKVdO4k4sGrVR6nDyu0VhIX4YqzvrvdNk2pMacrEkO/tkHPfVNRwQP+N
	 o35JOWTKJ1R3bcg8/9BVM5Kc1aHprY4ri6EgWFzJVsycef0xHtzgG4gFxKpwuYXU7o9Lm
	 SgVk0fc6OtWV5r0zV7qBHD87M+S7gNssYnokyB2UgCfY1C/Fg9czPefY8HFrmdp/G44sD
	 RrOG2HR02oJYsxugegPPQI0KlvlvMcvBsG6b9NXO5wCYo1jkirix6DPYJw37AKci3xA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFF951F00936;
	Sun, 13 Dec 2026 13:52:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169928;
	bh=fYgjyja89u6jQCa+6TBsliPhUQ9p3YT6vD8ShEyoTDM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nURJBG3txxHNAi0nAL1YkEqePTt8NO9bPAC5ylNqo2PF3OkT5DGF4lQ89EhoJAPUl
	 EdByUwW6U5MzVQLNoiqkUEQd8DIDzh7SUIhSusUT68ab9ol26zkwRPB2Bv6XwvV24r
	 8GkP0LOBiztbp6WeMjV/+RkgLHfq+KlC5fRm+4r8W9vp81EatFa1SEJfxdrYjBqc5H
	 QX0O9YuIGsBcCott/ZlBeOnT6YIDc4rbz0C/vVa5UEAhtgZdPeTugqYO2X7uxw3OIJ
	 b8SeiwRL4bJIzjeOwJYWgUKbnOT+FnXkHQmIv070YSADjJ3EQ8kkS3gmko2XNDuOIP
	 ViTG4vi2zUS6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DEC8534CF;
	Sun, 13 Dec 2026 13:52:07 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:52:07 -0500
Subject: [PATCH wireless-next] wifi: mt76: mt792x: tear down the device
 when disconnect cancels the init work
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-disp-265a8e92-v1-1-c1b4b8ad2039@proton.me>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2Nyw7CIBBFf6WZtWOAvhtj/A/jAuigGPsQqJqY/
 rtUG5d3JuecN3hyljw0yRscPay3Qx8H3ySgL7I/E9o2bhBMFFzwFFWGrfUjiiKXFdUiHkrOTG0
 qpQVEbHRk7OurPMLTOrqR99jTK8Dp9/aTupIOi3YFHN2nmA4r1UVCftNNslvL7F+uTCEMyxg+O
 DIsq1KmheGSt/owuiEM/baj/SJW0hPqoetsaJK8VoLlmcmJt3Ca5w8yqvmx+gAAAA==
X-Change-ID: 20261213-b4-disp-265a8e92-b4710f9f8bc2
To: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Hao Zhang <hao.zhang@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, Deren Wu <deren.wu@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, linux-wireless@vger.kernel.org, 
 Viktor Pashaiev <w.paszajew@gmail.com>, linux-kernel@vger.kernel.org, 
 Quan Zhou <quan.zhou@mediatek.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169926; l=5151;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=Lsf7H6WN0o+JkwWjleEIAMoP883X+ao0ujqoTlINm1Y=;
 b=D4sToBP/Dvqz5UUhB19JkajSaSXjNcDWvC1iucuYX2+15r7f9q97VBAa6PvY0cQnBEU3eUdZX
 1JyDlygndaRDLZABkQUjhnIUa0Va6xU+iJg/o7e9krmznGtyYTthFCm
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

mt792xu_disconnect() returns early when MT76_STATE_INITIALIZED is clear,
which means it cancelled the init work before the work ran: an unbind
or a driver unload right after probe. Probe has already submitted the
RX URBs, and with soft_unbind the USB core does not kill them while
the device is attached. The early return leaves them live and leaks the
device. devres then frees the RX queue entries, so mt76u_complete_rx()
reads freed memory when the device sends data, and after a module
unload, the next giveback of those URBs calls into the unloaded module.

Drop the early return. mt76_unregister_device() does nothing for a
device that was not registered, and the rest of the teardown only
touches what probe set up. The PCIe and SDIO remove paths have no such
check.

Fixes: 1c71e03afe4b ("mt76: mt7921: move mt7921_init_hw in a dedicated work")
Fixes: c948b5da6bbe ("wifi: mt76: mt7925: add Mediatek Wi-Fi7 driver for mt7925 chips")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
This goes on top of "wifi: mt76: mt792x: stop deferred work before a
USB device is freed":
https://lore.kernel.org/linux-wireless/20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me/
It needs 1/5 of that series to apply. It also needs 4/5: the teardown
that now runs does register I/O, and without 4/5 a control request that
times out there can queue the USB reset work after it was cancelled.

Seen on a software model of the MT7921U (raw_gadget on dummy_hcd)
under KASAN, with the window between probe and the init work forced
open: a work item that does not sleep holds a CPU's worker pool
(workqueue.cpu_intensive_thresh_us=0), the driver is loaded by a task
pinned to that CPU, and the interface is unbound through sysfs as soon
as the load returns.

  before: the unbind returns in 8 ms and the queues stay up. The first
          event the device writes gives "BUG: KASAN:
          slab-use-after-free in mt76u_complete_rx", an 8-byte read
          of memory freed under devres_release_all(). The series above
          alone gives the same report.
  before, the modules then unloaded and the device unplugged: rmmod
          works, and the unplug gives "Oops: int3" with the instruction
          pointer one byte past the old address of mt76u_complete_rx(),
          called from __usb_hcd_giveback_urb(). Freed module text is
          filled with INT3 here.
  after:  no report in either case. mt76u_queues_deinit() and
          mt76_free_device() run once, the device's writes are not
          picked up, the modules unload, and a second load probes the
          device and registers wlan0 again.

An unbind after the init work has run takes the full teardown path
before and after the patch.

I have not seen the window open by itself. A CPU that is busy with
another work item is not enough: a per-CPU pool starts the pending work
once the running one has used workqueue.cpu_intensive_thresh_us of CPU
time. That is 10 ms on the x86 machine I ran this on, and the kernel
scales it up to 1 s on slower CPUs. What is left is an unbind that
comes between probe queuing the work and the worker starting it. The
ways I found to cause that unbind: by root (sysfs, rmmod), by a usbfs
user with write access to the device node, or by a USB reset of the
device that happens to come at that moment. By reading, a real unplug
in that window only leaks: the core kills the URBs first.

mt7925u goes through the same function. It was read, not run.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index a897d9f4807f..4d4933601655 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -523,14 +523,10 @@ void mt792xu_disconnect(struct usb_interface *usb_intf)
 	cancel_work_sync(&dev->init_work);
 	mt76_worker_disable(&dev->mt76.tx_worker);
 	mt792xu_reset_work_cleanup(dev);
-	if (!test_bit(MT76_STATE_INITIALIZED, &dev->mphy.state)) {
-		set_bit(MT76_MCU_RESET, &dev->mphy.state);
-		wake_up(&dev->mt76.mcu.wait);
-		skb_queue_purge(&dev->mt76.mcu.res_q);
-		set_bit(MT76_REMOVED, &dev->mphy.state);
-		return;
-	}
 
+	/* Even if the init work did not run, probe has submitted the RX
+	 * URBs, so the queues have to be torn down.
+	 */
 	mt76_unregister_device(&dev->mt76);
 
 	set_bit(MT76_MCU_RESET, &dev->mphy.state);

---
base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
change-id: 20261213-b4-disp-265a8e92-b4710f9f8bc2
prerequisite-message-id: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
prerequisite-patch-id: 808b910b83bb755139b72f309acc5f57eb97002d
prerequisite-patch-id: 5907f704d8989994d25362e4abf85b32a8e9d946
prerequisite-patch-id: c7eaabe384a9290d85c7f08338e3b296f47ff65b
prerequisite-patch-id: e23f09b09a723f527def802347efd7f966e0778e
prerequisite-patch-id: f6a2a2334e5ba243286bbc63c8f1d2ffc6b385f9

Best regards,
--  
Bryam Vargas <hexlabsecurity@proton.me>



