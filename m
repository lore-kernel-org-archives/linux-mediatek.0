Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27011606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 11:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GBVUylbQ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nX4IeXT0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=F4UTLSnU9P0wZZ6Vk4U/HDDV0yHYzE0MTwx13KHY0qA=; b=GBVUylbQXPaMfchATHMlgpsk13
	U7/D84mMne+DNWqegkVemF0mQOEDCyA0CKg8iNH+kpr/FFLY2TDgXfjgdwYXIEYc+dRXy/U+cQC62
	eoJqQ1ZIge5Hr8MRATCHN7g76arBr7TGqMJmnMTPTgZkb7Tg5ZtlEihS1ufvp6Az1Xb1MIBFq+Dfh
	DnK1F0K2ED3PJLNzmCGKY9NjDJqgCwTPBs/0Qw3obeenWYj2xO08plOE/+ldMB7PTIKYwdkRbvrpN
	qUr6fqGj7r59/mAlwUEQbZm43BeTpNZZcydJOddJL1bCOpb0U9+NwA2hyUVkbC9/07EJYKJJGSBnA
	YYzxjGaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci5N-00000004mK3-3XRy;
	Sun, 13 Dec 2026 11:49:49 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci51-00000004m9i-0n2Y;
	Sun, 13 Dec 2026 11:49:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9EFAA60E93;
	Sun, 13 Dec 2026 11:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A24A1F00936;
	Sun, 13 Dec 2026 11:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162566;
	bh=F4UTLSnU9P0wZZ6Vk4U/HDDV0yHYzE0MTwx13KHY0qA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nX4IeXT0LQY9uApc6cOYomwihmDOXK94yKGjz/4jhm2vDdUqAqlS88+4XlwvjPR2U
	 cL+l+glxrIqm9sIKHcpnFR0YL9AH14mdNcDhOIydiXiuNAtZoZsJnvaXSCdh5g7W+Q
	 jgQkrlwrNX4CQ/xorMKorXSZ8QSKXqSQ/IF3S9tJVQDPEl0RfJgdtYKsXsMQ0S6e6d
	 9yqIiYr2OW7wykQCu6LL5Bqi0X0ewboh3QTqoY9qCO08PSb3d48XsSnJCGu3HMpeFv
	 CiECVVb39hBeBABOklM1V2fHNj8Xgwn1ruO0yME+7M+McBfYwlKoMCm0sYpkUa0nn2
	 7RluWftrteHmQ==
Subject: Re: [PATCH net-next v15 5/6] net: wwan: t9xx: Add FSM thread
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
Date: Sun, 13 Dec 2026 11:49:24 +0000
Message-ID: <179716256474.3136.17620304443646719660@kernel.org>
In-Reply-To: <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com>
References: <20261209-t9xx_driver_v1-v15-5-14d1ca382e75@compal.com>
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

- [Medium] The error-recovery paths unmask QUEUE_ERROR again without
  clearing status latched while the source was masked.
- [Low] mtk_fsm_startup_act() (drivers/net/wwan/t9xx/mtk_fsm.c) decides
  READY from two fields that are not read as one snapshot.
- [Low] Kept only because requires_validation is set; the baseline
  decision is false.

--

net: wwan: t9xx: Add FSM thread

This adds an FSM kthread that processes device and OS events for the t9xx
WWAN driver in order. It also wires the HS1/HS2/HS3 runtime feature
handshake into the FSM. CLDMA bring-up and teardown are now driven by FSM
state transitions, and CLDMA interrupt handling with queue error recovery
through err_work is added.

> diff --git a/drivers/net/wwan/t9xx/mtk_fsm.c b/drivers/net/wwan/t9xx/mtk_fsm.c
> new file mode 100644
> index 0000000000000..0b4119ccb6e39
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_fsm.c
> @@ -0,0 +1,1037 @@

[ ... ]

> +static void mtk_fsm_idle_evt_handler(struct mtk_md_dev *mdev,
> +				     u32 dev_state, struct mtk_md_fsm *fsm)
> +{
> +	u32 dev_cfg = dev_state >> DEVICE_CFG_SHIFT & DEVICE_CFG_REGION_MASK;
> +	int hs_id;
> +
> +	if (dev_cfg == DEV_CFG_MD_ONLY)
> +		WRITE_ONCE(fsm->hs_done_flag, FSM_F_MD_HS_START | FSM_F_MD_HS2_DONE);
> +	else
> +		WRITE_ONCE(fsm->hs_done_flag, FSM_HS_START_MASK | FSM_HS2_DONE_MASK);
> +
> +	/* Only an IDLE reached from an earlier stage starts a new boot's
> +	 * handshake round; another report within IDLE queues nothing.
> +	 */
> +	if ((fsm->last_dev_state & REGION_BITMASK) != DEV_STAGE_IDLE) {
> +		WRITE_ONCE(fsm->boot_seq, fsm->boot_seq + 1);

[ ... ]

> +static int mtk_fsm_startup_act(struct mtk_md_fsm *fsm, struct mtk_fsm_evt *event)
> +{

[ ... ]

> +	/* A side's HS2 counts only while the boot count recorded with its
> +	 * last HS1 is the current one.  The count is read once: if READY
> +	 * is entered below, a boot counted after this read is handled as
> +	 * one that follows READY.
> +	 */
> +	boot_seq = READ_ONCE(fsm->boot_seq);
> +	for (hs_id = 0; hs_id < HS_ID_MAX; hs_id++) {
> +		if (fsm->hs_info[hs_id].boot_seq != boot_seq)
> +			fsm->fsm_flag &= ~fsm->hs_info[hs_id].fsm_flag_hs2;
> +	}
> +	hs_done_flag = READ_ONCE(fsm->hs_done_flag);
> +	if ((fsm->fsm_flag & hs_done_flag) == hs_done_flag) {
> +		to_state = FSM_STATE_READY;
> +		mtk_fsm_switch_state(fsm, to_state, NULL);
> +	}

[Severity: Low]
Can READY be entered here with a boot_seq from one boot and an
hs_done_flag from the next?

mtk_fsm_idle_evt_handler() runs from mtk_mhccif_isr_work() on
system_highpri_wq and holds only mhccif_lock. It stores hs_done_flag first
and boot_seq second. mtk_fsm_startup_act() loads them in the opposite
order, and no lock or barrier covers both.

Suppose boot N needs both sides and MD's HS2 has just been handled:

FSM thread                          MHCCIF work
boot_seq = READ_ONCE(boot_seq)
  /* N, no HS2 flag cleared */
                                    /* IDLE of boot N+1, MD-only */
                                    WRITE_ONCE(hs_done_flag, MD only)
                                    WRITE_ONCE(boot_seq, N + 1)
hs_done_flag = READ_ONCE(hs_done_flag)
  /* MD-only mask */
-> FSM_STATE_READY

At that point fsm_flag already holds FSM_F_MD_HS_START and
FSM_F_MD_HS2_DONE. READY is entered even though the SAP handshake of
boot N never finished.

After that, the HS1 of boot N+1 is refused because the state is neither ON
nor BOOTUP. The modem then stays down until the device is rebound.

The commit message says READY is decided "against a count read once
there". In this case the count belongs to boot N and the requirement mask
belongs to boot N+1. Would updating and reading both fields under one lock,
or packing them into one word, close this?

> diff --git a/drivers/net/wwan/t9xx/pcie/mtk_cldma.c b/drivers/net/wwan/t9xx/pcie/mtk_cldma.c
> index 9843c9776a0e7..8e6e9d22d6422 100644
> --- a/drivers/net/wwan/t9xx/pcie/mtk_cldma.c
> +++ b/drivers/net/wwan/t9xx/pcie/mtk_cldma.c

[ ... ]

> @@ -461,20 +660,28 @@ static void mtk_cldma_rearm_queues(struct cldma_drv_info *drv_info)
>  		if (txq) {
>  			spin_lock(&txq->ring_lock);
>  			req = txq->req_pool + mtk_cldma_tx_start_idx(txq);
> -			mtk_cldma_setup_start_addr(drv_info, DIR_TX, i,
> -						   req->gpd_dma_addr);
> -			if (READ_ONCE(txq->tx_started)) {
> -				/* An XFER_DONE may have been lost in the reset;
> -				 * without this free_idx never advances.
> +			if (txq->is_stopping) {
> +				/* Its stop failed: it gets no start address
> +				 * and is not started; its requests are kept.
>  				 */

[Severity: Low]
After an instance reset, does anything re-check a TX queue that a failed
stop in mtk_cldma_err_tx_one() left with is_stopping set?

The reset comes from mtk_cldma_txq_free()/mtk_cldma_rxq_free() timing out
on another queue, or from mtk_cldma_hw_recovery(). In
mtk_cldma_rearm_queues() such a queue gets no start address and is not
started. is_stopping stays set, and its HWO descriptors are not flushed.

An RX queue with stop_failed set behaves the same way.
mtk_cldma_rx_done_work() skips the restart that mtk_cldma_rearm_queues()
requests:

	if (!rxq->need_exit && !rxq->stop_failed) {

The channel keeps returning -EPIPE until it is closed. Close stops the
queue again and releases the ring.

This looks intentional. The commit message says a TX queue "keeps its
requests and refuses new ones" and an RX queue is "neither restarted nor
resumed until its channel is closed". mtk_cldma_dev_exit() also notes that
the reset is "Not guaranteed to stop the engine".

Could mtk_cldma_stop_queue() be retried on these queues after the reset so
they can recover? Or is staying down until close the intended behavior?

> +			} else {

[ ... ]

> @@ -957,15 +1326,100 @@ static void mtk_cldma_txq_flush(struct cldma_drv_info *drv_info,

[ ... ]

> +static void mtk_cldma_err_tx_one(struct cldma_drv_info *drv_info, u32 qno)
> +{

[ ... ]

> +	spin_lock(&txq->ring_lock);
> +	WRITE_ONCE(txq->tx_started, false);
> +	spin_unlock(&txq->ring_lock);
> +	mtk_cldma_txq_flush(drv_info, txq, -EPIPE);
> +
> +	spin_lock(&txq->ring_lock);
> +	txq->is_stopping = false;
> +	spin_unlock(&txq->ring_lock);
> +	mutex_unlock(&drv_info->rearm_lock);
> +	/* handled: re-arm what the ISR left masked */
> +	mtk_cldma_unmask_intr(drv_info, DIR_TX, qno, QUEUE_ERROR);
> +}

[Severity: Medium]
Can a QUEUE_ERROR that latched behind the mask fire as soon as it is
unmasked here?

mtk_cldma_isr() clears the queue's QUEUE_ERROR status and leaves it
masked. Its comment says "a queue still in error would raise it again as
soon as it is unmasked". The queue stays in error until the
mtk_cldma_stop_queue() call in mtk_cldma_err_tx_one() returns. The comment
in mtk_cldma_txq_alloc() states that "A masked source still latches its
status".

mtk_cldma_txq_alloc() checks and clears that status before it unmasks.
This path does not, so an error latched during the stop would run
mtk_cldma_err_tx_one() a second time.

By then is_stopping is clear and rearm_lock has been dropped. The trb
thread may already have gone through mtk_cldma_submit_tx() and
mtk_cldma_start_xfer() and restarted the queue.

The second pass stops the queue again. mtk_cldma_txq_flush(..., -EPIPE)
then fails every new request still marked HWO, although the device
reported no error for them.

mtk_cldma_rxq_restart() has the same pattern:

	mtk_cldma_start_queue(drv_info, DIR_RX, rxq->rxqno);
	/* the ISR left it masked if an error is what asked for the restart */
	mtk_cldma_unmask_intr(drv_info, DIR_RX, rxq->rxqno, QUEUE_ERROR);

There a stale error would set need_restart, and a healthy queue would be
stopped and restarted.

This depends on the hardware latch behavior described in the patch's own
comments. Should both paths clear the latched QUEUE_ERROR status before
unmasking, as the alloc paths do?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-t9xx_driver_v1-v15-0-14d1ca382e75%40compal.com

