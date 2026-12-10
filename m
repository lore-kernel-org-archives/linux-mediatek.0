Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E070606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i9gfvGi5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SuDnWtu3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y5WvJQoLDoPj8IxO7NzP2F346ox5KQNq9ZBNISf8rYM=; b=i9gfvGi5E7vwomaB42W+1Qf3Cc
	+12tcE1Y3dWQnthv+e/ROp+DkoEfH3Mp3zWCmNw82J2qRx2H2BgqEg48uJxInPc5L4ONLvUVQAC4Y
	+ootLbMat63jn4ep2Zp/bz1dZQEsDSFio/pCP8tKJkXp423z1KAlKMoj8NuM/8vvFunxS6CgbcRtV
	KCzgeZFtvjzTZ/QVhHJVv5o8JwoOEKhB48lggPazaWE99v97jopXY2i5YpNqKztSkbEBqlJtNInUi
	0JUpnKXD/g8FPgFZ9EgPOzOIpdGr3B6AzR0mb7qNMRwan94hcaxvM1upDFDGvWT5hPOKDjxeoRLSv
	mxC6MBtw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd3a-0000000Ewo0-45vk;
	Thu, 10 Dec 2026 12:15:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbd3N-0000000Ewg0-43gS;
	Thu, 10 Dec 2026 12:15:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B64A6443BF;
	Thu, 10 Dec 2026 12:15:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA1661F00A1B;
	Thu, 10 Dec 2026 12:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904917;
	bh=y5WvJQoLDoPj8IxO7NzP2F346ox5KQNq9ZBNISf8rYM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SuDnWtu3ZkI4R6f4zg9siSMEFsz1v6rWAOnQJNeloHH4cpSMVuNjj3zlQuOux0LS6
	 gYInr/ClkKsN1f23V+ZBoH1GabxBLsQOWm60+yv8Pgb7Ccg7ebiK0vTHn2lVYxf14N
	 IpWZ7oAjl4vtGMnsXiyClAQlfn1BRHM/l1M+P1LF2kJpxhJwGvvgbPiT1UmF9jHCDe
	 fjttGHZt0+5vO/crf1t3uzRqq5E3UhzXgWuSLdS+DATKUc7uCxVEJps7p7cQ6k/gd6
	 OyX0CE9QOO9zqDruKaYuiRzEqqc78Dn4dJt3EJwMpF+xecRFzUpmE7cx6G7Hmm9mDB
	 OhT2tdM//2wNg==
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for
 mailbox messages
From: netdev-bot+sashiko@kernel.org
To: gilroyscott1970@gmail.com
Cc: netdev@vger.kernel.org, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 pawlik.dan@gmail.com, zhengping.zhang@airoha.com
Date: Thu, 10 Dec 2026 12:15:16 +0000
Message-ID: <179690491627.3148.8857666894910096017@kernel.org>
In-Reply-To: <20261207120955.88611-4-gilroyscott1970@gmail.com>
References: <20261207120955.88611-4-gilroyscott1970@gmail.com>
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

- [Medium] The patch only fixes the mailbox addressing when the device
  tree declares the optional "dma" reserved-memory pool.
- [Low] The patch fixes a user-visible bug on real hardware: on W1700K +
  MT7996, WLAN_FUNC_GET_WAIT_NPU_VERSION reads back 0.0 and mt76 does…
- [Low] airoha_npu_probe() allocates a coherent mailbox buffer for every
  one of the NPU_NUM_CORES (8) cores.

--

net: airoha: npu: use coherent memory for mailbox messages

The mailbox buffer passed to the NPU is now a coherent buffer allocated per
core at probe time. The old code made a streaming mapping of the caller's
kzalloc() buffer, which could bounce through swiotlb outside the NPU's
addressable window. A new __airoha_npu_send_msg() takes an optional reply
buffer, so only GET callers and airoha_npu_ppe_stats_setup() copy the
response back.

Link: https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com

> On W1700K + MT7996 this makes
> WLAN_FUNC_GET_WAIT_NPU_VERSION read back 0.0 and mt76 does not bind
> NPU offload.

[Severity: Low]
This fixes a user-visible failure on real hardware. Should it carry a Fixes:
tag?

git blame on the baseline shows that the streaming dma_map_single() and
dma_unmap_single() of the caller's buffer in airoha_npu_send_msg() come from
commit 23290c7bc190 ("net: airoha: Introduce Airoha NPU support"). Commit
6f884eb87a79 only changed the direction to DMA_BIDIRECTIONAL.

The fix only fully works once the optional "dma" pool from earlier in this
series is in place:

  dt-bindings: net: airoha: npu: add DMA pool memory region
  net: airoha: npu: attach a coherent pool in the NPU window

Could the commit message mention that dependency for backporters?

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index 00f4e30550c3e..93bd22377565f 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> @@ -161,23 +167,32 @@ struct wlan_mbox_data {

[ ... ]

> +	/*
> +	 * The NPU only reaches DRAM at 0x80000000-0xbfffffff; a streaming
> +	 * mapping of the caller buffer may bounce through swiotlb outside
> +	 * that window. Use the probe-time coherent buffer, which comes from
> +	 * the NPU DMA pool when one is declared.
> +	 */
> +	spin_lock_bh(&core->lock);
>  
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
> -	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
> +	memcpy(core->buf, data, len);
> +
> +	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, core->addr);

[Severity: Medium]
The comment says the buffer comes from the NPU DMA pool "when one is
declared". What happens when no pool is declared?

If memory-region-names has no "dma" entry, airoha_npu_reserve_mem_region()
returns without attaching a pool:

	if (of_property_match_string(dev->of_node, "memory-region-names",
				     "dma") < 0)
		return 0;

The binding makes the "dma" entry optional, and the binding example does not
declare it. There are also no in-tree DTS users of airoha,en7581-npu or
airoha,an7583-npu, so no existing DT has the pool.

Without a pool, the dmam_alloc_coherent() calls in airoha_npu_probe() fall
through to the generic allocator. The only limit is
dma_set_mask_and_coherent(dev, DMA_BIT_MASK(32)), which allows addresses up
to 0xffffffff.

core->addr is then written into REG_CR_MBQ0_CTRL(0) without any check
against 0x80000000-0xbfffffff. If it lands at or above 0xc0000000, would the
NPU read commands from, and write replies into, an aliased address in the
low 1 GiB?

That is the failure described in the commit message, and it could also
corrupt unrelated memory. It would now hit every mailbox message, including
the PPE foe_commit path.

Whether the generic allocator returns such an address depends on page
placement. The old swiotlb path had the same problem, so this is no worse
than before, but the patch does not close the gap either.

Could probe check core->addr through core->addr + AIROHA_NPU_MBOX_SIZE
against the NPU window and fail or warn? Another option is to require the
"dma" pool on SoCs with this limit.

[ ... ]

> @@ -801,6 +824,15 @@ static int airoha_npu_probe(struct platform_device *pdev)
>  	if (err)
>  		return err;
>  
> +	for (i = 0; i < ARRAY_SIZE(npu->cores); i++) {
> +		struct airoha_npu_core *core = &npu->cores[i];
> +
> +		core->buf = dmam_alloc_coherent(dev, AIROHA_NPU_MBOX_SIZE,
> +						&core->addr, GFP_KERNEL);
> +		if (!core->buf)
> +			return -ENOMEM;
> +	}

[Severity: Low]
This allocates a coherent buffer for each of the NPU_NUM_CORES (8) cores.
__airoha_npu_send_msg() only ever uses core 0:

	struct airoha_npu_core *core = &npu->cores[0]; /* FIXME: core */

Are the other seven buffers needed?

__dma_alloc_from_coherent() hands out whole pages, so each 256-byte request
takes at least one page from the "dma" reserved pool. That is 8 pages where
1 would do: 32 KiB with 4K pages, or 512 KiB with 64K pages.

When a device pool is attached, dma_alloc_from_dev_coherent() does not fall
back to the generic allocator if the pool is exhausted. The unused buffers
therefore come out of a pool that has no fallback, and they give probe one
more way to fail with -ENOMEM.

>  	err = airoha_npu_run_firmware(dev, base, &res);
>  	if (err)
>  		return err;

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207120955.88611-1-gilroyscott1970%40gmail.com

