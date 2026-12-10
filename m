Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87734606A6BE
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 08:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FZUeLZ+e;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JObFokhc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=; b=FZUeLZ+eXSKvUzlyVNeRNGOVny
	xUMqQ6llTwuZboUz2pSjV8O4vzDa8Uy+JkRYvG9jg+gwwt7r8cJxih+QwbbjkWe5y0JFrQ6UV8gQG
	JvbchbrUozFleIouvkFaempRMSoufO4EhhcL6W+an58Z36imoIzJSfoSGZ2UgARmWYwv5vo5UzeM8
	kIt4zuxH8fyssfIVQnG/+7kYJirvbizKRFP70s9Z5yzYjGkYvTeRvAWFOUNeY/5uyNG1OIpA2R6qb
	w4WrHZjyhziFaYBT81XOnnunFySOkqcjVhkqc0F9BFh9dq0PMGwcbOwdEd4oybbUQI4mNGYadyKmx
	NmA99qaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlU-0000000EDGA-0xr8;
	Thu, 10 Dec 2026 08:44:36 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZlG-0000000ED5H-3UQM;
	Thu, 10 Dec 2026 08:44:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9595D44D53;
	Thu, 10 Dec 2026 08:44:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796892262;
	b=UVFo+Osp9dQKk9682aSg4N7jbJUknHGu2GWHV4dxlU/wmrulEOOd+GSETF74EtxlmRvY
	 Fz9ENXTI1XeBDqvJrqQNxwHfSQfNHKrJwPxqmTTNz4Pznv6c3vjqKJdWvXAeVlmHVEi8h
	 H0GPpJqElxS14aYQEixdLrtV3kAXbI/m2wzQUp3Yx3CiRv6oCLxCYxAUQ9QBhpw5FdCNG
	 VEqPvOf0Jd5xa4AnTnTMH9/PXE6/oDETc4SqBLlbjoyVg25TbkW8sYG/z6E0qcA3cT+SB
	 tidq4Mq4nx5qqNkjoCHbfmfIVYdhmCNItnCyioRZenNVTtEhSjRpRhXVG3ALWrx22WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796892262;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=;
	b=r3wDaKPOA+BP9JIQkLS/uJDhv3Jv+RiWPS05hhjrkNtehNs863ciWCiDfuiYLdlBSgqx
	 5PDC1HKmFtBll3A6l1BuYB9SjO4vJqRxdUO33q0zLMerDE+YBy8FIo51YkWyW27p27q3H
	 rXcA8ayQKp/Qm0naeqRR2emfzqZNNXTJm/ONjYYAQRmiBMWOsuXvImD+1PKpi4cDOi3kz
	 AbWKMEt+UTqLmJJ9Nmp1nMqTiV1MbYnvRH5dQO6Ht7LQq9NlESLqGr1HiubvGtWWzULHZ
	 UoddX8mu4Rkwx/M6r+YvXrob1AF6QyZiEsiwRU+E+KSAQBCPXm/J3Mtc9OZVOu/ACbA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6B2E1F00A10;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892262;
	bh=hwAHNi5xdqUlxBzl9ecIojdo70qkshzqw0jU4yxaseQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JObFokhcCyYFFro6Y3fXyDaEHdB0Tu7r4gOf6+T1VpEdX8isIOzOdb2HWsa3MZjEV
	 zhoA4BlAe6+GHyCNgeme8HoVnRnAPC79Lvrdx29nNFgqA+bx9DOQAMRyFG4MmKooRx
	 KqxKAZkAXxVvI/byRNSt2xO55GC8P9NnqQLQ2wvGdo3OHMeuur/19uEkLyGf3DXkeU
	 PmjjABqeoJ1qT0Q4bOMpA4Av45OsGryBNKI1XqSnzs632RZgnE2aVWpNm4pyE5DgJT
	 X2CN6VYyFUtB75/+uVhOyO5jGwPArz9znwT4tyCCZkBDBYIPO9M0/JGisULmH0omlc
	 Q3GxM2CyAb9Sw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4078351EC3;
	Thu, 10 Dec 2026 08:44:21 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Thu, 10 Dec 2026 03:44:23 -0500
Subject: [PATCH wireless-next 4/5] wifi: mt76: mt792x: disable the USB
 reset work before the device is freed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-b4-disp-8f62f040-v1-4-787a36f1a1dc@proton.me>
References: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
In-Reply-To: <20261210-b4-disp-8f62f040-v1-0-787a36f1a1dc@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Hao Zhang <hao.zhang@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Rong Yan <rong.yan@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, 
 Matthias Brugger <matthias.bgg@gmail.com>, Leon Yen <leon.yen@mediatek.com>, 
 linux-kernel@vger.kernel.org, Nelson Yu <nelson.yu@mediatek.com>, 
 Mingyen Hsieh <mingyen.hsieh@mediatek.com>, linux-wireless@vger.kernel.org, 
 Deren Wu <deren.wu@mediatek.com>, 
 Devin Wittmayer <lucid_duck@justthetip.ca>, 
 Quan Zhou <quan.zhou@mediatek.com>, Viktor Pashaiev <w.paszajew@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796892259; l=3288;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=7kXZsYXSN/xw/NQoQpfgF/4fsCXjz+gmLWJfAYwbu5g=;
 b=rKh3WkRy6TPMEMvccfeENvQO6xnIT/QyeOKiP8B2Ck2mTYSVScqrPTVSFXYTsUGsCdkvAJVs7
 /EVOjESDR7IAAVBzm2bOGh3A6Dyc2XfUqgpUkoSthu6Ser0N8iIGoTU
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

mt792xu_reset_work_cleanup() cancels usb_reset_work, but a control
request that fails later queues it again through the ctrl_timeout hook.
mt792xu_disconnect() still sends control requests after that call: in
mt76_unregister_device() and in the WFSYS reset that mt792xu_cleanup()
runs. If the work has not run by the time mt76_free_device() returns,
it runs on a freed device.

Disable the work instead of canceling it. No caller needs a USB reset
after mt792xu_reset_work_cleanup() runs: the two probe error paths and
mt792xu_disconnect() are tearing the device down. Print the "queueing
device reset" line only when the work was queued.

The work normally runs at once. The use-after-free was seen only with
a delay added to the work.

Fixes: e137e5fd245c ("wifi: mt76: mt792x: stop USB register access after bus hang")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Notes:
    Test 12 in the cover letter. The test delays the work with a 3 s
    msleep() (test only) before mt792xu_reset_work() first reads the device
    structure. Right before an unbind, the model stops answering the UHW
    requests (mt792xu_uhw_rr(), mt792xu_uhw_wr()). The WFSYS reset in the
    teardown sends the first such request. On wireless-next this gives
    "BUG: KASAN: use-after-free in mt792xu_reset_work+0xdd/0xf0". With 1/5
    to 4/5 and the same delay, the work does not run (kprobe on the work:
    0 hits, 1 without the series), there is no splat, and the log has
    "marking bus hung" without the "queueing device reset" line. One run
    each.
    A chip reset that is still running can also queue the work, from
    mt792xu_reset_on_bus_error(). 1/5 waits for that reset before
    mt792xu_reset_work_cleanup() runs. 1/5 also rejects later resets, so
    that path does not need this patch.
---
 drivers/net/wireless/mediatek/mt76/mt792x_usb.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
index d1979c461d43..46d04f22428a 100644
--- a/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
+++ b/drivers/net/wireless/mediatek/mt76/mt792x_usb.c
@@ -36,13 +36,12 @@ static void mt792xu_reset_work(struct work_struct *work)
 
 static void mt792xu_queue_usb_reset(struct mt792x_dev *dev, int err)
 {
-	if (!atomic_xchg(&dev->usb_reset_pending, 1)) {
+	/* schedule_work() fails once the teardown has disabled the work */
+	if (!atomic_xchg(&dev->usb_reset_pending, 1) &&
+	    schedule_work(&dev->usb_reset_work))
 		dev_warn(dev->mt76.dev,
 			 "USB transport access failed (%d), queueing device reset\n",
 			 err);
-
-		schedule_work(&dev->usb_reset_work);
-	}
 }
 
 static u32 mt792xu_bus_hung_rr(struct mt76_dev *mdev, u32 offset)
@@ -108,7 +107,10 @@ EXPORT_SYMBOL_GPL(mt792xu_reset_work_init);
 
 void mt792xu_reset_work_cleanup(struct mt792x_dev *dev)
 {
-	cancel_work_sync(&dev->usb_reset_work);
+	/* Every caller is tearing the device down. A control request that
+	 * fails from here on must not queue the work again.
+	 */
+	disable_work_sync(&dev->usb_reset_work);
 	atomic_set(&dev->usb_reset_pending, 0);
 }
 EXPORT_SYMBOL_GPL(mt792xu_reset_work_cleanup);

-- 
2.56.1



