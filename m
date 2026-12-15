Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05488606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 15 Dec 2026 01:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S5A7zBE7;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+NiEtl1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EW61jRofFay9WxEPsvghHGPbeXBHtcYsVf97VXTbyjQ=; b=S5A7zBE7l8igGYZpEdYYA8mjXQ
	2sNcPsG1l7aTjtnZSMqIWQ5olGFtR1f980o3x8mFXWY/RL9p96g7XEtyoSk6pbFByi+FP36pz/0yB
	KYBxZIektAb0MUXBdsVuE2E9CWNTZ6ZSn0nBbvZ4uZKYlCXygQlmH7T1o8LyzqnAPD+Nd65mpxgV2
	f47s6rZsxQrlQxygRNdBJN61PyTSGRj4wu4a0I9HQ0Jt0Heir5vVrEfSMkf6Is/NxFTv1qzXEWdKf
	voJgev8IdAzsfo4utli8X4edqZ6ZwrHFY+JvJNYVZUjWOhM3/JbH84HJK2ESF1PJ00cyQ2ElfZpTc
	HQbrj8Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdH4o-00000009Mhg-38q3;
	Tue, 15 Dec 2026 01:11:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdH4V-00000009MaG-0sYu;
	Tue, 15 Dec 2026 01:11:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 49F7F60F14;
	Tue, 15 Dec 2026 01:11:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297074;
	b=frgSQ4iQHzTWdyGD8uA5brnyUltnAvfQofNjpYloGNwG6n3MPCba+S8FWiaTOho0ySs8
	 2JAXooclv6ZJO89YxC12JQGsR/6Bi7Dq+TvRedx4C8Q/l5sF8SrDT28JP+al1DpyD5S/o
	 aaMFztvbsld7Qiv4aKSiRqpyo9QwSdEduOwqokZLx2HkrAjEEfDt9BVNfSSwlXsIwtAxf
	 uT8rif2BU/GD6y0KHusxtBtZFWXvMRgGnfwzN4Db66br2+7LC4ymwOeJxtrCVIdYhSy0c
	 OjNhTN/IlHvYaKec5Y/F9upTNTFw9znwlz/zdhpECZj0iODChm+a0vdE1g19+K+H3jg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297074;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EW61jRofFay9WxEPsvghHGPbeXBHtcYsVf97VXTbyjQ=;
	b=s0M40QNLuKl4gLANja3lT3cn6o1ojP+Hf9ko4Bolm0lXF0HgjLjZVmlMjW1oGNHwLWfC
	 nZ1YgkzTTv7mgBvRblUzhh1i1lXgN5Q4IGPaw2NNP8Z68vO5J2ReM8yS9dxgLUmqSMxZd
	 TDsXnsIklBHzdkXG7p0fsFYyPb4KlOvtiMlvYIoFWIN9WFAI8PaZ3pbruFqjKbiHCzkmA
	 pQ2hw1vxBfGqTp9NMo3fYR3QMTTEb9hf8diYaj4o0DXY0uLPtJBre4fTPQnsjD6DRToGz
	 qD6DdIccplVxOD+zgK8OOS3aNBL2pt3JUebMna0hnMNnfAvLICbqSq6rnlbMKfihrhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 440711F01564;
	Tue, 15 Dec 2026 01:11:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297074;
	bh=EW61jRofFay9WxEPsvghHGPbeXBHtcYsVf97VXTbyjQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K+NiEtl1UertF81uDC8Va4PTNS0tWSeq0CVkdSPwRGeKGcEmaDPv1pFXGmRAnl7I5
	 LOQT27PPS18I+5WApSdrH8KH1K7Tr5aYcoy9FSVtQ/MLsxC52b+tlMCa0GLf/ku1Nm
	 G3Vvl15qGqojHowBtMaDee1Gp4XGCDC0XG375vDO91f0TZ/bXyCvU4IijrTCmEEtmI
	 RI45YljE6M+xfsxS22FZEtQb9/FpmcxdfYalWjshVKRYr+3wwbfXkqJfWY8DDCvujs
	 TskHSZ5ZCq3SggzmiiN1tG8w2e97TMVJfNAhbYwy2coMju0oNVFOb1wS/8/LrK4i7O
	 73rSwR4uQnEYA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C516F53E64;
	Tue, 15 Dec 2026 01:11:12 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 20:11:12 -0500
Subject: [PATCH mt76 1/2] wifi: mt76: release the NPU state only for MMIO
 devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-disp-a0e973f2-v1-1-066a18287ea7@proton.me>
References: <20261214-b4-disp-a0e973f2-v1-0-066a18287ea7@proton.me>
In-Reply-To: <20261214-b4-disp-a0e973f2-v1-0-066a18287ea7@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Ryder Lee <ryder.lee@mediatek.com>
Cc: linux-mediatek@lists.infradead.org, 
 Peter Chiu <chui-hao.chiu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Sujuan Chen <sujuan.chen@mediatek.com>, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797297071; l=6219;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=OBt3/OltbcaQLAerDRijcM8MQqzh+C9fCvHQnPYE7Kg=;
 b=vFK++Qi1WsZmfyZQqNkNBcwfaOOElMhiOJFjU2DEDXq7+e87vOqy42KMJV8PQuT+W09malX/h
 8/2a5vNJaDWA3D9mNzqjbMQMzuFcYfCegRmqlxBbxYGQOPRX5gBF9EE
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

struct mt76_dev keeps the MMIO, USB and SDIO state in one union.
mt76_free_device() calls mt76_npu_deinit() for every bus, and
mt76_npu_deinit() takes dev->mmio.npu and dev->mmio.ppe_dev without
checking the bus. With CONFIG_MT76_NPU and without
CONFIG_NET_MEDIATEK_SOC_WED, those two are fields of struct mt76_usb or
struct mt76_sdio on a USB or SDIO device. A field that is not zero is
passed to airoha_npu_put() or airoha_ppe_put_dev() as a pointer, so
removing the device can end in an oops there.

Return early unless the device is MMIO, as commit 7981aca2bd28 ("wifi:
mt76: restrict NPU/PPE active checks to MMIO devices") did for the NPU
and PPE checks. dev->bus is still NULL when a probe fails before the bus
init, so check it first.

Fixes: 7fb554b1b623 ("wifi: mt76: Introduce the NPU generic layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
The bug needs CONFIG_MT76_NPU (CONFIG_MT7996_NPU selects it) in a kernel
without CONFIG_NET_MEDIATEK_SOC_WED. With CONFIG_NET_MEDIATEK_SOC_WED,
the WED fields make struct mt76_mmio much larger than struct mt76_usb
and struct mt76_sdio. The two pointers are then past the end of both,
where the union is zero. Without the WED fields, ppe_dev and npu are at
offsets 80 and 88 of the union. On USB, the field that each pointer
overlaps, from three builds (x86_64, no lock debugging):

                   mmio.ppe_dev          mmio.npu
  v7.4-rc5         usb.rx_worker.state   usb.stat_work.data
  mt76 tree        usb.rx_worker.state   usb.rx_retry.entry.next
  v7.0             usb.rx_worker.fn      usb.rx_worker.state

Tested on a software model of the MT7921U (raw_gadget on dummy_hcd)
under KASAN, in two kernels: v7.4-rc5, and v7.0 plus 7981aca2bd28. Both
are whole kernels built with NET_AIROHA, NET_AIROHA_NPU and MT7996E as
modules and MT7996_NPU set (with COMPILE_TEST, on x86_64), so
airoha_npu_put() and airoha_ppe_put_dev() are the real functions, not
the empty stubs. For the mt76 tree rows, the mt76 directory at
b46b0a6506b6 is built as modules on the v7.4-rc5 kernel. In each row the
model probes, an interface is brought up, 200 frames arrive, and the
device is unplugged. Test-only code prints the layout at probe and the
two fields at the top of mt76_npu_deinit().

                        the field that is not zero     before  after
  v7.4-rc5              npu = 0xfffffffe00000          oops    clean
  v7.4-rc5, after one   npu = 0x4000000                oops    clean
    sent frame
  mt76 tree             none                           clean   clean
  mt76 tree, after one  npu = 0xdead000000000122       oops    clean
    refused RX submit
  v7.0 + 7981aca2bd28   ppe_dev = mt76u_rx_worker()'s  oops    clean
                        address

For v7.4-rc5 and v7.0, "after" is this patch backported. The patch
does not change what the fields hold: every "after" run printed its
row's value. In the second row the interface is a monitor interface,
and one frame is injected on it before the unplug. In the fourth row
a test-only parameter makes one RX submit fail with -ENOMEM; the
retry timer fires, then 200 more frames arrive.

On v7.4-rc5, npu starts as the value INIT_WORK() leaves in
stat_work.data. A sent frame queues stat_work. Once the work has run,
stat_work.data holds the ID of its worker pool, shifted left by 21 in
this build: 0x4000000, a user-space address. In the mt76 tree, commit
9812070fea25 ("wifi: mt76: usb: retry a refused RX submit from a timer")
put rx_retry at that place: its entry.next is NULL until the timer is
queued once, and LIST_POISON2 after it fires. On v7.0 (6.18.y has the
same struct mutex), airoha_ppe_put_dev() reads the code of
mt76u_rx_worker() as a pointer. The oops in the first row:

  Oops: general protection fault, probably for non-canonical address 0xe001fbfffffc0000: 0000 [#1] SMP KASAN NOPTI
  KASAN: maybe wild-memory-access in range [0x000fffffffe00000-0x000fffffffe00007]
  Workqueue: usb_hub_wq hub_event
  RIP: 0010:airoha_npu_put+0x25/0x40 [airoha_npu]
  Call Trace:
   mt76_npu_deinit+0x14f/0x1b7 [mt76]
   mt76_free_device+0xbb/0x120 [mt76]
   usb_unbind_interface+0x190/0x820

The oops happens in the USB hub's kworker, inside the driver's
disconnect callback.

A probe that fails before the bus init calls mt76_free_device() with
dev->bus still NULL, so the patch checks dev->bus first. A test-only
parameter makes the usb->data allocation in __mt76u_init() fail. After
the patch, mt7921u's probe returns -ENOMEM and nothing is reported, on
the three trees. Before the patch, that probe is clean on the mt76 tree
and on v7.0. On v7.4-rc5 it gives an oops in airoha_npu_put(), because
npu is stat_work.data there and INIT_WORK() has already set it. With
only the mt76_is_mmio() check, the same probe ends in a NULL dereference
in mt76_npu_deinit() on all three.

By reading, on SDIO, ppe_dev is sdio.stat_worker.fn and npu is
sdio.stat_worker.state, in the three trees. mt76s_init() sets fn, so the
removal of an SDIO device would also pass a wrong pointer to one of the
two functions.

OpenWrt's mt76 package builds with CONFIG_MT76_NPU=y for the an7581
target, whose config-6.18 sets NET_AIROHA_NPU=y and has no
NET_MEDIATEK_SOC line. I did not run anything on OpenWrt.

Not tested: SDIO (no model); mt7921e, whose probe can also fail before
the bus init in v7.2 and later; arm64; an Airoha board; a kernel
without KASAN; a real adapter.
---
 drivers/net/wireless/mediatek/mt76/npu.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/npu.c b/drivers/net/wireless/mediatek/mt76/npu.c
index e1e2b48292a8..65b15757ff44 100644
--- a/drivers/net/wireless/mediatek/mt76/npu.c
+++ b/drivers/net/wireless/mediatek/mt76/npu.c
@@ -546,6 +546,10 @@ void mt76_npu_deinit(struct mt76_dev *dev)
 	struct airoha_ppe_dev *ppe_dev = NULL;
 	struct airoha_npu *npu = NULL;
 
+	/* dev->bus is not set if the probe failed before the bus init */
+	if (!dev->bus || !mt76_is_mmio(dev))
+		return;
+
 	mutex_lock(&dev->mutex);
 
 	npu = rcu_replace_pointer(dev->mmio.npu, npu,

-- 
2.56.1



