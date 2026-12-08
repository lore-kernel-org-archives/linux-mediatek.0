Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01EB606A333
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TsBmME6I;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9/7IEtk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=; b=TsBmME6IYXNnDAB5C0e0qvHCFB
	KzavU1cfp4upJ4IyUaZZSJ1Chm2hu2sjidMZiyq2bUcKkCNn9PJA0dT2KNVvRdDnVYcW2O13hsuJe
	jYAy0FVil0mVrabF3xcXohkmNOgcsVrKjL4T7TMmE+PgSh+Yepv50XEey2lnIqWLwAj8XFAIwh9Yk
	VhmJIG+cboZmiZrpaB0E+HIk9nVChvwC/Azb3wRJGRDlf37T4v4CAkOWb4l9jU2AHtsgdT2DjT9iQ
	apv7boXm2aVv/4Dj5ZRIe3OPbJH0aGshi6tTS7MX8LvCKJ1yYAEyaofuoHA7BMIst6UtRfuOBdosW
	MjekZNqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIZ-00000009sxW-26cJ;
	Tue, 08 Dec 2026 17:48:19 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazIS-00000009su1-3ACU
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:48:18 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-71aea92f666so2763617eaf.2
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752091; cv=none;
        d=google.com; s=arc-20260327;
        b=OClRpqgVCCpbTSIBbr+I6ds/9bV/grIUIQcQuxLNCP9FRqbgHGgHsEWxs/J5l0hnRD
         JmJ7bEb3Ianc+1dyhKLrjmjiPwYszomRjAYPI92/dPUY/LZwQP4hQIA2OO0oc8hnRfEs
         qTumr7LEigPdGnupzoCjErA4haSEvSIqmt3bD+yIWweJe9khc2KK4l17v0s5BuvHNHWB
         cZhZiskPWj1ofUoSqe+cFXCSdNQzFFBh4toqx1Xxbf0YTOeqONZtQqnSWIIzWm0Jpzad
         dmRs7sJSz4e5Rq3vmv+ubUUwH35e8UJM4I+lUERGMoNiuR31WBg1lzQQjs9/U5d4tGso
         8FmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        fh=qbiW3hMLq7ZkVoeGTfvVMMonIIaVhKMEkIJ6eHMxSIU=;
        b=JVuuRrwaLCO3lNGTpEL4efctFjGmV+K1kLnMC3mhOmt/gmMvMnU/kdPGrEvAm7HHYe
         KkSRLGd7gfv39OJrpugSP4b401DGpVkh0TJ1hFHjacjeRXgGYzddH7+tAdy96uFwhmOO
         VB/+r+aOSnnNtApZPAdxFHoj9Mf2PjyPMo8TtBT0WAJZp0XXtWMT8TO+z1lUHy0hz6BU
         oBB0dQR/rk1plpTji2nfYpIVnjjndR6bKlUARfa5d6FVe1dpqGMfREyWBoq53OK7so91
         PpApfPbL17JWaHds5gK94+GJEzu4suzm4afyNgZ4Qqv3cuyUdqxVbcj5VrjE2IthTD/Z
         jxwA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752091; x=1797356891; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=v9/7IEtkLc9nsZTaklbFdwwCVW4Vkd3KBOl+xmP6BcWKv2v4lXIlA67C38R05K20VI
         kz2KaWYrrTQ9pJuzwV1zEhvxURD33q/fpG7z4UwMuaM3D+obCiZ9BY7Dsd8TXYxA9fmU
         C+7Pu6aSI5ZI03aReiIir61fbQApheaBLy+I179KqqS4lfBmCCUNib2huGemKQUNNQ6Q
         PQBEL0IS2/lcUdZ8CdiQiQOEFIcvHR5ymPXV7Z+SPiUgCc07ynWrgRz2z4PDKZAbP0H2
         0DPtGm3hxqDOAwRiaUO5zeaFPNCFnzAOq32ynlb7rhFaJUidSQr7+0xOr/cRuUt5YnkY
         YRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752091; x=1797356891;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=77gH+ADMc1Hx8H1KeVdlT7qjmBNSDpzADzY808FJY+s=;
        b=qkd6M5mJqZD6JgggdoYxfYlY6fFFqS8rYiMc9hVDQZKJ8u9qKdWVNQJP5PlxFsOsaK
         s0e8tv1yYeTB7/NzA6o3MmQa0kG3Xjgr1VB4+KiMfJCQhpnX9gOMuScpUzJ/2nRXS9eP
         jheJGmUm9P2GUS1MhI3qWGvBR2qjik4fsa+hUyLaP/iiMqzqnQkI+T4xfr+820bxDJAD
         WtGXhjCh/toWdQa7q47KD1I3MOLnKrpA1CA8a4gZ8J6c4Yxwntv7GcVflMW4jo9eO5/P
         zHAUilqZbDsrGxhiyaWsprhOGoT3YSwsbuNfctHBx5638914TT+3G5QXw+CXZsowT/vd
         hqcw==
X-Forwarded-Encrypted: i=1; AL+hErFSx1vIt2DQzgwMKbvexpKD3nWIHU0BxMdfuVwcR1EgFCYtxyxtY+YWCDavg/Mj5V+emjMy8OpQNplFa54TBg==@lists.infradead.org
X-Gm-Message-State: APuU4Z80CiMPXxEfNcwpEreAeZl0/ZkYUh/4xpNxQ7gdDzB2/ig3KBGG
	nEVGfYYbBm0F4wJGgCGT7IKivXiejfUCr61Nyj+hrWdvUn7K8fviCjYeVj/z2ql6Q6eP1nEH6jq
	HhsskW4IlhHThE+M7ahp8u2SWv3m9jfc=
X-Gm-Gg: AZFdTZcSD+TsWVYcrogO2uExYmeKE5psVZdEsF1jsSsn1CHibQUNx5/7SsJ+s/8YoLw
	4qE9nNqFM92F3+PUDf5zweXO1XWmIWuQjVGU8Ftwxyj/2YyzX5ZB0vxgLUfLUKV/f/gttAzZxBW
	PA7XBGYR/ftbeOFLXoCT6i44N8cMvQc+YWMrKN4VJBnTGd8foPjfB0hmgeBd4QquTbNoFx8Ym3k
	4eELMRI26ccs9pPmVqvHS72heNo5WJQF1ggtLvf+0EGSA0Vhhe0qAM5mCO5qNgtoNjGtrjTZMIe
	Gypjw5jeu4xyErXDggX7k7cHomjqofmaxW3BDe32rZdJqt3jtvhw//1igbS/nDWiTW1SYRuWVKZ
	deIXR23PbMHpbar95hP1328NQNHQRe+UNKraQSxvG+SBVastjTOgKgUNj6uwsc6T8cstdKnP3eV
	SnKD+Ak/hH4KroKFf0P3z2RvjPhruchW8bDUo14UhFPse5nON3lAJXQpGdWgNdV1s=
X-Received: by 2002:a05:6820:c2c9:10b0:71a:fcbf:248f with SMTP id
 006d021491bc7-71c29c19d9amr170613eaf.65.1796752091382; Tue, 08 Dec 2026
 09:48:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com> <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-2-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:47:34 -0800
X-Gm-Features: Aa3M54oU1QYwHMvNjqOSDi4ECmiPAMHK0IofnIleGGTLHJMC6asZIk4xFUixMIM
Message-ID: <CABOQOSW78WRzWsqFuwVrr51tuoozhN-iFRJz2JSi+2_f=MuibA@mail.gmail.com>
Subject: Re: [PATCH net 2/2] net: ethernet: mtk_eth_soc: do not unmap
 completed PDMA TX buffers twice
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
X-CRM114-CacheID: sfid-20261208_094812_839790_83509637 
X-CRM114-Status: GOOD (  18.63  )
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
> On PDMA, mtk_tx_unmap() decides what to unmap from the lengths stored
> in the tx_buf, but only clears the flags and the data pointer when it
> is done. A buffer that has been completed by mtk_poll_tx_pdma() keeps
> its stale address and length until the slot is reused.
>
> mtk_tx_clean() walks the whole ring when the interface is closed or
> the hardware is reset, and unmaps every such buffer a second time.
>
> Clear the lengths once the buffers have been unmapped.
>
> The lengths only exist with CONFIG_NEED_DMA_MAP_STATE, so this is
> limited to configurations that keep DMA unmap state. Found by code
> inspection; not reproduced on hardware.
>
> Fixes: 296c9120752b ("net: ethernet: mediatek: Add MT7628/88 SoC support")
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> index afc92e39c5fa..1d60af957d1e 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -1432,6 +1432,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                                dma_unmap_addr(tx_buf, dma_addr0),
>                                                dma_unmap_len(tx_buf, dma_len0),
>                                                DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len0, 0);
>                 }
>
>                 if (dma_unmap_len(tx_buf, dma_len1)) {
> @@ -1439,6 +1440,7 @@ static void mtk_tx_unmap(struct mtk_eth *eth, struct mtk_tx_buf *tx_buf,
>                                        dma_unmap_addr(tx_buf, dma_addr1),
>                                        dma_unmap_len(tx_buf, dma_len1),
>                                        DMA_TO_DEVICE);
> +                       dma_unmap_len_set(tx_buf, dma_len1, 0);
>                 }
>         }
>
Reviewed-by: Ho Jie Feng <hjf3108@gmail.com>
> --
> 2.53.0
>
>

