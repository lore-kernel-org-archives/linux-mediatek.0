Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD00A606A321
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sKgYwF2m;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1CNNcli
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hJqqTlR7DUf2R29u2D2/7KyF+7tmciyKHKW2xCappGk=; b=sKgYwF2mDSIhca/JkpTH4beSu1
	xkWNC4WoVxnCBx+BBICQ65MBjQAYzGL5VJHQV0r8+yHD8Wryrq+UhpKtz/9L7UQ9enASEdXBkpFZr
	dvZVSo7fotwKrTf5seaAJ+BBJxmHEizO6TyIzBb+nFf8qMo77skaVAkqv+ddNDhXU8QrOqshYAMAX
	AQjxWwypms9S3uB+UUdnxHBAwmbMMGoX15gOh91he/iGao72hfrG8gUZXQkisxyk57sEeZHBgl1ox
	Of8oy4LR3do84vRLB+3JiQJdwIw6l6ZeurLvdJDv8jmsfeRfrDqDsVI4hkACZcJltgEjHqcB8ooUo
	uUiS/NRg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq4O-0000000E2Z3-2EYi;
	Wed, 16 Dec 2026 14:33:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdq4M-0000000E2Ym-1YKK;
	Wed, 16 Dec 2026 14:33:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5FA161E0B;
	Wed, 16 Dec 2026 14:33:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98E0C1F01567;
	Wed, 16 Dec 2026 14:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797431605;
	bh=hJqqTlR7DUf2R29u2D2/7KyF+7tmciyKHKW2xCappGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N1CNNclin9tSReHeESp/23/KzLe46IMq8CJ8MwYm8yisla/3pFXdcgn6xzUiKgVBP
	 BXNFHFUVqiz9zmMx9PNB1uUhDkbimtSD2DgawYgoKoNMzRNRTpf1Q1zmEfmXc8Uk1W
	 1c2IRPUua6d9C9taGte+u1fsx/pqwFWjjB5rmrUgX/ij4C8dtRAaIykRYzeKn3GwJd
	 vgPbqwFuwgErlr3Bo9QeYhyp1La3nZrbAaI4G/UpvkQd3fgsYOPE9OiXCQItMsBDdV
	 H3uhmxubWBEATq8YSRYK4SrT7a/R7SPnKoEPW641BAiBsUzA4dNzT20lWq0yrkJqK8
	 IjPOrJHetSx9A==
Date: Wed, 16 Dec 2026 14:33:20 +0000
From: Simon Horman <horms@kernel.org>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, Ho Jie Feng <hjf3108@gmail.com>
Subject: Re: [PATCH net v2 0/3] net: ethernet: mtk_eth_soc: fix PDMA transmit
 DMA bookkeeping
Message-ID: <20261216143320.GG192805@horms.kernel.org>
References: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-mt7620-pdma-net-20261208-v2-0-be0ed4f7627d@gmail.com>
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
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 03:31:29PM +0000, Gleb Pesin wrote:
> PDMA packs two buffers in one TX descriptor and completes descriptors
> one at a time. Keep the skb until its last descriptor completes, match
> each unmap with its original mapping and clear the saved lengths on
> completion. The mapping-error unwind in the first patch is shared with
> QDMA.
> 
> The third patch resets the software TX completion index when allocating
> a PDMA ring. This lets the poll loop reclaim buffers from slot zero
> after the interface is reopened.
> 
> These issues were found by code inspection while developing the MT7620
> port. The driver object builds on little-endian MIPS and arm64 with W=1
> and KCFLAGS=-Werror. A host test using the driver's PDMA setup and poll
> code with mocked hardware reproduced the stale cursor and verified the
> reset. Hardware testing of this standalone series is pending.
> 
> OpenAI Codex assisted with analysis, preparation and validation.
> 
> ---
> Changes in v2:
> - Shorten the slot-zero DMA unmap calls in patch 1 to fit 80 columns.
> - Add Ho Jie Feng's Reviewed-by to patches 1 and 2.
> - Include my original PDMA completion-index reset as patch 3. Ho Jie
>   Feng carried it in RT3883 v1 and offered to drop it from his v2.
> - Link to v1: https://patch.msgid.link/20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com

For the series:

Reviewed-by: Simon Horman <horms@kernel.org>


