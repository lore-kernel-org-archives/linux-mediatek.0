Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58571606A688
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 13:49:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUP31gQs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlEus7sO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Gla2ZsRG5gO7VmR34aBky4q6t9Se4TfLrPq1GF3CNXM=; b=YUP31gQs9EqNzpt0MNSLrzYaUL
	la97d7aGOkRUreSP8d9SoLa7043mFlmIAbQLgQYs9A+55PuzA0C1UpH7r5Xh/gqz+50dVcvL6AHKj
	vXAeN5WVAgw32p4dY+EFtbMpPD2adu7WCf1SPvIYHWoC8QK//ssFUZZp2cfJVdfumKscJAxruCI2a
	ikVWlLiqD2kBdVSLw497IxxC8W+H6upHxEZbgHku2TjVbMDTLpetezdxdwJOXfgW1BO/hgZ98jDRJ
	oxAJvKUxIGlfHZ+kdsKlvQKRwtDwc7mJ8LttFDevijUB1iJ+V5E+FoorCaVGkLVRbl0fGtOKdjumH
	g28dtgVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwx-000000051Xa-478W;
	Sun, 13 Dec 2026 13:49:15 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwe-000000051Fi-1RVy;
	Sun, 13 Dec 2026 13:48:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D6C3444FF6;
	Sun, 13 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169735;
	b=3jHb8/a/chtByF6TFYvTRF3ONwDrqpvSM/nTar8Yo/Aimt5+R+I/j2jub8NYt5Ju6mmB
	 Z6MhMjQYk+KVabPyexwDIFaYUkr5T6xz36J+sxkkaTYLMYzpKxF56D7hthLSGxBkBvFAF
	 iSRYqI4je77J5DJi9HbrwRJ9D60OVhpSUDiH7NmsV/C/ZAMqL69hNBjAClfWK78tFTW2V
	 1w4UFPNdWieLNdHkbS/YwAvs/6th6vWXBbgfFxl5v21QlQK+NzvIDPbVS88H3yAZbgATK
	 ZSdspef/vNj51rGVuGPwGdgOSJ8GFSpqtameWW7lYKtBCefiZu5OZmlITpHpuMCy6Gg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Gla2ZsRG5gO7VmR34aBky4q6t9Se4TfLrPq1GF3CNXM=;
	b=JF794z9kqNhAdrz64xMCniuSAXuL6a/G1ZJseHHFc0ysJPC2FlYgb/y+vmqcv/4PsNmo
	 kjzMzkgXm38SsQzJO7/+aq1dVjR2v73KQHASAdCSBsiGBs9bNB5yUfd+7YI98DnJvSSOF
	 0gUm4C/jFKRI34lP5fWvZpqLmrUnBLXML7F9XKMsghxYDxnQahWn7vxBv5UhTI4iDEnbB
	 Aj6Ne6XN6JwjO4wUzXch4S86/Bfj3ckcMSWOCIWZm6VangDUQsMZm+Zjp3e2LShWCZ5Z2
	 wwfNCezq/y6WPwL/gtCaOnFpOer7zfLK8+VaT4QIpxktqrPkssdMnTgviuaCmgnG/gA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 53D641F01562;
	Sun, 13 Dec 2026 13:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169735;
	bh=Gla2ZsRG5gO7VmR34aBky4q6t9Se4TfLrPq1GF3CNXM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JlEus7sOj4bET5qqMMd3ijXxVFRWNs/PDfT13Uz2cMuY4ZrnZPY2I+ZkGynh+43D+
	 FCS40ZVsyQtg9+o1InxstELK2iA4hoXS8lT7WdwrxtZOD72Fj1O3/m/m/orQUTChRS
	 ybHyy/ui3BJvOeo4f8ZAx4AD2Q4Kv12dTV11Tc2tQYMo3B6HDrDKvu8Q4fJkpIbcru
	 wquth6rR45AuxSU2HyTNYPcND3c7IMcTyfSqLv1THnfg+d3380mQ04Q8a15LfdB+Qq
	 0ibDyFuTCrs/NLwk1v6O0UADIGOp2XBiBLuGuvyVAAJ6jFkFPBpRZ5H/ckt+0gk4B2
	 XodsR0MOCa0VQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D489C534EB;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:57 -0500
Subject: [PATCH wireless 6/6] wifi: mt76: usb: do not limit the RX buffers
 to ZONE_DMA32
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-disp-dc649372-v1-6-3dd14fffb92b@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=4802;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=gAAuQOuk9oUJu4xQHNiFix/LkwmeR1EtMxMvqNeZivg=;
 b=LBe9et4XbtlKXmI6vyZucIqbvfpOQu0bk5fxe0RSld/58vaezfy19EH1GoXcPCftMvE6qbXE+
 6EAbCHu7PBvCV9WL9V5L5ZQ7uoRp4FU9LubqwJZO3Eqm7J+Gmfc2ylJ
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

Since commit a9730354ca26 ("wifi: mt76: use GFP_DMA32 for page_pool
buffer allocation"), mt76_get_page_pool_buf() asks for GFP_DMA32 for
every caller, USB included. The flag was added for WED offloading,
which is mmio only. The USB page pools do no DMA mapping: the USB core
maps the buffers for the host controller, through the IOMMU, or through
swiotlb when the controller cannot reach them, as it does for the TX
skbs. With the flag the RX buffers can only come from ZONE_DMA32 and
ZONE_DMA, so on a machine with memory above 4 GiB the atomic allocation
fails when those two are low, however much is free in the other zones.

Allocate the USB RX buffers with page_pool_dev_alloc_frag(), as before
that commit. mt76_get_page_pool_buf() and its other callers are not
changed.

Fixes: a9730354ca26 ("wifi: mt76: use GFP_DMA32 for page_pool buffer allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, on a VM with memory above 4 GiB.

Where the buffers are, with scatter-gather: with 1/6 and 2/6 alone, all
640 buffers of the two RX queues are in ZONE_DMA32; with the series,
all in ZONE_NORMAL.

With ZONE_DMA32 and ZONE_DMA used up by a test module, and ZONE_NORMAL
left alone:

  probe, with scatter-gather:
    with 1/6 and 2/6 alone:  -ENOMEM
    with the series:         it works
  1000 frames whose pages a test hook keeps (as full socket queues
  would), while the zones are held, without scatter-gather:
    without the series:      all 128 buffers of the main RX queue are
                             lost, the MCU command times out, and
                             after the chip reset KASAN reports a
                             null-ptr-deref in dummy_timer(), where
                             the host controller copies into the
                             URB's buffer
    with 1/6 and 2/6 alone:  935 are dropped and no URB is lost
    with the series:         none is dropped

The cost falls on a host controller that cannot reach a page
above 4 GiB. With an IOMMU the USB core maps the buffer; with swiotlb
the buffer is bounced, which copies it twice for each transfer on such
a controller. With neither (on x86: iommu=off, memory above 4 GiB and
a 32-bit controller), usb_hcd_map_urb_for_dma() fails and the submit
is refused with -EAGAIN: probe fails at the first RX submit, or RX
stops later at the first buffer from above 4 GiB. This was also true
before a9730354ca26, and it is true for the TX skbs today. dummy_hcd
maps nothing, so this side was read, not run.

This patch does not apply without 2/6.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 95b7ce493f2a..32c75ce830e3 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -333,6 +333,18 @@ mt76u_set_endpoints(struct usb_interface *intf,
 	return 0;
 }
 
+/* The USB core maps the buffers for the host controller: no zone limit */
+static void *mt76u_rx_get_buf(struct mt76_queue *q, u32 *offset)
+{
+	struct page *page;
+
+	page = page_pool_dev_alloc_frag(q->page_pool, offset, q->buf_size);
+	if (!page)
+		return NULL;
+
+	return page_address(page) + *offset;
+}
+
 static int
 mt76u_fill_rx_sg(struct mt76_dev *dev, struct mt76_queue *q, struct urb *urb,
 		 int nsgs)
@@ -341,9 +353,9 @@ mt76u_fill_rx_sg(struct mt76_dev *dev, struct mt76_queue *q, struct urb *urb,
 
 	for (i = 0; i < nsgs; i++) {
 		void *data;
-		int offset;
+		u32 offset;
 
-		data = mt76_get_page_pool_buf(q, &offset, q->buf_size);
+		data = mt76u_rx_get_buf(q, &offset);
 		if (!data)
 			break;
 
@@ -372,13 +384,13 @@ mt76u_refill_rx(struct mt76_dev *dev, struct mt76_queue *q,
 		struct urb *urb, int nsgs)
 {
 	enum mt76_rxq_id qid = q - &dev->q_rx[MT_RXQ_MAIN];
-	int offset;
+	u32 offset;
 
 	if (qid == MT_RXQ_MAIN && dev->usb.sg_en)
 		return mt76u_fill_rx_sg(dev, q, urb, nsgs);
 
 	urb->transfer_buffer_length = q->buf_size;
-	urb->transfer_buffer = mt76_get_page_pool_buf(q, &offset, q->buf_size);
+	urb->transfer_buffer = mt76u_rx_get_buf(q, &offset);
 
 	return urb->transfer_buffer ? 0 : -ENOMEM;
 }
@@ -530,10 +542,11 @@ mt76u_build_rx_skb(struct mt76_dev *dev, void *data,
 static int
 mt76u_rx_get_bufs(struct mt76_queue *q, void **bufs, int nbufs)
 {
-	int i, offset;
+	u32 offset;
+	int i;
 
 	for (i = 0; i < nbufs; i++) {
-		bufs[i] = mt76_get_page_pool_buf(q, &offset, q->buf_size);
+		bufs[i] = mt76u_rx_get_buf(q, &offset);
 		if (!bufs[i])
 			goto error;
 	}

-- 
2.56.1



