Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2310C606A685
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 16:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08+vdBYX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GKT3aC3Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mtG7SUeZTqC/zEHLtQw/oBI11W7obToRUS+Q835qSdE=; b=08+vdBYXrMLF8ohK9SUYqo/e4/
	iGZvD7Cj2Dbh7dUvsEQItAe4CsF7NLQ4EphyU4u2zGGem14M0qQywUNvancS0JjHmRBbQh0bSH4Z4
	Knu1HAybDITnrRJHYnUoHwwJRptjSgoG/SgKlxWzizMse0wbpT/6aqBzKQy57VJkPPtWuSw7wbpHq
	nSfWvZs3YOhMBgGY9+Djya/hCpzQH4RMpfB7Rb0mzHc/L17XRoYLesgwcdR8eDsoMUr/ta6GIX8NT
	xUbmTUVuOIHt+r9dwJWQBcO3TGcZgxKYX1s0KrgMkJtlqrtxvvfNObUo8Xb1avLLQk/sQIM8lFRCF
	y+x2Y3kA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOpV-0000000DlfM-3MCI;
	Wed, 23 Dec 2026 16:04:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOpT-0000000DleX-2iRe;
	Wed, 23 Dec 2026 16:04:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1E14A6118C;
	Wed, 23 Dec 2026 16:04:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F8D1F000D9;
	Wed, 23 Dec 2026 16:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041878;
	bh=mtG7SUeZTqC/zEHLtQw/oBI11W7obToRUS+Q835qSdE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GKT3aC3QxyPLROyGWn1ZfUZYVlcsOaOrppNd+Lreku4kJK6tSXDsmyPnCVViXRNIO
	 UIMv5BlRsoYmXFmpgg+r3WZRbfsEEKNauhLXAR8Se/FulMACOl/seA3qCiGDwBM7u4
	 FYojN6CCXbM8aZlMBIUS0vSlrxVWtXlXQe7neLqqiINgX47TLKI4e6eRk4rudofY9k
	 xYwNSTLCwPD+s7zjr/WdRv8CGoH1UjIgBhN1GfYXMyVXWthk0Df8xASBBujktEuUbV
	 GS1BsS4CUaPe4FXCzqFhbmwVlz4Vakm27H+KDA7pdnkHejyRrHNiBtCfVXmwYtIvl+
	 X05G8t64UTHkQ==
Subject: Re: [PATCH net-next 1/2] net: ethernet: mtk_eth_soc: do not flush the
 PPE cache after binding an entry
From: netdev-bot+sashiko@kernel.org
To: coderbri@gmail.com
Cc: nbd@nbd.name, lorenzo@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 pablo@netfilter.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Wed, 23 Dec 2026 16:04:37 +0000
Message-ID: <179804187762.179043.13492314377604842707@kernel.org>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269@gmail.com>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch removes the PPE entry-cache flush after a bind in
  every PPE generation, but the hardware property it relies on was only…
- [Low] After this patch, the dma_wmb() at the end of
  __mtk_foe_entry_commit() (drivers/net/ethernet/mediatek/mtk_ppe.c,…

--

net: ethernet: mtk_eth_soc: do not flush the PPE cache after binding an entry

This commit removes the mtk_ppe_cache_clear() call at the end of
__mtk_foe_entry_commit(), so the PPE entry cache is no longer flushed
after an entry is bound. The commit message says a commit only ever fills
an unbound slot. It also says that flushing at a high bind rate made
long-lived bound flows get relearned on MT7986.

> diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
> index c60aac7fcf039..73dd42d47ebb7 100644
> --- a/drivers/net/ethernet/mediatek/mtk_ppe.c
> +++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
> @@ -648,7 +648,9 @@ __mtk_foe_entry_commit(struct mtk_ppe *ppe, struct mtk_foe_entry *entry,
>  
>  	dma_wmb();
>  
> -	mtk_ppe_cache_clear(ppe);
> +	/* No cache flush: the slot was not bound, and the PPE takes up a
> +	 * binding written over an unbound entry without one.
> +	 */

[Severity: Medium]
Is it safe to rely on this on every PPE generation, and not only on
MT7986?

A commit only runs after the PPE has just looked up this exact slot as
unbound. mtk_poll_rx() and mtk_wed call mtk_ppe_check_skb() only for
MTK_PPE_CPU_REASON_HIT_UNBIND_RATE_REACHED.

The PPE also writes the unbound ib1 fields itself
(MTK_FOE_IB1_UNBIND_TIMESTAMP, MTK_FOE_IB1_UNBIND_PACKETS and
MTK_FOE_IB1_UNBIND_PREBIND). So the slot may still be in the PPE entry
cache, possibly dirty, when the CPU writes BIND to DRAM.

The next patch in the series adds MTK_PPE_CACHE_STATE_DIRTY, so the cache
does seem to hold modified lines. Commit 6ed628e598a2 also describes the
PPE keeping an entry it read mid-commit "for as long as the PPE keeps it
cached".

If a PPE keeps using a cached UNBIND copy, the flow would stay on the CPU
path. Nothing would recover from that, because __mtk_ppe_check_skb()
reads the DRAM copy and returns early:

	if (FIELD_GET(MTK_FOE_IB1_STATE, hwe->ib1) == MTK_FOE_STATE_BIND)
		goto out;

mtk_flow_entry_update() would also report the flow as offloaded. If the
PPE writes the dirty line back instead, could that revert the BIND in
DRAM?

The invalidate path in __mtk_foe_entry_clear() still flushes after a CPU
write to a slot the PPE may have cached:

		dma_wmb();
		mtk_ppe_cache_clear(ppe);

The commit message reports testing only on MT7986, run together with the
next patch, plus a comparison with the SDK driver. This bind path also
runs on MT7621 and MT7623 (offload_version 1), MT7622, MT7981 and MT7988.
Has the behaviour been confirmed on those, or could the flush be kept for
the generations that were not tested?

[Severity: Low]
This isn't a bug, but with mtk_ppe_cache_clear() gone, does the
dma_wmb() above still order anything?

The wmb() before the ib1 store already orders the entry body before ib1.
No device-visible access comes after the ib1 store in this function.
After the call, __mtk_ppe_check_skb() continues its loop and
mtk_foe_entry_commit_subflow() just returns.

A barrier does not make the ib1 store visible any sooner. Should the
dma_wmb() be dropped along with the flush, so it does not suggest an
ordering requirement that no longer exists?

>  }
>  
>  void mtk_foe_entry_clear(struct mtk_ppe *ppe, struct mtk_flow_entry *entry)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261220-mtk-ppe-cache-flush-v1-1-a5451d7e5269%40gmail.com

