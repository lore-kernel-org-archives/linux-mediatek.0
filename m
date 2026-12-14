Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56BC606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GUue4mJp;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fURYJyZy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=; b=GUue4mJpB2romfSfmCQudow0Tt
	MVp6ZaVb0pFf9pu+ek5p5vnWipZjluzhBfhWgreWueDFq1Mk0OfcNQC57mmsOKXsxdw7SktLTXD7s
	VBl9Tt4kenoGEi0XxPpyRrezv/2u15nqOoK8NLFzuLLjqwa7Hvp9S88qWFKFgGO20/kz5wuW9Vn2Y
	NITrRJncRkzxB4yy5SqrPUHurC+pr/HKcjl8ehq/L39vR/h2ZEezrHyp8ZiUIyn/vKRRPx0wqbxcB
	uGyPKvMHOoIQEDC5B7a6OYDv/de0z+2ZwVBMs08ks1vNF0F1Ql9BDd+mYJHVClXuU04htrEle9NRt
	LZU4FP4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pP-00000007bDc-1cvi;
	Mon, 14 Dec 2026 13:10:55 +0000
Received: from sender5-op-o10.zoho.com ([165.173.182.10])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5pM-00000007bD5-33Cl;
	Mon, 14 Dec 2026 13:10:54 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797253828; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BMKBD9YRULbR+ROBc4UP9mFhqjjI5AR1MatXnX5BCQdmCqlZoRbfa3ztFF7o+HBzF2kE3E7nGeI1W7ynTkZDmFWML08QcqyGmJyPH119dO9nsWolA5KbEDHgHCC4pI5Ih8zEucUBlRPM2BgCM08Cr/EVP6dpGUu72miNPfmOWGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797253828; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=; 
	b=mt/aCcTF6BMArpf9RLyZlinz9n1kxiI67ZzxPE007Idrqgd1TEdPYAanLWPqW5mw8o6ZxiO88bWD2dw3jhEX8HU0l5DmJmSqSncS+tD2FWyiI3v/7zidreFhZea2OpENrEOo8hji4Rp35Qw8CEr+/XtcitC2z5AANQ9fJgoXfgg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fURYJyZyNcEqiylYmV/q5vMDAyveVzrrVpN6sEL/SBGV/P+e8juAtar6Vgw8r1JMzUgAvJJev6WnR1r+cCFXeyBcsxUG7HWEBKO5l1Q3pnbne6akGma7oOmS25qHc0Jhwf0p0MrcI+1XMriosAb8bDDPR3A9cqquSWRpZ1qG3xo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=vlHKz+5UzqLST09fQs+cfItgM8PNT675rqRbzXBS3vw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179725382182692.28022129855913;
	Mon, 14 Dec 2026 05:10:21 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>,
 Alice Ryhl <aliceryhl@google.com>,
 Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Jassi Brar <jassisinghbrar@gmail.com>, Ulf Hansson <ulfh@kernel.org>,
 venkat.yadlapati@yahoo.com
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org,
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Subject: Re: [PATCH 4/6] mailbox: mtk-gpueb: Add MT6983
Date: Mon, 14 Dec 2026 14:10:14 +0100
Message-ID: <qhn7ZEQzRCS9-5EpNT3AGA@collabora.com>
In-Reply-To: <20261213-aries-gpu-v1-4-dce6149d3a96@yahoo.com>
References: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
 <20261213-aries-gpu-v1-4-dce6149d3a96@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_051052_841546_84C92BDA 
X-CRM114-Status: GOOD (  23.49  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, 13 December 2026 09:34:41 Central European Standard Time Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add the GPUEB mailbox of the MT6983 (Dimensity 9000), with the channel
> layout of its firmware. Its clock isn't controlled by the kernel, so make
> the clock optional.
> 
> The GPU power domain waits for GPUEB replies in the noirq suspend and
> resume phases: keep the interrupt enabled during suspend on MT6983.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/mailbox/mtk-gpueb-mailbox.c | 26 ++++++++++++++++++++++++--
>  1 file changed, 24 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mailbox/mtk-gpueb-mailbox.c b/drivers/mailbox/mtk-gpueb-mailbox.c
> index cb5d830f760a..34d229ef5746 100644
> --- a/drivers/mailbox/mtk-gpueb-mailbox.c
> +++ b/drivers/mailbox/mtk-gpueb-mailbox.c
> @@ -75,6 +75,7 @@ struct mtk_gpueb_mbox_chan_desc {
>  };
>  
>  struct mtk_gpueb_mbox_variant {
> +	bool irq_no_suspend;
>  	const u8 num_channels;
>  	const struct mtk_gpueb_mbox_chan_desc channels[] __counted_by(num_channels);
>  };
> @@ -150,6 +151,7 @@ static int mtk_gpueb_mbox_send_data(struct mbox_chan *chan, void *data)
>  static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
>  {
>  	struct mtk_gpueb_mbox_chan *ch = chan->con_priv;
> +	unsigned long irq_flags = IRQF_SHARED | IRQF_ONESHOT;
>  	int ret;
>  
>  	atomic_set(&ch->rx_status, 0);
> @@ -163,8 +165,12 @@ static int mtk_gpueb_mbox_startup(struct mbox_chan *chan)
>  
>  	writel(BIT(ch->num), ch->ebm->mbox_ctl + GPUEB_MBOX_CTL_IRQ_CLR);
>  
> +	/* The GPU power domain waits for GPUEB replies in the noirq phases. */
> +	if (ch->ebm->v->irq_no_suspend)
> +		irq_flags |= IRQF_NO_SUSPEND;
> +
>  	ret = devm_request_threaded_irq(ch->ebm->dev, ch->ebm->irq, mtk_gpueb_mbox_isr,
> -					mtk_gpueb_mbox_thread, IRQF_SHARED | IRQF_ONESHOT,
> +					mtk_gpueb_mbox_thread, irq_flags,
>  					ch->full_name, ch);
>  	if (ret) {
>  		dev_err(ch->ebm->dev, "Failed to request IRQ: %pe\n",
> @@ -224,7 +230,7 @@ static int mtk_gpueb_mbox_probe(struct platform_device *pdev)
>  	if (ebm->irq < 0)
>  		return ebm->irq;
>  
> -	ebm->clk = devm_clk_get_prepared(ebm->dev, NULL);
> +	ebm->clk = devm_clk_get_optional_prepared(ebm->dev, NULL);

No, absolutely not.

Let me explain your patch to you, since you're just nodding along to
your LLM's output with none of the capacity to critically evaluate its
output:

1. your clock tree definition is incomplete
2. you depend on the clock either implicitly being on from before Linux
   starts, or being turned on by a different user
3. your move is then to make the clock optional for *all* users of this
   driver

This is garbage, and I'm not even going to waste my time looking into
the irq_no_suspend thing.

>  	if (IS_ERR(ebm->clk))
>  		return dev_err_probe(ebm->dev, PTR_ERR(ebm->clk),
>  				     "Failed to get 'eb' clock\n");
> @@ -298,7 +304,23 @@ static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt8196 = {
>  	},
>  };
>  
> +static const struct mtk_gpueb_mbox_variant mtk_gpueb_mbox_mt6983 = {
> +	.irq_no_suspend = true,
> +	.num_channels = 8,
> +	.channels = {
> +		{ "fast-dvfs-event", 0, 0x0000, 16, 0x00ac, 16 },
> +		{ "gpufreq",         1, 0x0010, 32, 0x00bc, 32 },
> +		{ "sleep",           2, 0x0030, 12, 0x00dc,  4 },
> +		{ "timer",           3, 0x003c, 12, 0x00e0,  4 },
> +		{ "fhctl",           4, 0x0048, 36, 0x00e4,  4 },
> +		{ "ccf",             5, 0x006c, 16, 0x00e8, 16 },
> +		{ "gpumpu",          6, 0x007c, 24, 0x00f8,  4 },
> +		{ "fast-dvfs",       7, 0x0094, 24, 0x00fc, 24 },
> +	},
> +};
> +
>  static const struct of_device_id mtk_gpueb_mbox_of_ids[] = {
> +	{ .compatible = "mediatek,mt6983-gpueb-mbox", .data = &mtk_gpueb_mbox_mt6983 },
>  	{ .compatible = "mediatek,mt8196-gpueb-mbox", .data = &mtk_gpueb_mbox_mt8196 },
>  	{ /* Sentinel */ }
>  };
> 
> 





