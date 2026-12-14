Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D3DD606A32F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FgqhNsVR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0Pj0DAU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=; b=FgqhNsVRkUqadcAgPsWmCmJu+T
	9JJEtqGE+PL13k3kE+ltLmKaaJdrslYrAxyUnQWSsq5BqNOxL4mAOxD0SeDXQZRNlNEG89gyOnVVs
	9mdzdQid4c4pkeLhLgbjV31muV0kiziRS2Zmb+e1YBPL2sGQJF3lC5Hn6F/m7pXQvKvz0igL2Smfn
	0mrGZXMarbfXkHZW/4BEe/YJqN1GF+Z8qD0piNLyYeIb6vACAilBz1Oz6n0g7U9E09OCQ/6pbuq8P
	IjISGBDvrO9ddNRWZj52YdnOxvlOEjuu09y8oKyJAu/brBHlVeLNhLbYWqdStPFjVhtYCJ4+7hbgY
	mKb3KYUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9N6-00000008Itv-0iuL;
	Mon, 14 Dec 2026 16:57:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9N5-00000008IsD-1JaU;
	Mon, 14 Dec 2026 16:57:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 173E544788;
	Mon, 14 Dec 2026 16:57:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267475;
	b=PLMIXKRM0AHRvxj6cDKnizKKfWo9pjsRwdVIveBGycUxF3gCnAi/zExK5hZchkv74flW
	 Hw66paB5WsU9Ej9aSPp0cqZTKjMF59/yAK7xTrliNeBQVFhWZQiqj7oq5Ew2aRt2uycWC
	 Isbbs+DjKbWHFWrFbzwZCMyFY3YneMgeZi9i5xqm8bQosKrSYtW+X/RCW393oJDDqFTCX
	 Yetj0WJbGiQPpq/4mIxpU0PsE8hE2i4QPLapphaZJ0RNE7C0QM9YHbf/Q0NUObpaDZXXG
	 1diCQkVMkIvRPSxTiDBBNJ7jXuF3iiNHSrAvC237hEdUWxQTqIDSblKAa+w0b8B5tNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=;
	b=f4E7xWVguAEGJ3O9YGi+ojeMWSMpMhBnpsPl1GunFdujNzxmhFR3cKwR11Gry4TvfgxS
	 N0KaMdAY0w2zv3xSO6zzgHCjpV9qkqIsiBQRHcjp6JLaZsRy9Q46A2XK6mrtbfQnnDItA
	 FFlpI1oAk2udcObmiIa7nRTd9FNN58uKjDA7WZLEc5hu1iUvUHCuBx5oC9Eps6jjRslVk
	 7m1/+Xc0isqIbnVh9EURf3h03XzbwFk3BXwvWNTNLMc3TqWJjwSt5l2iI/CC5RzVeDv3P
	 c65Uk1INCF4pfl++Mm4q0FoGCf4y65s1AwbZVwomOvl6uONy6UD1ftijSzlkj/cv3Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A52D21F00936;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267474;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W0Pj0DAUqLT8M5++VZhF5qU5QLwhVsWgBEFWjCiOpzcSbTdVIqnxaK93rYYJ8I9GX
	 39WGSGoEku+50iy0C+ZcKFI0GHX4+x2cTTCWy67h/QugFzVlvJwq8v4jwGZL6AxqQp
	 jf+Mj3yR42Iyk9QQSUJPt+JXe8e7zJFu+5TmsFSeIvDSccwmYqjYINHMyN/G6FueME
	 ersztr0DHDmGdxE330kcM7tOiNp/FGsZulUDJg/I++QIxbJa62VmL9GvbqQA5eokzd
	 QXH3padA7GbVyyLh4OYMz70Zmn91lkSrouijenuMHH7p10x9cnJMSLtCT3EFZZvgIJ
	 VvD+Ozg3+Pkgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 383B253C71;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:53 -0500
Subject: [PATCH mt76 2/4] wifi: mt76: usb: destroy the page pool when the
 RX entry allocation fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-disp-5716648d-v1-2-1a1f97cb997e@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=1983;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=B4ov+Kj0dXwZGHwl0Knibu0Dnm8xVJGpnpxNDm8nIPI=;
 b=XCIP8V/0n+XoVCO2SY4NKedTD/acDV7MApwDoxO6P0hxqN1NqUyVsSqbGcVC3EDKZ0zVHWYoE
 +bgDVgTCVG5CsXLbigHJaGPiQ4QCAPhmlC+Fd35X8cN00bIGR/ateBf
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

mt76u_alloc_rx_queue() creates the queue's page pool and then allocates
the entry array. When that allocation fails, q->ndesc is still 0.
mt76u_free_rx() walks the queues with mt76_for_each_q_rx(), which skips
a queue with no descriptors, so the page pool is never destroyed.

Destroy it on that error path.

Fixes: 2f5c3c77fc9b ("wifi: mt76: switch to page_pool allocator")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. For N from 1 to 518, the driver is
bound with /proc/PID/fail-nth set to N on the task that writes "bind",
and with failslab's stack filter set to mt76u_alloc_rx_queue(): every
slab allocation below that function fails once. Two kprobe events
count the page pools created and destroyed.

The entry array is the allocation that fails at N = 3 (the MCU queue)
and at N = 264 (the main queue).

  before:  N = 3: one pool created, none destroyed. N = 264: two
           created, one destroyed
  after:   created = destroyed for every N

A test build that destroys the pool only for the main queue leaks at
N = 3 and not at N = 264.

No stable tag: the leak needs this allocation to fail at probe, and it
is one page pool per probe that fails there.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index a8e4fcdf893c..1ece9613bbad 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -816,8 +816,11 @@ mt76u_alloc_rx_queue(struct mt76_dev *dev, enum mt76_rxq_id qid)
 
 	spin_lock_init(&q->lock);
 	q->entry = devm_kzalloc_objs(dev->dev, *q->entry, MT_NUM_RX_ENTRIES);
-	if (!q->entry)
+	if (!q->entry) {
+		page_pool_destroy(q->page_pool);
+		q->page_pool = NULL;
 		return -ENOMEM;
+	}
 
 	q->ndesc = MT_NUM_RX_ENTRIES;
 	q->buf_size = PAGE_SIZE;

-- 
2.56.1



