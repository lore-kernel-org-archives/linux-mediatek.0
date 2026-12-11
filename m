Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C45606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 04:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qs9uvcDF;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=IGYBv1iY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=j0CDF8aOAN5TSdVqRrcoNRxwn8lLpBRBF5fLO7takHY=; b=Qs9uvcDFIaGLta
	S0gwLmYUQ7B+y8WiCdlx/Gllx3aVamdtCCAoP7OVxiTeZidRWO1SZ+5vutW09sVyxzZ8dpK/+sz01
	FOmwbnadnhbKax3ZH6yqyDBQWa9K7oZRh7ZIznzyyoJomOKsZsE8l1DulCth8PvmYIKeKzspXmdyU
	axzCrtqd1c88epL57Qd1Sw12Rs6dhaJdGgZ9BOsJYmuDUk0fGLitTnEwWIwohwTNSF0/DZiI3F9Rk
	lcme3/B2KT4GoKAzUCngqatmP8UIqb6mU9DvRN5OhCTmWb+vNGY4bQBdo6uTUjt/v0jphDbKyT6jL
	yU8oXIGvgTh9OqKuJlJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsge-0000000HImX-1h7N;
	Fri, 11 Dec 2026 04:56:52 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbsgb-0000000HIlh-1xMa;
	Fri, 11 Dec 2026 04:56:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796965006;
	bh=OpUTwU7gazq9tSH6iTNEs1crOgKTtNdKqt/Ay1qJObM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=IGYBv1iYbGzy5VdbrTxbHdp6ix3hEh5Duygk3dZu0YmNd4kN7NPw3wtAZ7gyvUdbZ
	 Q5mU6oHnvSg50eiRCZT9bFQjOxg/HaFhmPLH9CwPFF3N5+vrmHU7C7tNqL0flbn+PI
	 JeBK0eol64QGPoIKdkMl/Ak+PYeOr08Xk9rhYA4slalfsOUW0Yrpy9UQBfoCnHM2fO
	 P5cK83HXnKnNYk1U//46LHYKX3CnNWMLCIN/VieDUADgWPgnIdmUlo02Fw7fF5lEgP
	 SwNwy4OF+nmdQnOCEGCpyM68yAaNjOFHF6wkN31QAXhV6zU5QWGgRb6oUwpF4MOZ8i
	 XgQDQDhH7OUTw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B982B17E0183;
	Fri, 11 Dec 2026 05:56:45 +0100 (CET)
Message-ID: <51979770-7870-464f-b732-15319fe321c7@collabora.com>
Date: Fri, 11 Dec 2026 05:56:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] irqchip: Add support for the MediaTek VDisp Interrupt
 Crossbar
To: Thomas Gleixner <tglx@kernel.org>
Cc: radu@rendec.net, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, matthias.bgg@gmail.com, kees@kernel.org,
 gustavoars@kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-hardening@vger.kernel.org,
 kernel@collabora.com
References: <20261210115750.120555-1-angelogioacchino.delregno@collabora.com>
 <20261210115750.120555-3-angelogioacchino.delregno@collabora.com>
 <87bj6shjt0.ffs@fw13>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <87bj6shjt0.ffs@fw13>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_205649_716591_2A2CDD89 
X-CRM114-Status: GOOD (  31.04  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 23:06, Thomas Gleixner wrote:
> On Thu, Dec 10 2026 at 12:57, AngeloGioacchino Del Regno wrote:
>> +/**
>> + * struct irq_mtk_vdisp_slot - Interrupt crossbar slot
>> + * @hw_src_id: Identifier of the routed Hardware Interrupt
>> + * @in_use:    Tracks whether this slot is used
>> + */
>> +struct irq_mtk_vdisp_slot {
>> +	u8 hw_src_id;
>> +	bool in_use;
>> +};
> 
> Please read and follow:
> 
>         https://docs.kernel.org/process/maintainer-tip.html
> 

Was that for the tabular alignment of the struct members or...?

>> +/**
>> + * irq_mtk_vdisp_find_free_slot() - Find a free crossbar slot in controller
>> + * @vdisp: Main driver structure
>> + *
>> + * Return: Number of slot with at least one free entry, or -ENOENT if not found
>> + */
>> +static int irq_mtk_vdisp_find_free_slot(struct irq_mtk_vdisp *vdisp)
>> +{
>> +	int i;
>> +
>> +	for (i = 0; i < vdisp->num_slots; i++) {
> 
>          for (int i = 0; ....
> 

Okay

>> +		if (!vdisp->slots[i].in_use)
>> +			return i;
>> +	}
> 
>> +static int irq_mtk_vdisp_domain_alloc(struct irq_domain *domain, unsigned int virq,
>> +				      unsigned int nr_irqs, void *arg)
>> +{
>> +	struct irq_mtk_vdisp *vdisp = domain->host_data;
>> +	struct device *dev = vdisp->dev;
>> +	struct irq_fwspec *fwspec = arg;
>> +	struct irq_fwspec parent_fwspec;
>> +	unsigned long hw_src_id;
>> +	unsigned int gic_irq;
>> +	unsigned int type;
>> +	int slot_idx, ret;
>> +
>> +	ret = irq_mtk_vdisp_domain_translate(domain, fwspec, &hw_src_id, &type);
>> +	if (ret) {
>> +		dev_err(dev, "IRQ Translate failed\n");
>> +		return ret;
>> +	}
>> +
>> +	if (hw_src_id == 0 || hw_src_id > REG_SLOT_MASK) {
>> +		dev_err(dev, "Invalid source ID %lu.\n", hw_src_id);
>> +		return -EINVAL;
>> +	}
>> +
>> +	scoped_guard(raw_spinlock, &vdisp->lock) {
>> +		/* Find a free slot in the crossbar... */
>> +		slot_idx = irq_mtk_vdisp_find_free_slot(vdisp);
>> +		if (slot_idx < 0) {
>> +			dev_err(dev, "All IRQ slots are full!\n");
>> +			return slot_idx;
>> +		}
> 
> That slot search does not require locking. The core code serializes all
> allocations through domain->root->mutex.
> 

Right. I'll remove the useless locking here.

>> +		/* ...set the crossbar registers to route the HW interrupt to GIC... */
>> +		irq_mtk_vdisp_program_hw_slot(vdisp, slot_idx, (u32)hw_src_id);
>> +
>> +		/* ...and finally keep track of what gets allocated. */
>> +		vdisp->slots[slot_idx].in_use = true;
>> +		vdisp->slots[slot_idx].hw_src_id = hw_src_id;
>> +	}
>> +	gic_irq = vdisp->hwdata->gic_hwirq_start + slot_idx;
>> +
>> +	dev_dbg(dev, "HW Interrupt %lu routed to GIC IRQ %u\n", hw_src_id, gic_irq);
>> +
>> +	/* Crossbar successfully set to route the interrupt, wire it up! */
>> +	parent_fwspec.fwnode = domain->parent->fwnode;
>> +	parent_fwspec.param_count = 3;
>> +	parent_fwspec.param[0] = GIC_SPI;
>> +	parent_fwspec.param[1] = gic_irq;
>> +	parent_fwspec.param[2] = type;
>> +
>> +	ret = irq_domain_set_hwirq_and_chip(domain, virq, hw_src_id,
>> +					    &mtk_vdisp_irqchip, vdisp);
> 
> Setting hw_src_id as the hw_irq number at this domain level is
> wrong. The source ID is provided by the caller, but the "hw_irq" at this
> domain level is the slot index which is used to set up the routing
> entry. That's what this domain is about, no?
> 

Yeah... I got confused on this for whatever reason.

>> +static void irq_mtk_vdisp_domain_free(struct irq_domain *domain,
>> +				      unsigned int virq, unsigned int nr_irqs)
>> +{
>> +	struct irq_mtk_vdisp *vdisp = domain->host_data;
>> +	struct irq_data *data = irq_domain_get_irq_data(domain, virq);
>> +	unsigned long hw_src_id = data->hwirq;
>> +	int i;
>> +
>> +	scoped_guard(raw_spinlock, &vdisp->lock) {
>> +		for (i = 0; i < vdisp->num_slots; i++) {
>> +			if (!vdisp->slots[i].in_use || vdisp->slots[i].hw_src_id != hw_src_id)
>> +				continue;
> 
> If you use the slot ID above then you can spare this walk because you
> have the index ready.
> 
>> +	for (i = 0; i < mtk_vdisp->hwdata->num_regs; i++) {
>> +		bool anything_in_use = false;
>> +		u32 val = 0;
>> +		int j;
>> +
>> +		for (j = 0; j < SLOTS_PER_REG && slot_idx < mtk_vdisp->num_slots;
>> +		     j++, slot_idx++) {
> 
> So this happily keeps going through num_regs even when the second
> condition is false.
> 
>> +			u8 src_id = 0;
>> +
>> +			if (mtk_vdisp->slots[slot_idx].in_use) {
>> +				src_id = (u8)mtk_vdisp->slots[slot_idx].hw_src_id;
>> +				anything_in_use = true;
>> +			}
>> +
>> +			val |= ((u32)src_id << (j * BITS_PER_SLOT));
>> +		}
>> +
>> +		if (anything_in_use)
>> +			writel(val, mtk_vdisp->base +
>> +			       REG_VDISP_AO_INT_SEL_G0 + (i * SLOTS_PER_REG));
> 
> That code makes my eyes bleed.
> 

Yeah you're right about this, anything_in_use can be replaced with just checking
for val, as if no slot was ever in use that would remain zero; moreover, the val
here was always OR'ed with either a zero (what the ...) or a real value, which
is completely senseless and stupid.

Also, this can be a bit simpler, yes.

Worst of all is that -> I <- wrote this shame.

>> +static int irq_mtk_vdisp_probe_common(struct platform_device *pdev, struct device_node *parent,
>> +				      const struct irq_mtk_vdisp_pdata *hwdata)
>> +{
>> +	struct device *dev = &pdev->dev;
>> +	struct irq_mtk_vdisp *vdisp;
>> +	struct irq_domain *domain;
>> +	unsigned int slot_num = 0;
>> +	int i, ret;
>> +
>> +	/*
>> +	 * Find the parent domain for creating the hierarchy later: this is
>> +	 * done before allocating the vdisp structure to avoid continuously
>> +	 * allocating and freeing, as that's practically the only thing that
>> +	 * is more likely to fail in here.
>> +	 */
>> +	domain = irq_find_host(parent);
>> +	if (!domain)
>> +		return dev_err_probe(dev, -ENODEV, "Cannot find parent domain\n");
> 
> Above you have a very elaborate 'anything_in_use' and here you use the
> most neutral name 'domain', which made me blink when looking at this:
> 
>> +	vdisp->domain = irq_domain_create_hierarchy(domain, 0, 0, dev_fwnode(dev),
>> +						    &irq_mtk_vdisp_domain_ops, vdisp);
> 
> It's correct code, but intuitive is something different.
> 
>> +	if (!vdisp->domain)
>> +		return dev_err_probe(dev, -ENOMEM, "Could not create domain hierarchy\n");
>> +
>> +	register_syscore(&irq_mtk_vdisp_syscore);
>> +
>> +	ret = devm_add_action_or_reset(dev, irq_mtk_vdisp_remove, vdisp);
>> +	if (ret)
>> +		return ret;
> 
> That ordering of register_syscore is clearly not intuitive either.
> 

The ordering of register_syscore is kind of weird because devm_add_action_or_reset
will call irq_mtk_vdisp_remove() on failure (which also unregisters syscore ops)...

> Use devm_irq_domain_instantiate() and you can provide init()/exit()
> callbacks for the domain in irq_domain_info() and stick the syscore
> handling into them.

Nice hint, thanks. Will do exactly that, and will come back with a decent v2.

Cheers,
Angelo

