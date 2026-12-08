Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F001606A31D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:50:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=naKou9Ti;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IRyEoJ7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=; b=naKou9TilxcLx0eCLR5vYYhuaK
	3iMSMlqJCSPTWWxvc2Hdb+sIbMg09FF1VWlrls6lcpRqrAqKzGSa+I1ZMK9sPg8s8Xy2hBtsE4wHz
	DX9Q/o7W2EsxRxzMCVvNKRMyclYv/rhCN5scL5eoRrX6WQrYKKU33LMODMyazEse299qLthH+/9jE
	kRKX7at7fOo0kYrZWEM9KdxqxkPZC0+U2esASgNUX6y8LpXRIBMKBtxO0UaVyz0cCLq4P8ol4E2YT
	vmWrQqkd5ml+x97W2FRsNPBAlHlzuQBcTGAQKTAjZ1dWnSLkF1z0CZ9QS9ZpcFHLy3KwNbLMHKgq8
	wONdINDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazKF-00000009tNS-3r5z;
	Tue, 08 Dec 2026 17:50:03 +0000
Received: from mail-ot1-x330.google.com ([2607:f8b0:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazKA-00000009tMA-1n8X
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 17:50:02 +0000
Received: by mail-ot1-x330.google.com with SMTP id 46e09a7af769-862a5b64755so59341a34.2
        for <linux-mediatek@lists.infradead.org>; Tue, 08 Dec 2026 09:49:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752197; cv=none;
        d=google.com; s=arc-20260327;
        b=XZAfDUmwB5KR+7QRUOl2qspmAFAOsxe4ySAeN85NRHSh7Rz38OcifV7IuZE1irUIYc
         vHW/xNWLqYZVVmU1EHsiLn34tMLQZpUySrXbgFZ9ZKFI5h5U+k1un0565bdgdIn19okx
         2T/4q3AFyIrW3Ep5AjyUjAOggZmGYRPDvqcKG6fJvh56ILFul46k3xY17fShYNJzqH7f
         Oxa0kKZ7pY5ILsLy8lpnqXcjcArznYt9NGuBa+QBqJIKsGusUooK/ee4oLyLTpL6dON0
         upB3Ov/K504071OGmSH35JULhsmQosgNZtm3SJVYeECpfE7IIheROc4/N9NQrWihQGsh
         nZCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        fh=NxGKi7X3d7oGVrtrdRxj38uYfeVULRCSJ3Vrg1pdqiA=;
        b=LQQO47QrL0ChSqRYH3JbN7bA34D0JyMW92bg/ZYR/lseVfK+bDj7nalb0b/clNaujW
         EtsqZfbXI3NtlZLKnLzr0+l0PXRyQ/xvCVsyEekRk4e9Uex1gqq1xqOGbj+IPdgD9J9f
         pmuVhMkLTYz3lrJ6/Jni/SfdpoTXyDKAGAi0ulvpJHoTvEnEGNhegBLIYmtbjlTTVFPQ
         yOTRYcP2lAedg8uVQnpmkBuiZEQ1OUfkdH/+JsDT+FdhJ/kChJ1erzP3d/OZgJ2cZjQR
         tOir2kGNjqEXwpP6F7zzT75OAS8G2REOJbJGJjUJcQH8KTFu4wDHcGasUXM9EMQPjH7f
         vMkA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752197; x=1797356997; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=IRyEoJ7qFGzRWkfEFgy8Q0UmG7fHlj9l7up1Ayf/D69m3c9R2Mj6JXIA9Vn9W4tpPq
         ipzH1lEq22GrcxRNd6VR8/FWblF7YoejJExMSUgSIpWekFEY0z+TBh5EQJtM9QzGcVjY
         l65+YkMC3urTIrFHtsrVVdgQastbwuGQCs0F7d/Mkr6V1LHj9QAeLNgioN3dMWX9yVDy
         gDyaM9nrPJquf9cHmOrZwVKYmrmTizqvshwq43k1sxzp8KaWNAAV00kknYdS5zj/z9xf
         8embShk53hMXZErC7Tw7l289Vw948d3T+mS3oI9zxYai62b9JpbVVCMJ24JPzK6Wjidy
         6VKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752197; x=1797356997;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sv5kKevj5Jn0ASasX4mpCA1GDy0JpnX+mbDw97UY5aE=;
        b=0xIiS4+DfTPOta9wAnYYJhM1Y+AQ50wfckj2Hjjo/HlAemIhbniiYGVBsjU1goOENL
         yPSBnnILo+NK6+qoig45vxNFhpLYxQqFVYHyL/q/x70SiOzbGo+Rm7dp6xFlpLUuEdGz
         nPc+HM9pLGSzc6kJmx/DZJ/NRmuP6CyJUe6uzMDFqvBq45DERDvYMrPG+aPQyA21QRb3
         sJhRCZbAVxmIYGWn06dqKe/hfOPHvY0tDzKNF7fmMKemi8q98P4BKHCoFfCU4iqs6Mwe
         TqgfLVk+CR/k0nodgjWUz8KTN8SqG8JrZrltEHTQRa1FUppT9gmpWRvjwE/cGeeLBnmF
         nxKQ==
X-Forwarded-Encrypted: i=1; AL+hErFH+isdQgyWyaq1P5m6O6JI5pV1KaTTdkzjabfPp9xrSL6Zgto0vtk+/+7hM1RgOVY7jRPQIKy8usz0n9sJCQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8QCaOVwIUEr+1iKDUnZpS/U0HjElA8uTe0j7h1hj39W6+x1Gnq
	/MrazYQQ98ZEwxht0W2mLrUu7X+jsyotyP6suMPxh4WAOxR2vpPbcinUtPkHap5mwH89zFhq1dH
	wFC15HT8sWprexHAyH+b54zXdSwZP/Is=
X-Gm-Gg: AZFdTZdRVZNdslccbpSw7G4Ga8LXVoV0ZOuYdv5y+QEpluYC8STB+ah17OgWwDhiwqi
	jluqp4jduLt9N/Xnmgs2kPBvyOZC+xFrKS9ihE9XTyp9S21jKgZ4T4wONVbm9+xip1gnrO+Q9tC
	9birvR2yFJ7kgB7ItXi8yB5ttdsdIF02WS4jXQmtlq+se8W37mAL5W7r5Dg61BpImdFnuxu+CEu
	ILiSSQvR5D+li8e+a0pQ0BMN6oqO8d0+ZWNMuL6qcZa1pO1r4i2FdfRkscdz02KoMU/2lFVT8Hq
	u09CXBtBENkwYSou7vwLwJ/u82RZsTu7xRrJtc6f/q5WAB+dcD6A4a1iiDO78CuwB6+6Ra5tqeq
	mvA+tRT2vtGw8opjxy9k4AI7im209pilDXWQwKXMcOIjO0Pnaye8gJLom6cwSWT180UZ8BWE5Vy
	EjP/GJxQ/9KRG638Jl/x39TIn1FIVlzOizN+DGd5IDmb7KWnfVtyapE7n/GlUkjks=
X-Received: by 2002:a05:6830:4491:b0:844:4959:e840 with SMTP id
 46e09a7af769-8643c43d5e3mr33381a34.21.1796752196738; Tue, 08 Dec 2026
 09:49:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
In-Reply-To: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
From: Jie Feng <hjf3108@gmail.com>
Date: Tue, 8 Dec 2026 09:49:20 -0800
X-Gm-Features: Aa3M54q8QQ19Cwa4OpScCCnnIO3ucniArC6-wUKb_gEQbSyNt9cV7Un1Q2_LyPQ
Message-ID: <CABOQOSUJSJHMUfSDo1nKGVfmY-x+d0bE1DdcOHMxFbgXAZOtKA@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA bookkeeping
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
X-CRM114-CacheID: sfid-20261208_094959_920551_E5DC1CEF 
X-CRM114-Status: GOOD (  14.72  )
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 at 09:46, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
>
> PDMA packs two buffers in one TX descriptor. Keep the skb until its
> last descriptor completes, match each DMA mapping with its unmap call,
> and clear the saved lengths so ring teardown skips completed mappings.
> The first patch also corrects the shared mapping-error unwind, which is
> used by QDMA as well.
>
> These issues were identified by code inspection while developing the
> MT7620 port. With these two patches applied to net at 06fe740f7bec,
> mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
> and arm64. The standalone pair has not been run on hardware. Earlier
> WE826 tests covered a larger MT7620 integration tree, including active
> teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
> or DMA mapping failure injection is claimed here.
>
> Codex assisted with analysis, preparation and validation.
>
> ---
> Gleb Pesin (2):
>       net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
>       net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

You might want to send this in too:
https://github.com/dormancygrace/net-next/commit/c865cc487e7008aabd7a6616be5515b7541a657d

I can drop this from my patch series in v2.

>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
>  1 file changed, 25 insertions(+), 7 deletions(-)
> ---
> base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
> change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
>
> Best regards,
> --
> Gleb Pesin <dormancygrace@gmail.com>
>
>

