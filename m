Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C30A606A330
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 09:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SSS9m/FV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AN3W+MbZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wIu5oaCPpgSnkfGoZOVfQ8JxdG6q8hd2U1tpIGca7sQ=; b=SSS9m/FVFNMuQvU4LoJ6PoGiGr
	p3dBxnHgKDJmgyFbXEs1sHIPoHRe6lIwtf1vLMm1U/M1cB/HXUXgdRtAK4XworqgqTCoPhWeWJW/j
	R+UfZy8wSlBOtbO+PW1Yvo99Ceyeq9zJFpSeflXzlfM/1B8OuI2juz8OiU08Xxlv8fG0GuE9w2yrA
	GApYX6Cyv1Bb/SfZbz1I33BFNXcvwZ26AefkbIOnkXTWuvaYGW1y7/t/1QmqEkyILolxUD+GIcdYA
	r/QD4WUPYgFuuaowJ//rdn2LB3nAejqI1ltYOqMCvyPLmo6BcxgM7ZTh5zNRxf83XKX9J9l7N4bWW
	x3XIEW0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Oo-0000000E2bJ-44Qu;
	Thu, 03 Dec 2026 09:46:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3Ok-0000000E2XP-0Zcz;
	Thu, 03 Dec 2026 09:46:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9A754381A;
	Thu,  3 Dec 2026 09:46:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 649491F0089B;
	Thu,  3 Dec 2026 09:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291201;
	bh=wIu5oaCPpgSnkfGoZOVfQ8JxdG6q8hd2U1tpIGca7sQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AN3W+MbZXm3DxUasqJj7DwscAajs5u9GSu9R2Rry27xXwOZHG04EG9/xH7NXeL+R6
	 sLJ3SyGA8+eMCufV0Xi3bXjWx6LWMB0HVK4lFZAZerexKoFFuBf8u2x91brQ1c0wJM
	 CCZcCXNeAwFFtIJB4kkKrDfghSJIee9Iw64iAm1l+VOqhFXJlTP/sLVRKfmGXVIT8u
	 Hs567tm4Ve7HDX+J0IMLcc0+06dLx6RJTUQCs2NjB4YWDChsQOl61oK6k7VepzGNwY
	 aK3GbqKwwjMkzcjB/4vqvD5Vq62RXQulSTxw3GaHe2s7uqJaadAQQLmAKAngd260xP
	 WiRezW54QA7QQ==
Subject: Re: [PATCH net-next v14 4/6] net: wwan: t9xx: Add control port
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
Date: Thu, 03 Dec 2026 09:46:39 +0000
Message-ID: <179629119999.3146.8573557356536424800@kernel.org>
In-Reply-To: <20261202-t9xx_driver_v1-v14-4-08ebc870ea94@compal.com>
References: <20261202-t9xx_driver_v1-v14-4-08ebc870ea94@compal.com>
X-sashiko-severity: Low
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] mtk_port_alloc_and_add() (drivers/net/wwan/t9xx/mtk_port.c)
  inserts the kzalloc()'ed port into port_mngr->port_tbl[] with…
- [Low] mtk_port_internal_close() (drivers/net/wwan/t9xx/mtk_port_io.c)
  clears PORT_S_OPEN with test_and_clear_bit() before…

--

net: wwan: t9xx: Add control port

This adds the t9xx port I/O layer and the port manager. Together they
create and manage the control ports and pass TRBs between the ports and
CLDMA. The patch also gives struct trb a kref, so the TRB handler holds a
reference while it dispatches, and it stamps the TX sequence number at
hardware hand-off.

> diff --git a/drivers/net/wwan/t9xx/mtk_port.c b/drivers/net/wwan/t9xx/mtk_port.c
> new file mode 100644
> index 0000000000000..95b8ba4993cdc
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port.c

[ ... ]

> +static struct mtk_port *mtk_port_alloc_and_add(struct mtk_port_mngr *port_mngr,
> +					       const struct mtk_port_cfg *dflt_info)
> +{
> +	struct mtk_port *port;
> +	int ret;
> +
> +	port = kzalloc_obj(*port, GFP_KERNEL);
> +	if (!port) {
> +		ret = -ENOMEM;
> +		goto err_alloc_port;
> +	}
> +	memcpy(&port->info, dflt_info, sizeof(*dflt_info));
> +
> +	ret = mtk_port_tbl_add(port_mngr, port);
> +	if (ret < 0) {
> +		dev_err(port_mngr->ctrl_blk->mdev->dev,
> +			"Failed to add port(%s) to port tbl\n", dflt_info->name);
> +		goto err_free_port;
> +	}
> +
> +	port->port_mngr = port_mngr;
> +	ret = mtk_port_get_ops(port->info.type)->init(port);
> +	if (ret < 0) {
> +		mtk_port_tbl_del(port_mngr, port);
> +		goto err_free_port;
> +	}

[Severity: Low]
This isn't a bug, but should the port be fully set up before it goes
into port_tbl[]?

mtk_port_tbl_add() publishes the port with xa_insert() before
port->port_mngr is set. It also runs before ->init() calls
mtk_port_struct_init():

mtk_port_struct_init() {
	clear_bit(PORT_S_ENABLE, &port->status);
	kref_init(&port->kref);
	init_waitqueue_head(&port->trb_wq);
}

Suppose a lookup such as mtk_port_get_by_name() found the port in this
window. It would kref_get() a zero refcount, and the port would still
have a NULL port->port_mngr. On ->init() failure the port is also freed
with a plain kfree() after xa_erase().

As far as I can tell, this cannot happen in the current series:

- mtk_port_mngr_init() sets ctrl_blk->port_mngr only after
  mtk_port_tbl_create() returns.
- Every reader gets port_mngr either from ctrl_blk->port_mngr or from a
  port that is already in the table.
- Every ->init() returns 0, so the kfree() on init failure never runs.

Would it still be clearer to set port->port_mngr and call ->init() before
mtk_port_tbl_add(), so the ordering no longer depends on those
conditions?

[ ... ]

> diff --git a/drivers/net/wwan/t9xx/mtk_port_io.c b/drivers/net/wwan/t9xx/mtk_port_io.c
> new file mode 100644
> index 0000000000000..392d2ae54ef55
> --- /dev/null
> +++ b/drivers/net/wwan/t9xx/mtk_port_io.c

[ ... ]

> +static int mtk_port_common_open(struct mtk_port *port)
> +{
> +	int ret = 0;
> +
> +	if (!test_bit(PORT_S_ENABLE, &port->status))
> +		return -ENODEV;
> +
> +	if (test_and_set_bit(PORT_S_OPEN, &port->status))
> +		return -EBUSY;
> +
> +	clear_bit(PORT_S_FLUSH, &port->status);
> +
> +	return ret;
> +}
> +
> +static void mtk_port_common_close(struct mtk_port *port)
> +{
> +	set_bit(PORT_S_FLUSH, &port->status);
> +	wake_up_all(&port->trb_wq);
> +}

[ ... ]

> +int mtk_port_internal_close(struct mtk_port *port)
> +{
> +	int ret = 0;
> +
> +	if (!port) {
> +		ret = -EINVAL;
> +		goto end;
> +	}
> +
> +	/* Claim the close: a second caller must not drop the reference again. */
> +	if (!test_and_clear_bit(PORT_S_OPEN, &port->status)) {
> +		pr_err("Port(%s) has been closed\n", port->info.name);
> +		ret = -EBADF;
> +		goto end;
> +	}
> +
> +	mtk_port_common_close(port);

[Severity: Low]
Could an open run between the clear of PORT_S_OPEN and the set of
PORT_S_FLUSH here?

If mtk_port_common_open() ran in that window, the order would be:

close: test_and_clear_bit(PORT_S_OPEN)
open:  test_and_set_bit(PORT_S_OPEN)
open:  clear_bit(PORT_S_FLUSH)
close: mtk_port_common_close()->set_bit(PORT_S_FLUSH)

The port would then have both PORT_S_OPEN and PORT_S_FLUSH set.
mtk_port_status_check() would fail every write with -EBADF until the
port is closed again.

This doesn't look reachable in the series:

- The internal ports are opened and closed only from
  mtk_fsm_ctrl_ch_start() and mtk_fsm_ctrl_ch_stop().
- Both run in the single FSM kthread.
- mtk_fsm_stop() joins that thread with kthread_stop() before it calls
  mtk_fsm_ctrl_ch_stop() itself.
- The WWAN ports added later in the series do the same steps under
  port->w_priv.w_lock.

The comment above enum mtk_port_status says callers serialise ->enable(),
->disable() and open of a port. Should it mention close as well, since
this sequence also depends on that?

> +	mtk_port_put_locked(port);
> +end:
> +	return ret;
> +}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202-t9xx_driver_v1-v14-0-08ebc870ea94%40compal.com

