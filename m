Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FA3606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 11:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e8GAv42l;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqT9gUZs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mwzGDZiSWQ1WXk59Gwa1HjJyDH/xbHVXILo0BltvwHc=; b=e8GAv42lKusymC22bvo+lVRaTw
	8e57e/nSNf6vYd9V1XU/BqMwcO5Qv3ep3qSSrriyyuEX9ouZkafuPSXUigugbAru+/JSuMNOi9xUX
	DxLxvI7cDqoxdDo0klIIwTaegYzpUh92YdLLXIPVL9qE6kOrG6GXaroUGeBygFIPHtqIFtcwdGBtx
	Ud/YZoMfvrMVPWoUAKwet8r+ZEo+ePbQ1sam8UXoI6wlU/rvZhExr/Ck7jm1lpq2cm6tysNHP55ES
	SKlysj5uAOGVb4EkXw7yyfGwwOeSJHdynLunMOIXUksa7LBLMa7836W/UzkzALOYUBBoqG4Ikmcex
	MEOzJywQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci5C-00000004mDm-2QHU;
	Sun, 13 Dec 2026 11:49:38 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci4z-00000004m9R-1FCs;
	Sun, 13 Dec 2026 11:49:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AD0BF449E9;
	Sun, 13 Dec 2026 11:49:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61E901F01563;
	Sun, 13 Dec 2026 11:49:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162564;
	bh=mwzGDZiSWQ1WXk59Gwa1HjJyDH/xbHVXILo0BltvwHc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BqT9gUZsY+DBMiAEx8cE3tilAsrze4hKMKeP2OsYZAsw7luESdOISAD0/oxlt2PMg
	 X9iLLBP6ciTUWWfGW3czgtq9dj5pw1iGygOCo40MpPCDkuAT5J0F7mI+s8Jm+esKYR
	 YV59mdUUq095dlD3s8hMltKi3FnmG23jrvcsP4zAztLoNaApktJ+lU7I8mVAZXaj0c
	 nB7oSfwY/SFz/MMruChW6rIwDUhAMZGCGYQ8Kz6gfeqdVZTHfSQKwQbuYZIoLHmThr
	 TNsSFK0vUqwYlzSyIjt6tTfnVIWJXsn1MJiiB93RpcFfDoYfk0Qeul6wu+Ay4xiZ2M
	 OagFAJSOzFEqw==
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
From: netdev-bot+sashiko@kernel.org
To: jackbb_wu@compal.com
Cc: loic.poulain@oss.qualcomm.com, ryazanov.s.a@gmail.com,
 johannes@sipsolutions.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 kuba@kernel.org, pabeni@redhat.com, wen-zhi.huang@mediatek.com,
 shi-wei.yeh@mediatek.com, Minano.tseng@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, robert_yu@compal.com, Jeff_Chang@compal.com,
 edumazet@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-doc@vger.kernel.org
Date: Sun, 13 Dec 2026 11:49:22 +0000
Message-ID: <179716256298.3136.3191402899847603442@kernel.org>
In-Reply-To: <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>
References: <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mtk_cldma_start_xfer()
  (drivers/net/wwan/t9xx/pcie/mtk_cldma.c, line 807) calls…
- [Low] The commit message does not describe user-visible behaviour of
  the transaction layer and teardown code this patch adds.
- [Low] The comment in mtk_cldma_rx_done_work()
  (drivers/net/wwan/t9xx/pcie/mtk_cldma.c, line 304) says '-ENXIO means…

--

net: wwan: t9xx: Add control DMA interface

This adds the CLDMA driver for the t9xx control plane: GPD rings for TX
and RX, a TRB service layer that feeds the rings, and a reset and re-arm
path for queues that do not stop. Probe now attaches the transaction
context to the control plane through mtk_pci_dev_init() and
mtk_pci_dev_exit(). Bringing the queues up is left to later patches.

> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma.c b/drivers/net/wwan/t9xx/pcie/mtk_cldma.c
> new file mode 100644
> index 0000000000000..9843c9776a0e7
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma.c

[ ... ]

> +static void mtk_cldma_rx_done_work(struct work_struct *work)
> +{

[ ... ]

> +	ret = mtk_cldma_check_rx_req(drv_info, rxq);
> +	if (!ret)
> +		goto again;
> +
> +	/* -ENXIO means the queue has no start address programmed, which is
> +	 * exactly what a restart installs, so consume need_restart first.
> +	 * Only the resume below is skipped in that case.
> +	 */
> +	mutex_lock(&drv_info->rearm_lock);
> +	if (!rxq->need_exit) {
> +		if (atomic_xchg(&rxq->need_restart, 0)) {
> +			if (!mtk_cldma_rxq_restart(drv_info, rxq)) {
> +				atomic_set(&rxq->need_restart, 1);
> +				mutex_unlock(&drv_info->rearm_lock);
> +				goto again;
> +			}
> +		} else if (ret != -ENXIO) {
> +			mtk_cldma_resume_queue(drv_info, DIR_RX, rxq->rxqno);
> +		}
> +	}
> +	mutex_unlock(&drv_info->rearm_lock);
> +
> +	if (ret == -ENXIO)
> +		goto out;

[Severity: Low]
Is the comment above accurate on either point?

mtk_cldma_check_rx_req() returns -ENXIO whenever
mtk_cldma_get_rx_curr_addr() returns 0. That covers three cases.

The first is that the queue has no start address.

The second is that the high word of the cursor is still changing after
RX_CURSOR_READS reads. In that case the queue is programmed and running:

drivers/net/wwan/t9xx/pcie/mtk_cldma_drv.c:mtk_cldma_get_rx_curr_addr() {
    ...
	do {
		if (i++ == RX_CURSOR_READS)
			return 0;
    ...
}

The third is that either half reads all-ones on link loss.

On -ENXIO, the goto out above also skips mtk_cldma_rx_check_again(). So
more than the resume is skipped.

In the unstable-cursor case, the worker has just re-armed GPDs but sends
no RESUME. Suppose the engine stops on the unarmed GPD at that moment
and the latched XFER_DONE does not run the worker again. Could RX on
this queue then stall?

The RX side also never starts recovery itself. mtk_cldma_hw_recovery()
is only reached from the TX submit path.

The comment and the code are unchanged at the end of the series.

> +
> +	if (mtk_cldma_rx_check_again(rxq))
> +		goto again;
> +	goto out;

[ ... ]

> +/* A zero TX start address means the block lost its configuration and the
> + * start addresses of all its queues; every queue is re-armed, as after a
> + * reset.
> + */
> +static int mtk_cldma_hw_recovery(struct cldma_drv_info *drv_info, u32 qno)
> +{
> +	u64 val;
> +
> +	dev_err_ratelimited(drv_info->mdev->dev,
> +			    "CLDMA%d lost its queue state, re-initializing\n",
> +			    drv_info->hw_id);
> +
> +	mtk_cldma_rearm_queues(drv_info);

[Severity: Medium]
mtk_cldma_start_xfer() calls this when one TX queue's UL_START_ADDR
reads 0. Nothing resets the instance or stops any queue before
mtk_cldma_rearm_queues() runs.

The re-arm then does the following:

- rewrites the IP-global UL/SO configuration through
  mtk_cldma_drv_init()
- reprograms the start address of every published TX queue
- issues UL_START on each queue with tx_started set and a device-owned
  GPD, without reading UL_STATUS:

	if (READ_ONCE(txq->tx_started))
		mtk_cldma_start_queue(drv_info, DIR_TX, i);

- sets need_restart on every RX queue, so mtk_cldma_rxq_restart() later
  writes SO_START_ADDR and issues SO_START without a stop.

mtk_cldma_rearm_queues() seems to assume that all queues are idle. In
mtk_cldma_txq_free() and mtk_cldma_rxq_free(), that is only true after
mtk_cldma_drv_reset().

A zero start address on one queue may not mean the other queues have
stopped. In that case, could a still-running TX queue get a new start
address and a START on the GPD it is sending? The modem could then
receive that control message twice, or the engine could behave in an
undefined way.

For comparison, the t7xx driver uses the same zero-address check. It
reprograms only the affected queue, and issues START or RESUME only
when the queue status reads inactive.

At the end of the series, mtk_cldma_rxq_restart() calls
mtk_cldma_stop_queue() first ("The engine may still be walking the
ring"). The TX re-arm still issues START with no stop or status check.

[ ... ]

> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c
> new file mode 100644
> index 0000000000000..877417907bd23
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_trans_ctrl.c

[ ... ]

> +int mtk_pcie_hif_submit_skb(struct mtk_md_dev *mdev, struct sk_buff *skb, bool force_send)
> +{

[ ... ]

> +	if (trb->cmd == TRB_CMD_DISABLE) {
> +		struct sk_buff *last_enable = NULL;
> +		struct sk_buff_head *list;
> +		struct sk_buff *iter;
> +		unsigned long flags;
> +
> +		/* A disable may overtake queued data, so teardown does not
> +		 * wait for a TX backlog, but it must never overtake a pending
> +		 * ENABLE for the same queue: a DISABLE consumed before its
> +		 * ENABLE closes nothing while the ENABLE then arms rings
> +		 * nobody owns.
> +		 */
> +		list = &trans->trans_list[que->hif_id].skb_list[que->txqno];
> +		spin_lock_irqsave(&list->lock, flags);
> +		skb_queue_walk(list, iter) {
> +			if (((struct trb *)iter->cb)->cmd == TRB_CMD_ENABLE)
> +				last_enable = iter;
> +		}
> +		if (last_enable)
> +			__skb_queue_after(list, last_enable, skb);
> +		else
> +			__skb_queue_head(list, skb);
> +		spin_unlock_irqrestore(&list->lock, flags);

[Severity: Low]
This isn't a bug, but the commit message does not describe a few
user-visible behaviours added here.

A DISABLE is queued ahead of pending TX TRBs. Once it succeeds,
mtk_ctrl_trb_handler() completes every following TRB with -EIO, up to
the next ENABLE:

	err = mtk_ch_status_check(trans, skb);
	if (!err) {
		kick = true;
		if (trb->cmd == TRB_CMD_DISABLE)
			mtk_ctrl_ch_flush(skb_list, true);
	}

So at close, writes the port layer has already accepted are discarded
instead of sent.

The usr_cnt counting in mtk_ch_status_check() relies on callers
issuing a DISABLE after every ENABLE failure except -EBUSY. That rule
is only stated in a code comment, and the callers arrive in later
patches.

After the reset, the second mtk_cldma_stop_queue() can also time out.
mtk_cldma_txq_free() and mtk_cldma_rxq_free() then leak the ring and
its mapped buffers, which are still a live DMA target:

	dev_err(mdev->dev, "TX queue %u cannot be stopped, leaking its ring\n",
		txqno);
	return;

The commit message describes the reset escalation but not this outcome.

Could the changelog mention these? The later "net: wwan: t9xx: Add FSM
thread" commit describes the leak. Nothing in the series describes the
DISABLE ordering or the data drop.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-t9xx_driver_v1-v15-0-14d1ca382e75%40compal.com

