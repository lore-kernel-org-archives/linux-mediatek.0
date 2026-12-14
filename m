Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D42606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KIRaN06G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbRqOHcv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FxmGtQ04D67cyfvl946C1Cy9rL83coCQqZS6YX9jDv4=; b=KIRaN06GtnnWMF
	9o99TEWunHdX5BaBx+Rgfu5qqQD8LzdQa4sTzmT5hvp5NvcaljmRoOVBHeNTYIdSHOekTp6y30VIq
	atfudxJrZqs1PblpdpfrByyOuAGy2/Ls7xRzkERMETK9HsGaIpfYAZASvpA0GdXaKcZrrDkdHS2sE
	mg5Bmp3I/Ly75Eazof+N07y2DFKDLHzb3H/JX1nmdB0vTQUePR2M1Lc0C7D484lRo3rYrAtihB8K/
	t/Kp47rg2fMZ1vEfcSYju/avmZ8aAKc53nDBzlZVJDYbi7G7ondWOKt3WNb6f/HnOaPYxomTyqytL
	DMgZkm3WGA2DFsSKK4xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcuOu-00000005vNg-1cU7;
	Mon, 14 Dec 2026 00:58:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcuOs-00000005vNR-3dTO;
	Mon, 14 Dec 2026 00:58:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 15AE5406E9;
	Mon, 14 Dec 2026 00:58:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5CB1F00936;
	Mon, 14 Dec 2026 00:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209926;
	bh=FxmGtQ04D67cyfvl946C1Cy9rL83coCQqZS6YX9jDv4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MbRqOHcvSC6bW/AO3Oct5oQsILvHfjefNgRUVCXp1c3zsuWbzleJ4h69yKcc4Y9Wt
	 t6ED6G0136LpMf7haQnaDonfxhZLR6IyXj9qcy7rA23EJMyqG0GHfNLQbhZ7IX4y1x
	 uvUHZTeGoAe3LrGwSTUotp7frrqMFUFeWHv6xzeED9r+lbVjR9FNzFKD3ICPfQAv1w
	 DfMUWgHKwAL6e0UZJ8u3S+ZlhRLpSdognuizhJOoE5+NSqhJ25S2Hmb9+vw1o0SnJ9
	 N63HMmwZRYYCNsJ2DrNjzweEFTXlH+2tQ9lc/RP7fd1XBZUYtlIrRFEErqjflPPRiM
	 YMSEKRHj/5cTw==
Date: Mon, 14 Dec 2026 00:58:40 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, Jassi Brar <jassisinghbrar@gmail.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian
 Zhou <Jjian.Zhou@mediatek.com>, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/6] soc: mediatek: Add the MT6983 tinysys SCP driver
Message-ID: <20261214005840.7e591309@jic23-hlaptop>
In-Reply-To: <20261213-aries-scp-v1-3-c971ecd4f07f@yahoo.com>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
	<20261213-aries-scp-v1-3-c971ecd4f07f@yahoo.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 14:04:55 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add a driver for the System Companion Processor of the MT6983 (Dimensity
> 9000). Its firmware is installed by the bootloader: release the core,
> and provide the IPI service of the firmware, over its mailboxes and
> shared SRAM, to the drivers of the child nodes.
> 
> The SCP must be told to stay awake while the AP accesses it, through a
> request in infracfg that it acknowledges.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
A few small comments inline.

Thanks,

Jonathan

> diff --git a/drivers/soc/mediatek/mtk-tinysys-scp.c b/drivers/soc/mediatek/mtk-tinysys-scp.c
> new file mode 100644
> index 000000000000..655072d869c8
> --- /dev/null
> +++ b/drivers/soc/mediatek/mtk-tinysys-scp.c
> @@ -0,0 +1,502 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * MediaTek Tinysys SCP driver.
> + *
> + * On these SoCs the bootloader (LK) loads the SCP firmware into a secure
> + * carve-out; the kernel only asks the secure monitor to release the core from
> + * reset.  Communication uses the tinysys mailboxes (mtk-vcp-mailbox): every
> + * mailbox carries a fixed set of "pins", each with its own interrupt bit and
> + * slot range, laid out by a table that must match the firmware.
> + */

> +
> +static const struct scp_pin_desc mt6983_scp_send[] = {
> +	{ 0, 0, 9 }, { 14, 0, 1 }, { 15, 0, 2 }, { 16, 0, 1 },
> +	{ 17, 1, 6 }, { 18, 1, 2 },
> +	{ 4, 2, 1 }, { 5, 2, 2 }, { 6, 2, 1 }, { 33, 2, 16 },
> +	{ 3, 3, 2 }, { 37, 3, 1 }, { 26, 3, 9 }, { 35, 3, 2 },
> +	{ 29, 4, 16 }, { 31, 4, 7 },
> +};
> +
> +static const struct scp_pin_desc mt6983_scp_recv[] = {
> +	{ 1, 0, 2 }, { 2, 0, 26 }, { 36, 0, 1 }, { 15, 0, 1, 1 },
> +	{ 20, 1, 10 }, { 21, 1, 6 }, { 22, 1, 1 },
> +	{ 5, 2, 1, 1 }, { 8, 2, 10 }, { 34, 2, 16 },
> +	{ 7, 3, 2 }, { 38, 3, 1 }, { 28, 3, 5 }, { 27, 3, 2 },
> +	{ 35, 3, 4, 1 }, { 30, 4, 2 }, { 32, 4, 7 },

Why these particular line breaks?
If nothing special pad things to 4 per line with various elements
aligned. IF there is meaning then add comments etc to say why.


> +};

> +/*
> + * Pins of one mailbox are numbered send pins first, then receive pins.  With
> + * 64-bit slots each pin takes DIV_ROUND_UP(size, 2) interrupt bits/slots.
> + */
> +static void scp_setup_pins(struct mtk_tinysys_scp *scp)
> +{
> +	const struct mtk_tinysys_scp_data *d = scp->data;
> +	unsigned int mbox, i, idx;
> +
> +	for (mbox = 0; mbox < d->num_mbox; mbox++) {

as below. I'll stop commenting on this (notd I'm review backwards).

> +		idx = 0;

		unsigned int idx = 0;
Makes scope obvious.

> +		for (i = 0; i < d->num_send; i++) {
Even here I'd declare in the loop declaration to make it
clear the scope is local.
> +			if (d->send[i].mbox != mbox)
> +				continue;
> +			scp->send[i].desc = &d->send[i];
> +			scp->send[i].index = idx;
> +			scp->send[i].offset = idx * 2;
> +			idx += DIV_ROUND_UP(d->send[i].size, 2);
> +		}
> +		for (i = 0; i < d->num_recv; i++) {
> +			if (d->recv[i].mbox != mbox)
> +				continue;
> +			scp->recv[i].desc = &d->recv[i];
> +			scp->recv[i].index = idx;
> +			scp->recv[i].offset = idx * 2;
> +			idx += DIV_ROUND_UP(d->recv[i].size, 2);
> +		}
> +		WARN_ON(idx > 32);
> +	}
> +}
> +
> +static struct scp_pin *scp_find_send(struct mtk_tinysys_scp *scp,
> +				     unsigned int id)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < scp->data->num_send; i++)

	as below.

> +		if (scp->send[i].desc->id == id)
> +			return &scp->send[i];
> +	return NULL;
> +}
> +
> +static struct scp_pin *scp_find_recv(struct mtk_tinysys_scp *scp,
> +				     unsigned int id)
> +{
> +	unsigned int i;
> +
> +	for (i = 0; i < scp->data->num_recv; i++)

	for (unsigned int i = 0; ...

> +		if (scp->recv[i].desc->id == id && !scp->recv[i].desc->resp)
> +			return &scp->recv[i];
> +	return NULL;
> +}

> +int mtk_tinysys_scp_ipi_send(struct mtk_tinysys_scp *scp, unsigned int id,
> +			     const void *data, unsigned int len)
> +{
> +	struct scp_pin *pin = scp_find_send(scp, id);
> +	u32 buf[MTK_VCP_MBOX_SLOT_MAX_SIZE / 4] = {};
> +	struct mtk_ipi_info info;
> +	struct scp_mbox *mb;
> +	int ret;
> +
> +	if (!pin)
> +		return -ENOENT;
> +	if (len > pin->desc->size * SCP_SLOT_SIZE)
> +		return -EMSGSIZE;
> +	if (!READ_ONCE(scp->ready))
> +		return -ENODEV;
> +
> +	memcpy(buf, data, len);
> +	info.msg = buf;
> +	/* mtk-vcp-mailbox copies @len 32-bit words */
> +	info.len = pin->desc->size;
> +	info.id = id;
> +	info.index = pin->index;
> +	info.slot_ofs = pin->offset * SCP_SLOT_SIZE;

Minor but this leave irq_status undefined which seems unwise if not
a bug as such. I'd do
	info = (struct mtk_ipi_info) {
		.msg = buf,
		.len = pin->desc->size,
		.id = id,
		index = pin->index,
		slot_offs = pin->offset * SCP_SLOT_SIZE,
	};

as then anything else is celeared adn in general it is more readable.

> +
> +	mb = &scp->mbox[pin->desc->mbox];
> +	mutex_lock(&mb->lock);
> +	scp_awake(scp, true);

Might be worth DEFINE_GUARD() for that then use guard
for the mutex_lock as well.

> +	ret = mbox_send_message(mb->chan, &info);
> +	scp_awake(scp, false);
> +	mutex_unlock(&mb->lock);
> +
> +	return ret < 0 ? ret : 0;
> +}
> +EXPORT_SYMBOL_GPL(mtk_tinysys_scp_ipi_send);
> +
> +unsigned int mtk_tinysys_scp_ipi_size(struct mtk_tinysys_scp *scp,
> +				      unsigned int id)
> +{
> +	struct scp_pin *pin = scp_find_send(scp, id);
I'd split declaration and assignment so the assignment is paired
with the check.

	struct scp_pin *pin

	pin = ...
	if (!pin)
		pin = ..

> +
> +	if (!pin)
> +		pin = scp_find_recv(scp, id);
> +	return pin ? pin->desc->size * SCP_SLOT_SIZE : 0;
> +}
> +EXPORT_SYMBOL_GPL(mtk_tinysys_scp_ipi_size);
> +
> +int mtk_tinysys_scp_ipi_register(struct mtk_tinysys_scp *scp, unsigned int id,
> +				 mtk_tinysys_scp_ipi_handler_t fn, void *priv)
> +{
> +	if (id >= MTK_SCP_IPI_COUNT || !scp_find_recv(scp, id))
> +		return -ENOENT;
> +
> +	mutex_lock(&scp->handler_lock);
	guard() perhaps. Minor gain on this one.


> +	scp->handler[id].fn = fn;
> +	scp->handler[id].priv = priv;
> +	mutex_unlock(&scp->handler_lock);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(mtk_tinysys_scp_ipi_register);

> +int mtk_tinysys_scp_register_notifier(struct mtk_tinysys_scp *scp,
> +				      struct notifier_block *nb)
> +{
> +	int ret;
> +
> +	mutex_lock(&scp->notifier_lock);

guard()

> +	ret = blocking_notifier_chain_register(&scp->notifier, nb);
> +	if (!ret && READ_ONCE(scp->ready))

	if (ret)
		return ret;

	if (READ_ONCE())
		nb->notifier_call();
/* Perhaps say why */

	return 0;


> +		nb->notifier_call(nb, MTK_SCP_EVENT_READY, NULL);
> +	mutex_unlock(&scp->notifier_lock);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(mtk_tinysys_scp_register_notifier);

> +struct mtk_tinysys_scp *mtk_tinysys_scp_get(struct device *dev)
> +{
> +	struct mtk_tinysys_scp *scp = NULL;
> +	struct platform_device *pdev;
> +	struct device_node *np;
> +
> +	np = of_parse_phandle(dev->of_node, "mediatek,scp", 0);
> +	if (!np)
> +		np = of_node_get(dev->parent ? dev->parent->of_node : NULL);
> +	if (!np)
> +		return ERR_PTR(-ENODEV);
> +
> +	pdev = of_find_device_by_node(np);
> +	of_node_put(np);
> +	if (!pdev)
> +		return ERR_PTR(-EPROBE_DEFER);
> +
> +	scp = platform_get_drvdata(pdev);
> +	put_device(&pdev->dev);
> +	return scp ?: ERR_PTR(-EPROBE_DEFER);
> +}
> +EXPORT_SYMBOL_GPL(mtk_tinysys_scp_get);
> +
> +static void scp_ready_work(struct work_struct *work)
> +{
> +	struct mtk_tinysys_scp *scp =
> +		container_of(work, struct mtk_tinysys_scp, ready_work);
> +
> +	mutex_lock(&scp->notifier_lock);
> +	blocking_notifier_call_chain(&scp->notifier, MTK_SCP_EVENT_READY, NULL);
> +	mutex_unlock(&scp->notifier_lock);

Could use guard() here but small gain only.

> +}

> +
> +static void scp_mbox_rx(struct mbox_client *cl, void *mssg)
> +{
> +	struct scp_mbox *mb = container_of(cl, struct scp_mbox, cl);
> +	struct mtk_tinysys_scp *scp = mb->scp;
> +	struct mtk_ipi_info *info = mssg;
> +	unsigned int i;
> +
> +	for (i = 0; i < scp->data->num_recv; i++) {
> +		struct scp_pin *pin = &scp->recv[i];
> +		unsigned int id = pin->desc->id;
> +		const struct scp_ipi_handler *h = &scp->handler[id];
> +
> +		if (pin->desc->mbox != mb->id || pin->desc->resp ||
> +		    !(info->irq_status & BIT(pin->index)))
> +			continue;
> +
> +		mutex_lock(&scp->handler_lock);

		guard(mutex)(...)

perhaps though not a huge gain here.


+		if (h->fn)
> +			h->fn(h->priv, (u8 *)info->msg + pin->offset * SCP_SLOT_SIZE,
> +			      pin->desc->size * SCP_SLOT_SIZE);
> +		else
> +			dev_dbg(scp->dev, "mbox%u: unhandled ipi %u\n",
> +				mb->id, id);
> +		mutex_unlock(&scp->handler_lock);
> +	}
> +}

> +
> +static void scp_release_channels(void *data)
> +{
> +	struct mtk_tinysys_scp *scp = data;
> +	unsigned int i;
> +
> +	for (i = 0; i < scp->data->num_mbox; i++)
> +		if (!IS_ERR_OR_NULL(scp->mbox[i].chan))
> +			mbox_free_channel(scp->mbox[i].chan);
> +	cancel_work_sync(&scp->ready_work);

See below. I'd break this up into each element a separate cleanup
as then it is more obvious what is coming from where.

> +}
> +
> +static int mtk_tinysys_scp_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct mtk_tinysys_scp *scp;
> +	struct clk *clk;
> +	unsigned int i;
> +	int ret;
> +
> +	scp = devm_kzalloc(dev, sizeof(*scp), GFP_KERNEL);

The whole kernel tree has now moved to.

	scp = devm_kzalloc_obj();

> +	if (!scp)
> +		return -ENOMEM;
> +
> +	scp->dev = dev;
> +	scp->data = of_device_get_match_data(dev);
> +	mutex_init(&scp->handler_lock);
> +	mutex_init(&scp->awake_lock);
> +	mutex_init(&scp->notifier_lock);
Whilst the gain is minor, I'd use
	ret = devm_mutex_init();
	if (ret)
		return ret;
for these.  Enables a small amount of locking debug. Limited
gain but simple to do so why not.

> +	BLOCKING_INIT_NOTIFIER_HEAD(&scp->notifier);
> +	INIT_WORK(&scp->ready_work, scp_ready_work);
> +
> +	clk = devm_clk_get_optional_enabled(dev, NULL);
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk), "SCP clock\n");
> +
> +	scp->core0 = devm_platform_ioremap_resource_byname(pdev, "core0");
> +	if (IS_ERR(scp->core0))
> +		return PTR_ERR(scp->core0);
> +
> +	scp->infracfg = syscon_regmap_lookup_by_phandle(dev->of_node,
> +							"mediatek,infracfg");
> +	if (IS_ERR(scp->infracfg)) {
> +		dev_warn(dev, "no infracfg, no awake handshake\n");
> +		scp->infracfg = NULL;
> +	}
> +
> +	scp->send = devm_kcalloc(dev, scp->data->num_send, sizeof(*scp->send),
> +				 GFP_KERNEL);

devm_kzalloc_objs() probably appropriate hre.

> +	scp->recv = devm_kcalloc(dev, scp->data->num_recv, sizeof(*scp->recv),
> +				 GFP_KERNEL);
> +	if (!scp->send || !scp->recv)
> +		return -ENOMEM;
> +	scp_setup_pins(scp);
> +
> +	ret = devm_add_action_or_reset(dev, scp_release_channels, scp);
I would avoid registering cleanup ahead of where you actually set things
up. Fairly sure the _or_reset() on this one is pointless with it here.

I would split it up, and register the mbox cleanup separately for
each channel. Or propose devm_mbox_request_channel() 

Then have separate code to do the cancel_work_sync. That should have
an explanation of why it is needed and why at a specific point in the
unwind flow.


> +	if (ret)
> +		return ret;
> +
> +	mtk_tinysys_scp_ipi_register(scp, MTK_SCP_IPI_IN_SCP_READY_1,
> +				     scp_handle_ready, scp);
> +	mtk_tinysys_scp_ipi_register(scp, MTK_SCP_IPI_IN_SCP_ERROR_INFO_1,
> +				     scp_handle_error, scp);
> +
> +	for (i = 0; i < scp->data->num_mbox; i++) {

For modern kernel code it is fine to do

	for (unsigned int i = 0; 
to make the scope explicit.

> +		struct scp_mbox *mb = &scp->mbox[i];
> +
> +		mb->scp = scp;
> +		mb->id = i;
> +		mutex_init(&mb->lock);
> +		mb->cl.dev = dev;
> +		mb->cl.rx_callback = scp_mbox_rx;
> +		mb->cl.tx_block = true;
> +		mb->cl.tx_tout = 100;
> +		mb->chan = mbox_request_channel(&mb->cl, i);
> +		if (IS_ERR(mb->chan))
> +			return dev_err_probe(dev, PTR_ERR(mb->chan), "mbox%u\n", i);
> +	}
> +
> +	platform_set_drvdata(pdev, scp);
> +
> +	ret = scp_boot(scp);
> +	if (ret)
> +		return ret;
> +
> +	return devm_of_platform_populate(dev);
> +}



