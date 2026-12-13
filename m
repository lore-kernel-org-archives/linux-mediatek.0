Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D14A606A336
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 13:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FVJNHI5p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS1aFtDx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=; b=FVJNHI5pg1beNKkkhvj/eaptnb
	LvVFjp7PVIHfUeQB3/uRlDY4oUitAodTGFKAI1mF9eAQCaCakj5dxvJ16lhMruiH8fOSZT6nylJA9
	CcnVtVYPYba1yQOQdtrnmpIdLVEXrcWFZnRt4b6LatAcGGm1R+GJolVYFXLie/rZIv+dssUOkA01m
	LqPLiVnDGmPyvd1DWxKjSbZi1ohRSx0X2PVG/S+1btFNYVE2LiH6XvbC5ntpEeDT51Chk8ZNx0ETP
	875L8sG3WR9cbSkcjKV/80Z6PtrGJBQ7HBmdf/voEFprRVfhngfHCB7hErUcuk+yIlr7Hw4WujoEu
	5zB4n+QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwo-000000051OO-42mL;
	Sun, 13 Dec 2026 13:49:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjwd-000000051FI-2Bzn;
	Sun, 13 Dec 2026 13:48:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1BEF244572;
	Sun, 13 Dec 2026 13:48:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797169735;
	b=y21D9QnUoZaQvhByAsYAXKl2OOtt3lOsWmZ4kxMtkOeninNIMr7xeZ/c4+g1Bt/URAX4
	 DQUxUMQR24vVn0XWBF5f3GqF35D/hL0YD/iBvaCvv2YZ7v5kBTeKoltaOKpIP/zPdhfpp
	 flcpDBC4TKvGncA1PKMjAUjZfbI/VHczQxupYA+ZGJxr757UEGktg1z4M6mt7yyfP0U33
	 8hgpz6KPc9orB3YzVwREpRPl+xRPFn3vmBw6hHskhNtFlQ6+9Idi3Boch1GUN8PfYAoga
	 +X9FBXkSYO1v8YSPFn/q3Xz6/PbiiF8snTHNm2Bm5EPOeJX8Vr+HXfwwUUIFvS2BBkA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=;
	b=2YArCPQ9QUJd0obYN9DlqtpPq7HCyq8NPqkmclMb4jgeMdI0PXIMX5RdS6Qr9TfpJMS+
	 9ETUDsFdsnfl61Azpx1fA82ly3RB4xbk/e083DHZtD5jAhmI5zLmrgkSqFFVizu/74S6W
	 N/mMPiiQXIehbUufTOt5xTLGQ7Xe48BmdKhnUTO829xlZp/6/2cU1BRPMos8hxIwb9/tE
	 46CKIeTdMl9iqCtYSHjaSabvpkFPEmc9o/nX64ebXqoTaNK3Rf+5QYiKRbv2SQ4uNO/9S
	 7fhMImZfeZfC6NiccxDtNtbjFZw8YIF0fMLs5mC52xeknmYHfsXq5ZJLpSKfHUAGJUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AABD81F01565;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797169734;
	bh=I50HbyGNNtLwQBdyUwYHpxbYJmBfYIz67BG8goCwAFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XS1aFtDxhgoXWXcbf24W/S9ZPMMXXo1r9TkbLx4d3k0mnQ/U1RCSF6oT/Jmz8VJm9
	 F5AP4ZNQ3eIth2ClaIC+ae/6WE7xmb3kz/IiGSA+WSCtAkiYa/zeRaZDOITit1syIO
	 X5Vy1f44BaPnHUGpt3UgmXY/8mqFJ8n8HXXphPHgXfAxOHwazcXgrZdBM+jDVWtWII
	 ke3CuWyRalUwNt5nVTBeroSGm627E066K+XIeotSBfesm6zVSVVZO8pPdtPfONBHON
	 kez4eUfB1UgTovThDOAe52Z2la/ymB2uSPrYuthIS404IQjHFgVv6sMNowg/M4oesw
	 qZBwOB44Lq7Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B3AA534DF;
	Sun, 13 Dec 2026 13:48:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 13 Dec 2026 08:48:54 -0500
Subject: [PATCH wireless 3/6] wifi: mt76: usb: do not go past an RX URB
 that was not submitted
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-b4-disp-dc649372-v1-3-3dd14fffb92b@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797169731; l=4808;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=q7uvEVCreiIaXVFr3jhdBtg7oUqES50tYuSyCb9VqIY=;
 b=cL+sSVjwPPPwL+H1aIjOz5SjPXHrHCrhkq+h0ODyy8LLyfk10zFtT8SA+l9miVoed0ce461H1
 QA9zMvc6jGrBUWOd6+bhBT1/7bA2aIZac8IGCUtgMd6WDc1DpwH7GvX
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

mt76u_process_rx_queue() ignores the result of mt76u_submit_rx_buf().
When usb_submit_urb() refuses the URB, for example because the host
controller has no memory for it, the URB is off the queue and not in
flight. The next completion that reaches its slot triggers the warning
"rx urb mismatch", and that URB and every later one are dropped. RX is
dead until mt76u_resume_rx() runs, on a chip reset or a resume.

Put the URB back at the tail of the queue and stop, so the URBs behind
it are not submitted before it. Log the error, unless mt76u_stop_rx()
poisoned the URB or the device is gone. A later completion tries that
submit first. The URB is marked as holding no data, and a URB with no
data is not parsed. That also skips a zero-length transfer, which the
drivers with MT_DRV_RX_DMA_HDR parsed from what the buffer held before.

Fixes: b40b15e1521f ("mt76: add usb support to mt76 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter, with a hook that returns an error
in place of usb_submit_urb() for chosen RX URBs, and once with failslab
on the host controller's own allocation in dummy_urb_enqueue().

Before (1/6 and 2/6 applied), one refused submit: 127 URBs in flight,
"rx urb mismatch" once after 127 more completions, 128 frames delivered
and then none, the next MCU command times out and the chip is reset.

After, one refused submit: one "rx urb submit failed: -12" line, the
URB goes out at the next completion, 600 of 600 frames delivered, 128
URBs in flight afterwards, no "rx urb mismatch", no reset. The same
with 50 refused submits in a row (ten log lines, then the ratelimit),
with scatter-gather (300 two-buffer frames, each with its full length)
and on the MCU queue. The failslab refusal was run with 1/6 and 2/6
(the dead queue above) and with 1/6 to 4/6 (one log line, 600 of 600
delivered, no reset).

After, every submit refused: 128 URBs waiting, none in flight, no
"rx urb mismatch". If the error lasts until every other URB of the
queue has completed, nothing runs the queue again and RX stops until
mt76u_resume_rx(). Before this patch, a single refused submit did
that. 4/6 is for that case.

With the check for "no data" taken out, the refused URB is parsed a
second time: 301 frames handed up for 300 sent. With only the mark
taken out, the same happens, but only because the hook does not call
usb_submit_urb(), which clears actual_length itself before a host
controller can refuse. The mark is for the error returns in
usb_submit_urb() that come before that point.

-EPERM and -ENODEV put the URB back the same way and print nothing.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 34 ++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index 670f525be5f2..7dda45ed5cbc 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -580,6 +580,9 @@ mt76u_process_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
 	if (!test_bit(MT76_STATE_INITIALIZED, &dev->phy.state))
 		return;
 
+	if (!urb->actual_length)
+		return;
+
 	len = mt76u_get_rx_entry_len(dev, data, urb->actual_length);
 	if (len < 0)
 		return;
@@ -672,10 +675,33 @@ mt76u_submit_rx_buf(struct mt76_dev *dev, enum mt76_rxq_id qid,
 	return usb_submit_urb(urb, GFP_ATOMIC);
 }
 
+/* q->head waits for a URB that was not submitted, so it has to go out before
+ * the ones behind it. Put it back at the tail with nothing left to parse; the
+ * next completion runs the queue again.
+ */
+static void
+mt76u_requeue_rx_entry(struct mt76_dev *dev, struct mt76_queue *q,
+		       struct urb *urb, int err)
+{
+	unsigned long flags;
+
+	/* -EPERM: poisoned by mt76u_stop_rx(); -ENODEV: the device is gone */
+	if (err != -EPERM && err != -ENODEV)
+		dev_err_ratelimited(dev->dev, "rx urb submit failed: %d\n",
+				    err);
+
+	urb->actual_length = 0;
+
+	spin_lock_irqsave(&q->lock, flags);
+	q->tail = (q->tail + q->ndesc - 1) % q->ndesc;
+	q->queued++;
+	spin_unlock_irqrestore(&q->lock, flags);
+}
+
 static void
 mt76u_process_rx_queue(struct mt76_dev *dev, struct mt76_queue *q)
 {
-	int qid = q - &dev->q_rx[MT_RXQ_MAIN];
+	int err, qid = q - &dev->q_rx[MT_RXQ_MAIN];
 	struct urb *urb;
 
 	while (true) {
@@ -684,7 +710,11 @@ mt76u_process_rx_queue(struct mt76_dev *dev, struct mt76_queue *q)
 			break;
 
 		mt76u_process_rx_entry(dev, q, urb);
-		mt76u_submit_rx_buf(dev, qid, urb);
+		err = mt76u_submit_rx_buf(dev, qid, urb);
+		if (err) {
+			mt76u_requeue_rx_entry(dev, q, urb, err);
+			break;
+		}
 	}
 }
 

-- 
2.56.1



