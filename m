Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFA2606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 11:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=llr9b50c;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mwAFeN3i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y/Ourt2EXWlyjovI+gmzIQeMA2AGpphqpADqAwzhkuw=; b=llr9b50cG+aa/o1tHSCy61lCa6
	DIqPHTa1Qpfn36eJA8ZLiHHzb8biV2gOt9xzckKSa0L0L7I2hOaQeprkMR4OX8BONGZABQLSXD9ts
	GsKX+q2v9cs4VpSWOlcTfcoAP1Krx+VYCatJ+L7dHbsX27oGo8V32GRp++eGvTABgAppYQDYSzQo0
	7yj+BXjcZ217qfiAHBGP5ypRhAMCDSRl3FNex8Gp+hsYXL2kvvQoAs3vgRl9Y09kkBjZEB2ma1erx
	WtNaIWuxtGWsTkmsLX5MuFCUWafsLrWnQzFgU8jo518xLPsmbM5YKAvs3rNooMTGlqZ1h00ffBfuL
	AQdEpjPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci5Y-00000004mPF-1Lej;
	Sun, 13 Dec 2026 11:50:00 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xci52-00000004mAK-2MhZ;
	Sun, 13 Dec 2026 11:49:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 539A744D5B;
	Sun, 13 Dec 2026 11:49:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81011F01566;
	Sun, 13 Dec 2026 11:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797162568;
	bh=y/Ourt2EXWlyjovI+gmzIQeMA2AGpphqpADqAwzhkuw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mwAFeN3ipOzscnaDbR/PSBylHour1dk18/4ZkGmG963SVXO6AlH8QsoEcgpUMQl9G
	 rCPnEmMKbWa3DOIGDLtuML+biFSmQLKsUy/feGUWzZSgZt6SFsjG4TMVpY21rXBpOy
	 u8+6YKg296MyhWVw7bSeO56sVCLzf1EfTJP4gbGY1qaywELwUXsv9ixSiNWjY4KXsC
	 Q6md+ONBMgUlaGvtD6U8qdAKYzZ0mIq6QBOQFCvITmtTR/O/C/rAA1kTcYkBcoK3/P
	 /SYojKmrj4LGVbkREyWVtCdYSjrdAirvnsL6L6fbXfn6arlrL6WCzwTu6lDvia/2Vl
	 DbGUT/rFLFuGg==
Subject: Re: [PATCH net-next v15 6/6] net: wwan: t9xx: Add AT & MBIM WWAN ports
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
Date: Sun, 13 Dec 2026 11:49:26 +0000
Message-ID: <179716256649.3136.10072426063613720663@kernel.org>
In-Reply-To: <20261209-t9xx_driver_v1-v15-6-14d1ca382e75@compal.com>
References: <20261209-t9xx_driver_v1-v15-6-14d1ca382e75@compal.com>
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

- [Medium] The blocking-write path can sleep with no time limit while the
  WWAN core's ops_lock is held.
- [Low] The comment on struct mtk_wwan_port
  (drivers/net/wwan/t9xx/mtk_port.h) says w_lock "serialises ...…
- [Low] This patch is the first to send modem RX payloads to userspace
  (the AT and MBIM WWAN char devices), and the RX length comes from the…

--

net: wwan: t9xx: Add AT & MBIM WWAN ports

This patch adds AT and MBIM WWAN ports to the t9xx port infrastructure.
The ports are created on FSM_STATE_READY and implement the start, stop,
tx and tx_blocking operations. TX back-pressure goes through
wwan_port_txon()/txoff(). The port core also gains an optional ->exit
op and a per-port tx_complete hook.

> diff --git a/drivers/net/wwan/t9xx/mtk_port_io.c b/drivers/net/wwan/t9xx/mtk_port_io.c
> index 2e07db90a0c4c..e0383b2915b5b 100644
> --- a/drivers/net/wwan/t9xx/mtk_port_io.c
> +++ b/drivers/net/wwan/t9xx/mtk_port_io.c

[ ... ]

> @@ -20,6 +24,127 @@ static void mtk_port_struct_init(struct mtk_port *port)
>  	init_waitqueue_head(&port->trb_wq);
>  }
>  

[ ... ]

> +static int mtk_port_wait_tx_space(struct mtk_port *port)
> +{
> +	union ctrl_hif_cmd_data hif_cmd = { .rx_ch = port->info.rx_ch };
> +	struct mtk_md_dev *mdev = port->port_mngr->ctrl_blk->mdev;
> +	DEFINE_WAIT_FUNC(wait, woken_wake_function);
> +	int ret = 0;
> +
> +	add_wait_queue(&port->trb_wq, &wait);
> +	/* The check takes submit_lock, so it cannot be a wait_event()
> +	 * condition.  An error from it is left to the submit to report.
> +	 */
> +	while (mtk_pcie_hif_cmd_func(mdev, HIF_CTRL_CMD_CHECK_TX_FULL, &hif_cmd) > 0 &&
> +	       test_bit(PORT_S_WR, &port->status)) {
> +		if (signal_pending(current)) {
> +			ret = -ERESTARTSYS;
> +			break;
> +		}
> +		wait_woken(&wait, TASK_INTERRUPTIBLE, MAX_SCHEDULE_TIMEOUT);
> +	}

[Severity: Medium]
Can this wait leave other users of the same port stuck in D state?

The call chain is:

wwan_port_op_tx()                    /* mutex_lock(&port->ops_lock) */
  mtk_port_wwan_write_blocking()
    mtk_port_wwan_tx()
      mtk_port_common_write()
        mtk_port_wait_tx_space()     /* wait_woken(MAX_SCHEDULE_TIMEOUT) */

The loop ends only in three cases:

  - a TX completion
  - a port disable that clears PORT_S_WR
  - a signal to the writer

The modem could stop draining CLDMA1 TXQ(2)/TXQ(5) without the FSM moving
to FSM_STATE_OFF. In that case the writer sleeps here indefinitely and
holds ops_lock the whole time.

Meanwhile, poll() on the same port blocks in wwan_port_fops_poll() on
mutex_lock(&port->ops_lock). A second writer blocks the same way in
wwan_port_op_tx(). Both of those waits are uninterruptible, so the tasks
ignore SIGKILL. They can also trigger hung task warnings until the first
writer is signalled or the port is disabled.

The commit message says this is intentional:

  "Like the t7xx .tx path, this wait sleeps interruptibly under the WWAN
  core's ops_lock, with no timeout."

Would a bounded timeout be worth adding here? It would cap how long the
other ops_lock users stay blocked.

> +	remove_wait_queue(&port->trb_wq, &wait);
> +
> +	return ret;
> +}

[ ... ]

> @@ -192,8 +317,309 @@ static const struct mtk_port_ops port_internal_ops = {

[ ... ]

> +static int mtk_port_wwan_open(struct wwan_port *w_port)
> +{

[ ... ]

> +	mutex_lock(&port->w_priv.w_lock);
> +	ret = mtk_port_common_open(port);
> +	if (!ret)
> +		port->w_priv.w_port = w_port;
> +	mutex_unlock(&port->w_priv.w_lock);
> +	if (ret) {
> +		mtk_port_put_locked(port);
> +		return ret;
> +	}
> +
> +	/* WWAN_PORT_TX_OFF persists on the wwan_port across close/open
> +	 * cycles; start every session writable.
> +	 */
> +	wwan_port_txon(w_port);

[Severity: Low]
Does the comment on struct mtk_wwan_port in mtk_port.h match this code?
It says:

	/* w_lock serialises w_port and PORT_S_OPEN against the receive path,
	 * and txoff/txon against TX completion.  ...

Here wwan_port_txon() runs after w_lock has been dropped. By contrast,
mtk_port_wwan_tx_complete() and mtk_port_wwan_tx_pause() call
wwan_port_txon() and wwan_port_txoff() with w_lock held.

Nothing goes wrong today. The WWAN core's ops_lock keeps this txon
ordered against the txoff in mtk_port_wwan_tx_pause(), because .start
and .tx/.tx_blocking all run under ops_lock. A txon racing another txon
is harmless.

Even so, a future txoff added outside the ops_lock-serialised tx path
could rely on the comment and miss this unlocked txon. Could the txon
move inside the w_lock section? Alternatively, the comment could say
that ops_lock orders the txon in open.

[ ... ]

> +static int mtk_port_wwan_recv(struct mtk_port *port, struct sk_buff *skb)
> +{

[ ... ]

> +	mutex_lock(&port->w_priv.w_lock);
> +	if (!test_bit(PORT_S_OPEN, &port->status) || !port->w_priv.w_port) {
> +		mutex_unlock(&port->w_priv.w_lock);
> +		dev_dbg_ratelimited(port->port_mngr->ctrl_blk->mdev->dev,
> +				    "Drop RX for unopened port(%s)\n", port->info.name);
> +		return -ENXIO;
> +	}
> +
> +	wwan_port_rx(port->w_priv.w_port, skb);

[Severity: Low]
Can this pass stale kernel heap bytes to userspace?

These are the first modem RX skbs that reach userspace, and their length
comes from the device. The RX buffers are not zeroed:

drivers/net/wwan/t9xx/pcie/mtk_cldma.c:mtk_cldma_reload_rx_skb() {
    ...
	req->skb = __dev_alloc_skb(req->mtu, GFP_KERNEL);
    ...
}

mtk_cldma_rx_skb_adjust() only clamps the device-written length to
req->mtu:

	recv_len = le16_to_cpu(req->gpd->rx_gpd.data_recv_len);
	if (recv_len > req->mtu) {
		ret = -EPROTO;
		recv_len = req->mtu;
	}
	...
	skb_put(req->skb, recv_len);

The rest of the path is:

  - mtk_port_rx_dispatch() strips the CCCI header but never compares
    skb->len with ccci_h->packet_len.
  - mtk_port_wwan_recv() hands the skb unchanged to wwan_port_rx().
  - wwan_port_fops_read() then copies skb->len bytes with copy_to_user().

Suppose the modem reports a data_recv_len larger than what it actually
wrote by DMA. That could come from a firmware bug, padding or a hostile
device. Would the leftover bytes then be stale heap contents, up to
about 3.5K per packet, readable by whoever has the AT or MBIM node open?

An IOMMU does not prevent this, because the device needs no read access
to cause it. Before this patch only the in-kernel MDCTRL/SAPCTRL ports
consumed these skbs. The t7xx driver trusts the device in the same way.

Could the skb be trimmed to the length in ccci_h->packet_len, with
packets dropped when the two lengths disagree? Zeroing the RX buffers
would also close this.

> +	mutex_unlock(&port->w_priv.w_lock);
> +	return 0;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209-t9xx_driver_v1-v15-0-14d1ca382e75%40compal.com

