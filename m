Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9AE5606A686
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 21:31:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=npwmsEEu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fwk08MA8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dDwBp4mm2/9xOKdZi/Db64w9zgtX9amj+LOD11XTaLE=; b=npwmsEEuRo66nTPA84rwBlUq8N
	ez9v3g5NFW3oH0JNPknDzlx6khoazhiLZNhi5ms1XpUOG9qSlQNRPYU6aGgfkIN0OzLV0tKkE63WJ
	gHaeL3WLM2a1MupigBDA3jOZnrHLceDfLqSi+Ax0kUq3P7mCt6VVKx2QZzwZO8y0CgZYAsRPFQlgd
	SrR+MGjYbrLZ7RKWs6GHLkmZbUNxphHDHVnCf/Zx/xqat2KnjrBuOxunV0PXRGKeRHHL5NFKRq0z7
	lKkyMXUAQgmFCVDzl3aZLStKiuaXpo9N1piCSRemFcOa2tM1Br2nUEhAbiarOUEGg6CWD6foDvtEx
	mGLrW7UQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbljv-0000000GhL6-2XYO;
	Thu, 10 Dec 2026 21:31:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbljo-0000000GhH0-2gCg;
	Thu, 10 Dec 2026 21:31:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 550C643F75;
	Thu, 10 Dec 2026 21:31:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796938300;
	b=wzziRP//8qFRKSyxYdHEFBbdHCyUaooJhwZIokEYlbVt42NW1AGtUDy2lIC54PIvPE5G
	 ZepBZKzgad4PaM0YxZO/ob8g6HsIWrBRWN3YLUoDZ4C++og4hMRhc0GW7+t4dAqTYSWXP
	 dwecw2ix9C/rk6HjIjK2HVlOqZPfBXZNMwOF8JiHhyO/esq4+h+ynV2H6uxZKcni6Rr0N
	 lZ0SdA93IGi44WqvMinP58QoY1G8OcJ8FYiJFaBt5P1GcC1dBuJ/CDYdU0qD0jeQPMboI
	 ZkSo/kUyUAk9GpDax0mWzU+dc91D0Y6Bd2GBY/FW5o8htrkf01ku8B7LTVgSmcVzuvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796938300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dDwBp4mm2/9xOKdZi/Db64w9zgtX9amj+LOD11XTaLE=;
	b=IDVAu9jlol7g1znxLtRHIUcOYeIO11j1Dg4gmrODrgo2ZKDAvQFT+6vqaLPhs12wuZdt
	 nksKdx18Mt2+7fuD3EghI/3c8b+Qm0cFcwODKkOn1jntmFfeUZpuKsQ+ZO99BVkYkO19d
	 PFIYg53PiZNRvn2oF0gdUkjtDeBCFuW84rvxfMXPXujDW40bBevWaMWmXhKA5coW8QxAp
	 o/lb9EOaY6hER6l1F4MTYNVm6hmbkKdKEluIAYLuy86pehVAdFLXzofEUQOSNEluC7c01
	 ElIC2Mwl0vOsZpq40yO8Y14J35fq+TaPFjeTCtyLHymchQWJiMNToRyoAEGGiUWqjjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A22321F00936;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938300;
	bh=dDwBp4mm2/9xOKdZi/Db64w9zgtX9amj+LOD11XTaLE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Fwk08MA8OXRRxwjOsIOHMW3qaohGN0Wb3N6KqsJKUkPrEGorlG9UrYFfdpzCNVelc
	 FVbXHNEn/+KvPAdNZQXk6KxZUGSJbPRFtGrt+47I9myxe+WysPUNQlYmdWQIv4v+qc
	 aujL9mIO8/70TYuuo7S7ESv/8ojHIC9qiljpdWzbWfBORdv1KmrTanmWF7As4TWFre
	 ASCLJMGJNLR5JfInsP6KB2ygs7rqtmmr5KyH9/7ax8vJ2/5JtGSu7lgEaNDCeA49Mo
	 OvCbE9n6EZQo6VsNaDiYm1/kfNjA7CmG+NsQJ/Cv+PIjasDbrp1N7hz2HLsc9jH5/I
	 /uF1Uwfd5qrGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 29EC052328;
	Thu, 10 Dec 2026 21:31:39 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 16:31:39 -0500
Subject: [PATCH wireless-next 2/2] wifi: mt76: usb: print one line when
 -EPROTO marks the device removed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-disp-69ab6138-v1-2-a572347f8b6f@proton.me>
References: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
In-Reply-To: <20261210-b4-disp-69ab6138-v1-0-a572347f8b6f@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Matthias Brugger <matthias.bgg@gmail.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796938297; l=3354;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=aUNnL8G+NRNtzBFD/k0YiubWyQb1j7QouZn6w1COr4g=;
 b=MjRqVXjRMzOm2nZiTLFfYH6soL3Xgke6cCzW5PP/Fn+6MkaK2kZ0y+zJ46eIsOHi/wS/ZHkWm
 DUzJpVY/03pDBz1Uq74tlBY2AvsfsMrygdpcuJy3q5IftTqB0Y5Xths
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

__mt76u_vendor_request() sets MT76_REMOVED on -ENODEV or -EPROTO and
prints nothing. Later vendor requests then fail early, and
mt792x_reset() no longer queues the reset work. If the device is still
attached, the driver can be left with no register access and no way
to run its chip reset. Nothing in the log says why.

Commit f1b1e133a770 ("wifi: mt76: mt76u_vendor_request: Do not print
error messages when -EPROTO") made -EPROTO mark the device removed, as
-ENODEV does, to end a flood of lines after an unplug. Print a single
line per device, so the flood does not come back: only for -EPROTO, and
only from the request that sets MT76_REMOVED. The line can also show up
once when a device is unplugged during a vendor request, so it uses
dev_info(). -ENODEV stays silent: USB core already reports an unplug.

Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    The flood that f1b1e133a770 ended: its commit message reports more than
    2000 lines in about 5 minutes after one unplug.
    Tested with one control request made to fail with -EPROTO on an
    attached device (dummy_hcd module parameter; the request does not reach
    the model).
    On an idle running interface, the log gets this line and nothing else:
    "vendor request req:63 off:d02c: -71, device marked removed". Before,
    the log has no line.
    With and without the patch, the model saw no control request after the
    error, and MCU commands still went out. A chip reset asked for through
    the debugfs chip_reset file did not run. The interface was still
    registered 175 s later.
    With -EPROTO on the bus check (mt792xu_check_bus()) at the start of a
    chip reset, the log has a line in the same format (off:0200). The
    existing "USB transport access failed (-71), queueing device reset"
    follows it. The USB device reset brings the interface back. Before, the
    same happens without the new line.
    The line also showed up in the two tests that unplug the device during
    a probe and during a chip reset (req:01 off:1890 in both). In the
    plain unplug test of a running adapter, no such line showed up.
    The change is in the mt76 USB core, so the other mt76 USB drivers
    print the line too. Those drivers were not run.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 26e7f8d7e806..8cfb5f0553a5 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -35,9 +35,15 @@ int __mt76u_vendor_request(struct mt76_dev *dev, u8 req, u8 req_type,
 
 		ret = usb_control_msg(udev, pipe, req, req_type, val,
 				      offset, buf, len, MT_VEND_REQ_TOUT_MS);
-		if (ret == -ENODEV || ret == -EPROTO)
-			set_bit(MT76_REMOVED, &dev->phy.state);
-		if (ret >= 0 || ret == -ENODEV || ret == -EPROTO)
+		if (ret == -ENODEV || ret == -EPROTO) {
+			if (!test_and_set_bit(MT76_REMOVED, &dev->phy.state) &&
+			    ret == -EPROTO)
+				dev_info(dev->dev,
+					 "vendor request req:%02x off:%04x: %d, device marked removed\n",
+					 req, offset, ret);
+			return ret;
+		}
+		if (ret >= 0)
 			return ret;
 		usleep_range(5000, 10000);
 	}

-- 
2.56.1



