Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1878606A6A0
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 13:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K60z1xhA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J55yIkum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XlFjyO32TsY8WQSHfeuVkFip31l8Rg4TNLXu8mFyPjs=; b=K60z1xhAS9YLTDuKiDT6bZrjEr
	D/HvJu/S/q1uNu7yXAFL3K0qMamXbJT6DOsiNXa9Wc007eRqRuDfzt3GKlf4a2PfnrcsMWvERPy1Q
	hM1135njT0pbuWhY5brj1Du1rI2VnSUuQFOt0wKdpmK4w2VAbzd69y1dDr6K/H5XMmivWVIFaBpj8
	IeXetG155ioPAQ3BGwM4f/oU6S5/4bUhLvWix4kUpGTZxWNo0xNBaeiVX3BYIqrvbQ8iaOlCw/WZ7
	6EUwzi/vPGsnzM/wasYk7EzHnxdQyutsFYncIZTNZaguqdLE7aopAQKNbKgq92uLsUUzcRIg7Azjn
	frzqvmag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwe-000000051GQ-26L9;
	Sun, 13 Dec 2026 13:48:56 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwc-000000051Eo-3IE6;
	Sun, 13 Dec 2026 13:48:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 286BA611C4;
	Sun, 13 Dec 2026 13:48:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169733;
	b=aViJ17JroN5qAgP/uBeSgKZB1qBi4TxgVhwS32nL58BLEjdcgr5QmQnMEZs/wurzW4lN
	 DwnVVA6s7787GtNnFg7uIep1rMAMTpovBrbdHTDnYvz3e3lb2A6pmoNkfkcTRZybMjdxA
	 c1HjhxnjCUXmInpaQd0TAUWZbY02h5Ohn4v8erz0TVRz3lCNzIJlpr8aLBaiNUJ61VkdG
	 G3HO+1NTZVMZEEX4c+1XKy1J6yNRRoF4uwlMh4JqU0GmRc19iMs4uysaEjjq8eky0NARr
	 NNB6FS9n3ySh8VRKBg6dW1eSOLkXW6sqV8bPVW1FwJB5rINaKOzlTESG1DbAXcNYAPQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169733;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XlFjyO32TsY8WQSHfeuVkFip31l8Rg4TNLXu8mFyPjs=;
	b=qSo42ME877C3Ff1IfDlQ2bY4+yYc9BeT1EO++Y/jPmcKiuMOqZQME1oe+AH3aqc3lrNR
	 gaOxYoXumRfn7GvP+DqoGxF055WVoLQXUF5GKfWVkTGs+efq+q1i5poJkoiTUx4jDKni2
	 vWfT7YWK1PwdTTC6hmnBKOQRlQht246bUKF0Iz/f2+IZqgWCSQAtsnEhdf8pVFkkuppI8
	 VlZHwoJwpyKAGAG7kN/DYCUXygHLgAzVtjq7wIBFl2o155UQpqrdjcr27uLkTqQQ+52rX
	 XpI8c/Eme1Wg2OPaVoDHkfApcRUATj56qY28fWweT44z57Twr8uVxncvmL8H198XcPQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 49F861F00936;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169733;
	bh=XlFjyO32TsY8WQSHfeuVkFip31l8Rg4TNLXu8mFyPjs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=J55yIkumzNOvKD0TCSKaelfUuyafrAHkLfc+SAAqhYHzt6xQMOkYT3oZLdDt9TxLk
	 Qn1AX4idflk2rdItCfYvKn6oSpQYBHaRTLrUMlJQOQ1ceoEeTRpYUN6FnDNb1pLrMV
	 OgUw28wQliOG2sgscnAoHeV46j9SgeG3NF9zlV3sKQCTCBuEjCLXOy/iWS1ejzJsO2
	 g/QwQsHR3HvEu2eBwP8n2dl5gFUzM/ikaqn9CSMat8NCBjNyMQX4TwVnv/oySFBbca
	 ilyB0+CVX211hFiBM2B1mfB5eXCIKirn0XigJ3SSLVBRum90e9zMvoOc8wyi/AaBre
	 Sb6ct4QL/A9Hw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CCCE9534D3;
	Sun, 13 Dec 2026 13:48:52 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:52 -0500
Subject: [PATCH wireless 1/6] wifi: mt76: usb: do not mark the end of an
 empty RX sg list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-disp-dc649372-v1-1-3dd14fffb92b@proton.me>
References: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
In-Reply-To: <20261213-b4-disp-dc649372-v1-0-3dd14fffb92b@proton.me>
To: Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Peter Chiu <chui-hao.chiu@mediatek.com>, 
 YuanZhe Liu <25031212351@stu.xidian.edu.cn>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>, linux-kernel@vger.kernel.org, 
 linux-wireless@vger.kernel.org, Shayne Chen <shayne.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=2251;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=eCawb6S1lp5l1kAjqVSSgxHbe2V1IC6kHbQt1PZ0BQI=;
 b=kkoxa12SQLEoIk0tbBkCTNVQE4k6mnLGWSyPGP330nmsuYP/AwJkRY4o0pMl6ZMA1CcrOxJjx
 y38oyyNnFa2DpF4za6B8RDoZhkeDrD0NbjCydWy9fi7TE6FlpKMIyH5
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

mt76u_fill_rx_sg() ends by marking the last entry of the sg list. When
the first allocation fails, the list is empty: sg_init_marker() is
called with a count of 0 and, since the count is unsigned, marks entry
UINT_MAX. On 64-bit that is a write far outside the URB. On 32-bit the
index wraps to the entry before the list, which is the end of the same
struct urb. It happens when the RX URBs are allocated at probe and when
a URB of the main RX queue is refilled.

Skip the marker when the list is empty. The function still returns
-ENOMEM, and probe then fails with that error.

Fixes: b40b15e1521f ("mt76: add usb support to mt76 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. With scatter-gather on and one page
allocation of the first fill made to fail (fail_page_alloc with a stack
filter on mt76u_alloc_queues(), then again with a test hook):

  before: probe ends in a page fault with the instruction pointer in
          mt76u_refill_rx() (mt76u_fill_rx_sg() is inlined there).
          With the hook the fault address was checked: it is the KASAN
          shadow of urb->sg + 0xffffffff * 32
  after:  probe fails with -ENOMEM and prints nothing else

Before the patch, the same fault happens at run time, when the first
buffer of a refill cannot be allocated. Without scatter-gather, the
function is not used and probe fails with -ENOMEM before and after.

The 32-bit case is from reading the code; nothing 32-bit was run.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index f6464315e374..5da342d21a42 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -361,7 +361,8 @@ mt76u_fill_rx_sg(struct mt76_dev *dev, struct mt76_queue *q, struct urb *urb,
 
 	urb->num_sgs = max_t(int, i, urb->num_sgs);
 	urb->transfer_buffer_length = urb->num_sgs * q->buf_size;
-	sg_init_marker(urb->sg, urb->num_sgs);
+	if (urb->num_sgs)
+		sg_init_marker(urb->sg, urb->num_sgs);
 
 	return i ? : -ENOMEM;
 }

-- 
2.56.1



