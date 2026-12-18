Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A65606A6B4
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 21:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oqNY5/qx;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NI5MaMr9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V21JlwxaJ1o+fatYe25wOIGqQx7UbhHtEdTd3OQ6dGQ=; b=oqNY5/qx5rzYemaj1+k+x1EbTa
	raeWgoiI9CgCaAebPetkW6r9L2j7iE5F/Y1XAcQfJJgGEOCPSBsvMvtE9DeQgMs+tGUOfYxRDJnW4
	K8bTU8g5mmBFzPJsxbmhdOm88gGJouCDLKpz0g3jKTSA+rdpiLEggKIerivNXQSOQ8yQ72v/yevAr
	hPkrgOWvRg+xLDAMSIcXpWJXYBpKPLNHezAEytixI6lJ6A+i9vEf1aB/JI95DBcbnZb4Gf1oTWNCX
	CU4buz326pAincYa48/CvkNXaKrtkhBY8jvAzfe5QMhYHV1aVo0gQ//OKIjJKDFuIG2qTaMW7crHW
	x/dM1hwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xef8e-00000003exy-0U9U;
	Fri, 18 Dec 2026 21:05:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xef8c-00000003ex9-24qV;
	Fri, 18 Dec 2026 21:05:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08BE14494E;
	Fri, 18 Dec 2026 21:05:14 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797627913;
	b=DEoECDpU2rNycBRyMd4XBCdWbM6urCFjLihINqG4ap+QhS5uC60CTHX90gLWmYASDnfJ
	 VMlqTzd8T21I+LKlbjWlQDvrOC3A/k4KM5Qo8mltdI1UjLB7GvoSGRoqVWN+JOzHVMHxX
	 1iK0WSWHAhD8hzADB2E07nte9l6FTmNvrunPrb48XSFD9oL81M7DvYZXdSWW9bzYScq9Z
	 Gk/NGLK/DJ2A2mZrIs9gMvJ7Q2sEMZF2JCv35+Yh4bSVzd8oL3yK6SjY/NWIJ8ARIrVeq
	 JnYvslOIzsrca6OP5fTPTyYA5t4ZafPRRVN955um9SH64wEZ1p3AVoxRlZ7OcTtzkWw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797627913;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=V21JlwxaJ1o+fatYe25wOIGqQx7UbhHtEdTd3OQ6dGQ=;
	b=ReOgI+idnhdZK1S2Cp9Efud4RNPnGIVsDnN2p3FY7nltny8UXibVca6BhsO3PdEDOYQ4
	 bt4isOroJVg+HS3xv5ezshCWRmiexD8Pu2ZGJvRRAoFecZlyHg0BhydrWRk6DCzsCWWAV
	 CG8InxKASQKaNQERK7bzsVhA4MPvasZMM9Le18Pgq+XxG/ZxmYEPdYbxc2hpPMCPnUpjg
	 OMpwdV6bHbD3lJOPcyWx2RDer+bJ7icqgiPTLYVtZVjmMkI2li/xJzZ6E+Kw0rcm8uErS
	 1+dRVTQ1n9GbmuXKCRQMw+oW7FDqOcY6dc2LN5gIv01GokQUiZ6TRCSBRA1QsHmQ+Wg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CAA6D1F000DC;
	Fri, 18 Dec 2026 21:05:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797627913;
	bh=V21JlwxaJ1o+fatYe25wOIGqQx7UbhHtEdTd3OQ6dGQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NI5MaMr9PY0MZK7TgbyrcXmNUl95WWACSzzxv4adoW5db0EoT0JF82VZbHqCOE+91
	 qTZRaQP7Mp01H7SMP/9npTdpKGYgwa5qU6mwozhCPxJX3oUSE7P33Cbch2Gw5h21Xq
	 OxdCnuzSHMEoAY2Qg+AVJPY5BhSG9jqKls7Wl1dCvlZgbcFKx5MgnsIKcYn1MzQASb
	 WiPCO6XoY3ijjzvMEFlc9H44XkmS2y3EvFSrUMvMyUD9doYfrt9CFrCL2zYyHaKFZl
	 IKl+SFw4JFu43PEYgC65WdJ8mJ216wiB2eya2nWoB2b1o+ErejwmMy2/Aun8XxevlF
	 twp77R73ymCdw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F5C7554EA;
	Fri, 18 Dec 2026 21:05:12 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Fri, 18 Dec 2026 16:05:12 -0500
Subject: [PATCH mt76 v2 2/3] wifi: mt76: mt792x: reset on vendor request
 -EPROTO
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-b4-disp-a80ea67b-v2-2-1153167fdeba@proton.me>
References: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
In-Reply-To: <20261218-b4-disp-a80ea67b-v2-0-1153167fdeba@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-usb@vger.kernel.org, WangYuli <wangyuli@uniontech.com>, 
 Rong Yan <rong.yan@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Deren Wu <deren.wu@mediatek.com>, 
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Xu Rao <raoxu@uniontech.com>, Hao Zhang <hao.zhang@mediatek.com>, 
 Nelson Yu <nelson.yu@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797627910; l=7862;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=NNIBvwxDxVgqlTdYJWKNzJlZkc6ATX16sF/3S/PrGKY=;
 b=97Qd4fZ7PJmG8xQI8lfykO8VRGDXAd8B3sMx7EdPeCy02Y0Q2evw50H2F/wb6X5pCURnK80mf
 C6dvp+lqWRUDmukcN4wUK6cppgAAJllbOTOZROz4kZsKKqDBN/7acxl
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
X-Spam-Status: No, score=-20.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bryam Vargas <hexlabsecurity@proton.me>

Since commit f1b1e133a770 ("wifi: mt76: mt76u_vendor_request: Do not
print error messages when -EPROTO"), __mt76u_vendor_request() handles
-EPROTO as -ENODEV and marks the device removed: an unplug can end a
control transfer with -EPROTO, and the retries used to fill the log.
But a transfer can also fail with -EPROTO on a device that stays
attached. Then every register access is dropped, a chip reset does
nothing and nothing resets the USB device, until the driver is bound
again.

For mt792x-usb, handle -EPROTO as a hung bus, the same way as a request
that times out: stop register access and queue a USB reset. The request
is not tried again, so an unplug still does not fill the log. mt76x0u,
mt76x2u and mt7663u keep marking the device removed on -EPROTO.

Fixes: f1b1e133a770 ("wifi: mt76: mt76u_vendor_request: Do not print error messages when -EPROTO")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, "before", "after" and (v1) as in
1/3's notes. One vendor request fails with -EPROTO after 15 s of
work, and the MT7921U model stays attached. Before (v1): "device
marked removed", no USB reset, no vendor request reaches the model
again, a chip reset through debugfs does nothing, and a scan started
5 s after the error had not returned after 120 s. After: "marking bus
hung", the reset 1.06 s later, a new interface 1.73 s after the
error, 200 frames on it, and no other reset in the next 30 s.

The same on the MT7925U model: before (v1), "device marked removed"
and no reset; after, the reset 1.065 s after the error, and a scan on
the new interface with results. With the init fix named in the cover
letter, an error inside the init work of mt7925u gives "hardware init
failed", no interface while the bus is hung, then the reset and a
working interface. Without that fix, the init work goes on to the
WARNING in wiphy_register() (v1's notes, with v1 of this series).

At an unplug. An unplug can end a vendor request with -EPROTO before
the USB core sees it; with 1/3 the reset waits at least 1 s, so that
the disconnect cancels it first. The error on a device bound for
15 s, then the unplug 0 ms and 150 ms after it: one line, "... -71,
marking bus hung", no reset asked for, and the next plug works. A
test build without the 1 s minimum, the unplug 0 ms after the error:
"queueing device reset", and the reset starts less than 1 ms after
the error, before the unplug, as in v1. The unpatched tree also prints
one line, "device marked removed" (by reading).

The first request in a resume (pm_test "devices"): "marking bus hung"
in the resume, and mac80211's two WARNINGs for hardware that does not
come back (ieee80211_reconfig() and drv_stop()); the reset runs once,
0.82 s after tasks are thawed, and a new interface comes up. On the
mt76 tree at b46b0a6506b6 without the patch (v1): "device marked
removed", the resume returns 0, no reset, and no WARNING: mac80211
goes on with a device that has no register access.

A chip reset asks for the USB reset twice when the vendor request of
its bus check times out; with this patch, by reading, also when that
request gets -EPROTO. The fix this series is on top of makes that one
request for each binding; its notes have a run with the timeout.

A request in the probe, by reading (not run on v2). Before the DMA
init, the error fails the probe with -5, and its error path cancels
the reset. Inside the DMA init, the hung bus reads 0, the DMA polls
end at once, the probe returns 0 and the init work fails (on mt7925u,
with the init fix); the reset comes 10 s after the bind (1/3's
wait), as for a control timeout there. The review of v1 [1] asked the
DMA init to fail on a hung bus; then the probe's error path would
cancel the reset, and the interface would stay unbound until a
replug.

On real hardware the error has only been injected (v1's notes, with
an earlier version of this patch, without 1/3 and without lockdep):
on one associated MT7921AU, a kretprobe on usb_control_msg()
replaced the return value of one vendor request with -EPROTO.
Before, every register read 0xffffffff, a chip reset did nothing, and
"iw scan" did not return in 198 s. After, the adapter was associated
again 6.6 s and 14.2 s after the error; btusb set Bluetooth up again
in 138 ms. That shows the reset path on an adapter in working order,
not what a real -EPROTO looks like, nor that a reset is what it
needs.

Why only -EPROTO: it is the error that the driver turns into
"removed" today. -EILSEQ and -ETIME, which host controllers can
report for the same faults, are retried, and a request that still
fails after its retries is handled as one that timed out.

Kernel reports: as in 1/3's notes.

Changes in v2: code and commit message body unchanged; subject
shortened; notes rewritten, with the probe cases above [1].
v1: https://lore.kernel.org/all/20261218-b4-disp-1d164c1d-v1-2-3e4a4e9c9e3a@proton.me/

[1] https://sashiko.dev/#/patchset/20261218-b4-disp-1d164c1d-v1-0-3e4a4e9c9e3a@proton.me?part=2
---
 drivers/net/wireless/mediatek/mt76/mt76.h       |  1 +
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c |  6 +++++-
 drivers/net/wireless/mediatek/mt76/usb.c        | 13 +++++++++++++
 3 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76.h b/drivers/net/wireless/mediatek/mt76/mt76.h
index 215e8456219b..fecbd240032b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76.h
+++ b/drivers/net/wireless/mediatek/mt76/mt76.h
@@ -723,6 +723,7 @@ struct mt76_usb {
 	u8 out_ep[__MT_EP_OUT_MAX];
 	u8 in_ep[__MT_EP_IN_MAX];
 	void (*ctrl_timeout)(struct mt76_dev *dev, int err);
+	bool ctrl_eproto;
 	bool sg_en;
 
 	struct mt76u_mcu {
diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index 9a3ef25c26b6..d354876a19ec 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -317,6 +317,7 @@ void mt792xu_reset_work_init(struct mt792x_dev *dev)
 		mt792xu_reset_rec_get(interface_to_usbdev(usb_intf));
 	atomic_set(&dev->usb_reset_pending, 0);
 	dev->mt76.usb.ctrl_timeout = mt792xu_ctrl_timeout;
+	dev->mt76.usb.ctrl_eproto = true;
 }
 EXPORT_SYMBOL_GPL(mt792xu_reset_work_init);
 
@@ -582,7 +583,10 @@ static void mt792xu_wait_udma_idle(struct mt792x_dev *dev)
 
 	mt76_set(dev, MT_UDMA_WLCFG_0, MT_WL_RX_FLUSH);
 
-	/* after mt76_set() above, a device that is gone is marked removed */
+	/* After mt76_set() above, a device that is gone is marked removed.
+	 * One that got -EPROTO has its bus marked hung: the poll below then
+	 * reads 0 and returns at once.
+	 */
 	if (test_bit(MT76_REMOVED, &dev->mphy.state))
 		return;
 
diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 6e0c783f59c4..402fb28b43cc 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -36,6 +36,19 @@ int __mt76u_vendor_request(struct mt76_dev *dev, u8 req, u8 req_type,
 
 		ret = usb_control_msg(udev, pipe, req, req_type, val,
 				      offset, buf, len, MT_VEND_REQ_TOUT_MS);
+		if (ret == -EPROTO && dev->usb.ctrl_eproto &&
+		    dev->usb.ctrl_timeout) {
+			/* The device may still be attached. Stop the register
+			 * access and let the driver reset it, as after a
+			 * timeout.
+			 */
+			atomic_set(&dev->bus_hung, true);
+			dev_info(dev->dev,
+				 "vendor request req:%02x off:%04x: %d, marking bus hung\n",
+				 req, offset, ret);
+			dev->usb.ctrl_timeout(dev, ret);
+			return ret;
+		}
 		if (ret == -ENODEV || ret == -EPROTO) {
 			if (!test_and_set_bit(MT76_REMOVED, &dev->phy.state) &&
 			    ret == -EPROTO)

-- 
2.56.1



