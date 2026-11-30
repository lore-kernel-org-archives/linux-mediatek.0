Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4250606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 08:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fYRJu6vx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iIFwoxR8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=; b=fYRJu6vxOanNpADzPbPjQkC9ep
	W1UoHsmB6XFgiPYWMnxRiRN71hSLhToUZDNd6seiLEs7xKHH5du0bYUtoRTXBMwxfVh86bTZI/kfy
	yI2Am7KIPWMbgjfGWfEP/GD+vrRsgRYu6Tu4HRk05/j5Pm30dbsUmUNAcdrXNsgjKpaMuudnpBteX
	W8qxtRHubaz4IoLHJv3UoWsPJoGJQ2AT+AH9OlARznxfuFcQXjjy3sDhs9zt4Bq5ciLkd/4eblkmw
	Hm2ouy9o7rkpJW7Nz3i2pBvNnZjhme0O8W9WHThyBjmwVF2ZrMpZdprHraa+zkiBibP5qfTN63M8i
	2+8lLJig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwK2-00000003fw9-45oq;
	Mon, 30 Nov 2026 08:01:15 +0000
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXwJz-00000003fv0-0HhI
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 08:01:13 +0000
Received: by mail-ed1-x52b.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so10265044a12.0
        for <linux-mediatek@lists.infradead.org>; Mon, 30 Nov 2026 00:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025669; x=1796630469; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=iIFwoxR8s2s5/SrO8dJKnEW/wFahib88Bs0QPQq3oEL9MaZOEewsui2/OUiwwYrADW
         A51nRRuarjv/ak0a9RcuR+TME2gD/XEp15LRLdOrD7V9aY7lHBIM2QZ6MLXMzcqUm3Ir
         ja8sTlmdY7lp0erMKxD+pGwE5VsgL0f7IxNMvFp7+jN2NEeJxQ7NgCOBFrbB2pJr7ZHm
         959T7jEJr9Wk2gJrDYZmEtWeL5KDYKOybtlxekROSynkF+zapPTwlLU/BNCs6jWrlmdO
         qA0XY3zBerbOAz/TmQ8bTPF5zT7CRlwu+t+LPMLypW7x66kXu1cJSBP9GQLU7E1YkuYb
         66Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025669; x=1796630469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BC3/cguxOofAUOGj6HnJ+e2u92rc/r/ol4MeAvmd1ek=;
        b=Z5hC8PGBK2YHOx54sS9gE22MkM71ktBIpMWVOMp69xz/47lBEuK/gpssWZbQIXnmOx
         aigSOl13Xfeew2kRQCq2EEMQm0ujRgVWw4TppBnIhGC8zgBieLtOI5jU13JhvseSJatg
         UzECS/Ro+5KjOgCFU9f5twJ3G3Sl5iJrtm1h2T/M176n8YzXSYx8kRUZt5mgxJieiBsl
         grbKIqBrqZQLq12qmskXtHGbSIUArTfhKBjMYIIgl/WkrzQeBk12rzG+90/XGXznurD/
         MwQ3M2mnHL1YdQE2ssltq/KugD44kcjNOmc8WaiBs/mDDvSoHp2Nrw302ia5hyACakUz
         x78Q==
X-Forwarded-Encrypted: i=1; AL+hErGyNnGGtpQA4HV94D3/CswURVJVrx2/svkY4PHdWCBHMFVHmU9ssPEWsgyuC9gZjuHLGRMYtkGKrQCtsyRxIA==@lists.infradead.org
X-Gm-Message-State: APuU4Z/zgap1Bptgyvl7uDRE49F9rzcYv3JpwmI41i/w324qmseEYioo
	q+k4uUgpGiDh8S+wISwE+s5yOyB4aGWdiFVn1OOWfzfuL4mbckZ7JWFp2r3JiQ==
X-Gm-Gg: AZFdTZdkKg70PFnA4A5FN3z++3tJIT0HXjKRStkvcL4mEol5XM3zTqUvDccZOrFy5oG
	MgTjv0j3eDSgd0p3s+OQcWyUDpXYvvok1OgGYSby8PFoUI2L8lKhxtfwTeMOFfaIGX/30oiyDSt
	VzJON8zGxYwDXl3yWyD8as00cqpm1XJmF7J4CrowjgoAr1KQdz68FJjPpJqjBiCiZzxjjnRKykx
	7K9U8DjZ0UinJWOREWPJQmTG3cnGIkdG8RBdGMNu/R2KE7v8dtcNZCu/CFWD5IyFgskDhnnGZmj
	BbDlwLWeMrEGctma+kiYEj75gDo8YQxYm2jwL0e/1r2BPBlo1fY4fAZDID6+BYM9me0IWnYIp1p
	rZ0AHjXJHDq62j8CFq+jK/pxUSflz0QyBY06RTdRKmVXjsCTwe+qafzSmery9wzRLvtiRfBRLPK
	iOpc2UEAzn9CG+P11MuOfqO50J7Y0GwWEPLVOK5yUzSCYp0OJ0HC4NvglkTPEVMYraofSWV/VLK
	3rizdPB++3RmrLpnVvgbcGI7lf0IrTVSSpkr3G/XUm+R0z3aqdI2uQTWNFSIQjDKw9tM7w/c+Gr
	YVFb/w8x769LfY7J8X+KzDqn
X-Received: by 2002:a05:6402:1ed4:b0:6ba:7eb0:a289 with SMTP id 4fb4d7f45d1cf-6ba7eb0a426mr17319493a12.12.1796025667895;
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:2ed4:4d4f:5c90:9359])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm62476951f8f.50.2026.11.30.00.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:01:07 -0800 (PST)
Date: Mon, 30 Nov 2026 09:01:05 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] arm64: defconfig: Enable MT7921S support
Message-ID: <aw0tQQ8YrTJzMAot@owl5>
References: <20260310-mtkdefconfig-v1-1-717eb3e6eea7@gmail.com>
 <177850089272.133673.2886390087848759794.b4-ty@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <177850089272.133673.2886390087848759794.b4-ty@collabora.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_000111_117362_B5439819 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

On Mon, May 11, 2026 at 02:01:32PM +0200, AngeloGioacchino Del Regno wrote:
> On Tue, 10 Mar 2026 16:52:12 +0100, Gary Bisson wrote:
> > Enable MT7921S which is the SDIO variant of the MT7921, also called
> > Filogic 320 [1].
> > This driver is now used by Tungsten510/700 platforms which are now
> > included upstream.
> > 
> > [1] https://www.mediatek.com/products/broadband-wifi/mediatek-filogic-320
> > 
> > [...]
> 
> Applied to v7.1-next/defconfig, thanks!
> 
> [1/1] arm64: defconfig: Enable MT7921S support
>       commit: f86e8870547299cb6ee5b8c29d7e35d942b4bc39

Do you know what happened with that commit? I don't see it in master
yet.

Thanks,
Gary

