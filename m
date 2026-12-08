Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA05F606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=T//JYvG1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvYbuwYF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=; b=T//JYvG1DSGTjqVo1fstxVdeYV
	myrQNejXTjgrT8yP1+/RcvzLLBRYEPHLloyfaQ0GwzL2U/Xr6uQkbKzK1Saj6vOK03k9AkNtlZ0o3
	a3LSBp5FQT5EwHjSR+Im7Z2o/iJ3QRLS42SeY2y1d7cSSpa+vWiPWLAB5liEbwQ1XixVe9soJN/RP
	QyTp6XrfZPkCbqgn2M0Dh66dFKuWlsgAyIbrRWUxapcfF3GdPy9cJfhLghvofMWLlrdnGrln+ZBXG
	bCS6lSOZekY2yAq7d+VK4wm8ZmjAkFkKxtOdmAHOElbv3h+WwMuakSbYw1wBK6vg6FsCfxV29KLi7
	Sc8qiFkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIO-00000009sri-0FK8;
	Tue, 08 Dec 2026 17:48:09 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIK-00000009spg-481d
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:48:06 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4adae3eb4d3so23535fac.1
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:48:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752083; cv=none;
        d=google.com; s=arc-20260327;
        b=ex/m6tuof5iHDCAqZ9NHIVwdgvSyDN1P2vFkM6qNWG/PsGQS/DdogbbU8tkK1hufNP
         Jkxx+2POFkxClIivGzZAp6O9mm0EIQwC49xNyXLOehDx3M1p1aXOOSuAe8Pt9i4dIoLC
         y1ciRiFBmIey4BZ6OQIqVt9Kw0zIXGg1kHOr4NVex4vN4EEjmyLgCH2Bg4WEBZF2okun
         s96zn8vEFQ3jhgsFGvWQVNOAUEZmXy4mvkleU8Cyp5/8/gUabUYxL0rwDHx72Q188vVm
         5zJKY+YFbnoWCBsrBRYSEj6NTw8Z2inwFj05JD/nDlu+Kc8kEXA7BCLZJ/OhWTtT3LNK
         X/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        fh=aj41RbabS0RKnunOnEWvu+/oABYrxO3Jz++cgreeJm4=;
        b=LC2y8WfqE23kKBKHFF0MD78l4HgLBrqH0UH4Hhgy9AhTrYj4p/HLhrzp7R7g6mlNEt
         KCqoYdPMh6sImVmKEzQ9MjTEoLXFJx9WqX257YM9cWTQQn+7wYJw8ogRvxTkB3CVxD3x
         +7IvVS0SY8cFGHBaoA3ec98zmdZuln1sW0Glnlrde2Y2JmIV+iqDRlafWQ2x6Y4/5gpi
         HHj7Gbtn6ZT4ZPyXuOYa/GcNUrJTUILigQr54Gz0qLbY4yGDXwhWFHqZuJ9uCs0ZPj77
         1djeaS3oWC7wM5RlxEGb75ORNEIVRkyXK8V3zoT5wyraTpEYWUfIzXZpu5rxh5Z0Zlro
         VpbQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752083; x=1797356883; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=pvYbuwYFohiit7yayyVNyXxRc4d99vR0UrRsO7wqg49Uau0l5qEe7MhkhEc6Qiisob
         ykM8UR7p2/VdD1oPnTEz/n3GLKh6cYNlO58EHxUkQJuGt+ktDjYG3DCkH1TrLJqqnp/L
         zt31u0VwIaEqlj/SwHvwhyrhf/0BzoJ2fln5F4skFnxwjpB2ASd0yBd3VxHD1zBK+b8I
         w0ycqhDny8/9WsRWXyJZu+kpR2xI5qfiB9GgGv6zw+7yzBTElJIl6/ZVxtT5iX6y/iYy
         xZJ1V+9rjk2quypcz8cuRTlHo/ObkzkwPKQmDh96RsF74s4v1LX6jpywFLQlcZk296Qu
         SOZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752083; x=1797356883;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iyb1yCCXoNWzwopeqUCtWDmRJNo6vpZErakVCqwx62I=;
        b=o0zq/4VrIT62akC+614IG6OAZsAysazGNjt/dTpIMWeSoaoNvgxzyfeEWnml6Rc7AL
         T4Qk7vtScqaLaEEovkZNjl+NY8NRfSZXlTosxFb+C8UmwCWzNt50p26xJU32LI0y9Y7b
         eFXsdXpEhDKWeJ9Uj9UcwHQtXJSJ2AzMCPpRPR0YiYjvIkT0n0CJLbFxwTD7XW4/HTe4
         YcNK8FV+D6/TxoH3vhpBa++vgkPwH/wafzig+kxgAKue/undUkCS/7x2elO2NojAMaEE
         Lx3ZFPuupgQVX6RYBrrFatmrVCCMQ1MWYcBgNjfscQTXi3H1G7hhS9PAJTmr27cJRt92
         vd/A==
X-Forwarded-Encrypted: i=1; AL+hErE0gEIpiGRZFlemFfUkszt3GsRl5wgJDCGkO0nJ2i2UN2uwvqeoV5AnBuZU4KdZkMghuMQcTBzFmOTlDAdlxQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHtU0x/qqz5LWaEFxnMjPse9dxR/ShEtTgmP0t04j6VcIYWD0S0
	DhMXgG/8lm466zSq4w63JCFfbiGZhutCsD8xeHwEczINyo1ojIJlt+obJ3qVaHmXPCn5rtzH+/8
	qpc0S3sVxOo1UO+TqmrDvg3iJx80lAdI=
X-Gm-Gg: AZFdTZdCsOmf8GK7Ze3MsRro+vtznEqwHrzTpVkt3Jv4zZYwk+RVz8d6y1Y922nNwe3
	VK/ELuHh0+MfXsDGQs5uBL+FZPzFnvzGetk3hNu8IaUs5pp/KzuqIWyffjac0pNKHXjIBXVByI7
	pafYhNGkMMn2lTGAKVLgEcx4VSCVw3z+xtWjTV/FEmgZiEvTWZaH0uIJeMz9sM0SV8yqTOvif3B
	EGI8FRJbguP1GbhaBs98hxpXmyViZNGcW48MKJUWCQygLZl8iz+3+4BbvTgt2fCIrgHjFtRol/l
	98EWKuKVke6ZH+akQVaqG/LzSJKhtEod04BLFVNQydH6nrHnNem6hzULwWd3MwyLK/YeVj+HAGd
	Qu9My3PMGtG3ukekbpDno0zIcYyfQWCkkux3rVVZLGJ4/Lg4LNzohPAIWRkgxDUaC8k+ujd8t6p
	QUu9j7ZhmuO2RM4u3nqmXfMZ/qEyF2RkkhCkCKRXQRtMLxjCmvFqkYvk0BZzg5E48=
X-Received: by 2002:a05:6870:9d0b:b0:475:e066:7714 with SMTP id
 586e51a60fabf-4e3d680b49bmr12367818fac.27.1796752082852; Tue, 08 Dec 2026
 09:48:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-1-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:25 -0800
X-Gm-Features: Aa3M54rR7XHlzgcRzekkVoepJYEjIH42XY-_rqeRugcGNjNiE84KrzRBEUH_3AI
Message-ID: <CABOQOSWABs1RykARmxByBGkdZHnq-YwS+N8YEyCKLZ7VNxBaXA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
To: dormancygrace@gmail.com
Cc: netdev@vger.kernel.org, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stefan Roese <sr@denx.de>, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_094805_040929_863DB54A 
X-CRM114-Status: GOOD (  29.17  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> PDMA packs two DMA buffers into each descriptor and completes
> descriptors one at a time. mtk_tx_map() stores the skb in the tx_buf of
> the first descriptor, so mtk_poll_tx_pdma() frees a multi-descriptor skb
> as soon as its first descriptor completes, while later descriptors still
> point at its fragments.
>
> Keep the skb on the last descriptor of the frame instead. QDMA keeps
> its current placement.
>
> The same function has three related problems on the PDMA path:
>
> - The descriptor slot is chosen from the fragment index, so a fragment
>   that is split because it exceeds the maximum buffer length reuses a
>   slot that is already populated. Alternate on the number of mapped
>   segments instead.
>
> - The error unwind stops at the descriptor that was about to be used.
>   When that descriptor is the ring tail it has not been mapped, and
>   when the failing segment shares the previous descriptor, that
>   descriptor is skipped. Track the last descriptor that was actually
>   mapped and unwind through it.
>
> - The linear head is mapped with dma_map_single() but unmapped with
>   dma_unmap_page(). Use the matching call; fragments keep the page API.
>
> These were found by code inspection while preparing MT7620 support,
> which uses the same PDMA path with scatter-gather. They have not been
> reproduced on MT7628/MT7688 hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 30 ++++++++++++++++++++++-------
>  1 file changed, 23 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index 6c8b039fad41..afc92e39c5fa 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1422,10 +1422,16 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                 }
>         } else {
>                 if (dma_unmap_len(tx_buf, dma_len0)) {
> -                       dma_unmap_page(eth->dma_dev,
> -                                      dma_unmap_addr(tx_buf, dma_addr0),
> -                                      dma_unmap_len(tx_buf, dma_len0),
> -                                      DMA_TO_DEVICE);
> +                       if (tx_buf->flags & MTK_TX_FLAGS_SINGLE0)
> +                               dma_unmap_single(eth->dma_dev,
> +                                                dma_unmap_addr(tx_buf, dma_addr0),
> +                                                dma_unmap_len(tx_buf, dma_len0),
> +                                                DMA_TO_DEVICE);
> +                       else
> +                               dma_unmap_page(eth->dma_dev,
> +                                              dma_unmap_addr(tx_buf, dma_addr0),
> +                                              dma_unmap_len(tx_buf, dma_len0),
> +                                              DMA_TO_DEVICE);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1597,7 +1603,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>         struct mtk_mac *mac = netdev_priv(dev);
>         struct mtk_eth *eth = mac->hw;
>         const struct mtk_soc_data *soc = eth->soc;
> -       struct mtk_tx_dma *itxd, *txd;
> +       struct mtk_tx_dma *itxd, *txd, *last_mapped;
>         struct mtk_tx_dma *itxd_pdma, *txd_pdma;
>         struct mtk_tx_buf *itx_buf, *tx_buf;
>         int i, n_desc = 1;
> @@ -1626,6 +1632,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                      k++);
>
>         /* TX SG offload */
> +       last_mapped = itxd;
>         txd = itxd;
>         txd_pdma = qdma_to_pdma(ring, txd);
>
> @@ -1638,7 +1645,7 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                         bool new_desc = true;
>
>                         if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) ||
> -                           (i & 0x1)) {
> +                           !(k & 0x1)) {
>                                 txd = mtk_qdma_phys_to_virt(ring, txd->txd2);
>                                 txd_pdma = qdma_to_pdma(ring, txd);
>                                 if (txd == ring->last_free)
> @@ -1673,12 +1680,19 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>
>                         setup_tx_buf(eth, tx_buf, txd_pdma, txd_info.addr,
>                                      txd_info.size, k++);
> +                       last_mapped = txd;
>
>                         frag_size -= txd_info.size;
>                         offset += txd_info.size;
>                 }
>         }
>
> +       /* PDMA completes descriptors individually. Keep the skb until all
> +        * of its mapped fragments have been consumed.
> +        */
> +       if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
> +               itx_buf = mtk_desc_to_tx_buf(ring, txd, soc->tx.desc_size);
> +
>         /* store skb to cleanup */
>         itx_buf->type = MTK_TYPE_SKB;
>         itx_buf->data = skb;
> @@ -1725,9 +1739,11 @@ static int mtk_tx_map(struct sk_buff *skb, struct net_device *dev,
>                 if (!MTK_HAS_CAPS(soc->caps, MTK_QDMA))
>                         itxd_pdma->txd2 = TX_DMA_DESP2_DEF;
>
> +               if (itxd == last_mapped)
> +                       break;
>                 itxd = mtk_qdma_phys_to_virt(ring, itxd->txd2);
>                 itxd_pdma = qdma_to_pdma(ring, itxd);
> -       } while (itxd != txd);
> +       } while (true);
>
>         return -ENOMEM;
>  }
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>

