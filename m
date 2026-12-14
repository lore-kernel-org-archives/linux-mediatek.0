Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6BA606F0CB
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 09:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YMQUZ02V;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSFf1052
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xSZ4jzS1av0AmjVswYtAJsR0RndB2oMDV12aqydsOOQ=; b=YMQUZ02VZvK8wtLhBnt8pKpvW3
	cAyFhTn6bM1NwMzbLRWhxbdQBlwbB2FPrjfirnCWPFR206ZSrjf+fgZ9cgGAaY0aiJdB+WZwb0ReG
	erhggcvpRx3Dqq7hHWf7e7kWbei5ReoFwg9NRWYCs8TgBaDp4rmbwR7SJt7rza4Lub3hHo3cPPa+I
	f9qFMKq2Xh1amIrDtGGt5ShCkI1aCdJUTQe4AFPe4jwnqgBjDeXt6EGlzsU84YxZjLfHz0rr2r1gl
	WFOQvoUfH6WdKQK6LJIN+0106MTppiEt68I2Cw8s93Vlr7awqRwQ+G+IRxqlI1DhUDGLovx4bG0su
	qxcXq5LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd23O-00000006pt6-41NJ;
	Mon, 14 Dec 2026 09:09:07 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22R-00000006o3M-2eow;
	Mon, 14 Dec 2026 09:08:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1518861F61;
	Mon, 14 Dec 2026 09:08:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FBCA1F01D7A;
	Mon, 14 Dec 2026 09:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239286;
	bh=xSZ4jzS1av0AmjVswYtAJsR0RndB2oMDV12aqydsOOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KSFf1052WCHI4N2ma9EONeFYRaJnGArGlmdo+ecbl5TFoO5/R8vU6g6DBm0j0h60S
	 /zEWVCftnof3y8EP1MkihCYOTWOAPB5aVa2mALZf1kK900bddbphmSbDmM/pGb8t9z
	 DCYvKv4AzkZp2hRwqdCEBXmacJYWToYwRonLR3z679giOqSGZh9FzZtfeH+u6uNOVn
	 N1xryluR/Ysm2LpWUvMFALYpEMuiuK/znWEUAmDfvsbbHTs0el3KBgvKs3KmtYODIu
	 8rxTzscHHK1hvN+DJeBwcU78oRPVJC7IPnMHBpehW2+UX/2m+9tmkxkcDDAHiRRtpl
	 RV1sbKMkCLoQw==
Date: Mon, 14 Dec 2026 10:08:04 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: linux-mediatek@lists.infradead.org, dmaengine@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Vinod Koul <vkoul@kernel.org>, stable@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, Frank Li <Frank.Li@kernel.org>
Subject: Re: [PATCH] dmaengine: mtk-cqdma: initialize channels before
 enabling interrupts
Message-ID: <20261214-whimsical-super-chimera-cfdfde@quoll>
References: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211132608.1373145-1-yuanfuxie@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 11 Dec 2026 21:26:07 +0800, Yuanfu Xie wrote:
> mtk_cqdma_probe() requests the IRQ of each PC inside the channel
> allocation loop. When the first devm_request_irq() returns, the
> remaining PCs have not been allocated yet and the tasklets are only
> set up at the end of the probe. If the interrupt fires in that
> window, mtk_cqdma_irq() dereferences a NULL cqdma->pc[i], or
> schedules a tasklet whose function pointer is still NULL.
> 
> Allocate all the PCs and initialize their tasklets first, then request
> the interrupts in a second loop.
> 
> The crash seen when the interrupt arrives during the window:
> 
>  BUG: KASAN: null-ptr-deref in range [0x60-0x67]
>  Call Trace:
>   <IRQ>
>   __kasan_check_byte+0x14/0x50
>   lock_acquire+0x106/0x2f0
>   _raw_spin_lock+0x31/0x40
>   mtk_cqdma_irq+0xb0/0x1d0 [mtk_cqdma]
>   __handle_irq_event_percpu+0x115/0x430
>   handle_irq_event+0x59/0xc0
>   handle_simple_irq+0xdf/0x100
> 
> Fixes: b1f01e48df5a ("dmaengine: mediatek: Add MediaTek Command-Queue DMA controller for MT6765 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
>  drivers/dma/mediatek/mtk-cqdma.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> Tested on a v7.3 kernel (x86_64, KASAN + LOCKDEP) with the unmodified
> driver bound to a stub platform device (hand-built OF node, virtual
> IRQs, memmap register page). Injecting the interrupt right after the
> first devm_request_irq() dereferences a NULL cqdma->pc[i] in
> mtk_cqdma_irq() (3/3 runs); with this change applied the same
> injection produces no warning and the driver registers. Both the
> unmodified and the patched module build with W=1 without new warnings;
> checkpatch --strict is clean.
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





