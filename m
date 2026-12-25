Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B86606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 17:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4dtqfhZ8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UGttGDUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=; b=4dtqfhZ8/LRCjSpHVfaCUDHzW0
	15z5f1I+oZNZoZ5+JAwKlvV1Ri6TqRCzgYKaivLCYOzzfY59q8ypbuF/JcRGVVVjqsgCm86DnzJoE
	u5uPKh9fIt4nwtGStovWSegRmryJ2N3+ANzQ77mHQEa461AjvrqyF5Cg3CrQ6RKkL2yOtIyw+BYxS
	rxdvarXc8jZBt/wrh61NyV5RRUtb3WJe1G7ELg0X9W4K/gZU7/AqVaG17RB+8gUo/wUikHOzqrtko
	H2LDP6KB9Sa+A5IyJsENsfvm3w47splTwlCVESCdAXLbzcjcH7iF0KuG0tzTmMOTXvdOebOZphkjY
	SqXLVPMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9XN-0000000GcyE-3uDS;
	Fri, 25 Dec 2026 17:57:05 +0000
Received: from mail-yw1-x1134.google.com ([2607:f8b0:4864:20::1134])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh9XK-0000000GcxK-09tG
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 17:57:04 +0000
Received: by mail-yw1-x1134.google.com with SMTP id 00721157ae682-8b90d6e5074so33536217b3.3
        for <linux-mediatek@lists.infradead.org>; Fri, 25 Dec 2026 09:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798221421; cv=none;
        d=google.com; s=arc-20260327;
        b=Tgn3NBNh6vdzjBrs6uDhvqEl8q8GsahtqAdtCeJszFBWGWHgjy8aI0GvoA0OXahNGa
         4OyHxAtQtxegTQgWmcqofV26bU4wyaDAHbAtEuC51Cvh4D9c3NNjU4KL7ta+ibrQQkRm
         5ROK8/XMN0VgjwyzyC23HjUj6QNg2u5CEzt3+uxY0Ur8kj0VIbpLAU4jbbTa7DyLdB/P
         Lm+9pks8dhkGt8+APBhjIQQhi3xj2oNzzUN3/JccYnZ3lRHsydIDCySSkXbkqFbRhmad
         lVd59dg288hQx2h49hEDr0QRDq9eMHz7Jhu8V4Id/Y7pJGKq2KFIcrjeLZiROO0S/LiB
         EbOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        fh=0eyPqNNpdfwk3vSSOjXBctCkHVUOTdRilBNBeyrKpXE=;
        b=QH7vQYRCFI7M4sSsfhGn99DHhizHzIOpyyFaCk9FgxMHRrroKw8P/YQXfpIHOqZV2u
         kLgHFTUqNYIPwXtyNETKzfzYB22u6nh4/ipYceiVaSLQMAbQmaKbxD3xaRGE0QjUJRqJ
         lSEwtMh0trBL0t7RVgp56LrINrh5Jr0R2ASFKdv5wr4pNYq8iL2OPvTRAxjL9ourFdUT
         Oj37zeMeGB4erlXfi0qCLszrRgH6KyT3BxeOb4uOT0DZ1n2p+rszO/Hn7n5o7jZ0Eytm
         G58QkoS+josVn1ymH6r+p4ZEbbS+GE8g6zU4g8Yt+zD8Pl+m40zmFQ3Ic4Gd5HuoSEF3
         yJ+A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221421; x=1798826221; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=UGttGDUqTLdx5BSndzT8Tvd0nSr4QHOL4vol5yHGvg4nZMCIuSUJJ4lLgqUxTpwko8
         QcPJSQGfo1oJnTH7tdnXdOTKnPrLE7Vo6GzJxY6UWzbpPAixpq6QolSawSn7iivsAko/
         +FAU31rZzq8Jd0TJa9o4GJ0VKG2AsBgGR1xLizmgShoBgNZ2sco/NIXzJeKzjRLiuvGJ
         bL8u4scEVWDpJA/QBIgBlSTIik3UIf48d+6i959Aw+PT6Mh0z1uSTyU9YV5tYRgjulW0
         2OcbrT6pjDRsvYsy/dxI7okPT7KX3ygWq+uU7vv4NqG8yiuUm/SKYV/w2PxTDoZm3XPF
         QpjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221421; x=1798826221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=YRUskECfaBXwqrIS945sIJAFaI5NxrbOt0A+XkIEuUGJ1ujIb5p+67V9GJ/nrHZO7x
         NC0y3dtVWmt1YKoUc1YGFiASSc7z5r8pM6KQrHfw8TUqAuUnxjSxqurcReMRdvwUpULI
         0cv7qHN7gBBJmwsreASlLx/4dIILWWexC2ysonbdVy03rly8YSMLAgQVMZiqZvoNqYFA
         opgRHC7aTbJzNyvIMgOa6JiPlQaO/tf9zNRXlkH4HkJRu5VEeKnzrg41oN86QU+cQ6Vi
         8wG4/Dy8hgEeoqOsafnYSiTH115xZFbxDpsuJ6Y4cds+7wC/QBkgfpEGIX2nKF8SheVQ
         4qrw==
X-Forwarded-Encrypted: i=1; AL+hErH75zOVXvEhecQry2ISi1Zz/YySZGCoCEcM/0sdwornjg0k6LlP2rsMei8uRBVRheI186TRHJF2tYYkpX9O0g==@lists.infradead.org
X-Gm-Message-State: AB4q+uHgPcv/IIiA2+oWYFFs8xbv1JqIM3PH1Tz6c2v92ihYgYTCSsEK
	diOujQmtIUqPBBFQlv7ri28vRU21bzfxaDN+AWIDYDcAoRiNp/v7Gw1qQKw3Vn8ttEMHGyNp0JP
	Ur9P6+zHqzPadSZ2R7NBC9jDp2wFFzq4=
X-Gm-Gg: AZFdTZdixjNfOhDHxvBM9wCPSmLIP0pv1lh5r/pRz0aq9iHoLCP7TaBM96s/HI64Y1L
	Ajhxnnu9g5Bt/84D8qwjFoxmf58aGJsMd3MAw5qJWAvFmz2XnMYip+Rc+7EkPAH55tqpuE0MxO4
	EuyFRkD0ChOsQEw5/CEaVZQBcoBvFLl2yS7utKJAd9u7s4WsgEQaLMYHd1aFEBi7SoOBUdZ1aDC
	RJHPkObJ9ymWJzJ9bQt7VFXRqTUFdKghS85vA6L+ImROkYjq0VSofm+/JkQcUY0j6pIf6IQsXO4
	AfC3kC5CMd0SBK5pha8PCwWGPrRsDo33BdmU6sVmCnAG10iWvZopKQ/Fh9jx1CNM0U+/DiYRs1t
	4A/LydjVEYG/rrJ6AYKZEY/YzMEWpVglsG5gMOd3Pn6GOeHXf829MVxYYvu8up+gFMKLe0GXwMR
	oW5o+b6kWYhSIM832/D+O60nGnE9P9tYErzYAjcJKGSlQxYUINte7qiE+jl8KQjOjBTumvwKzS+
	9KENpj3wLq9grMsdwLUBQvexslQtR6OrrOC2s8dpFI=
X-Received: by 2002:a05:690c:dd6:b0:8b9:3e5a:3e58 with SMTP id
 00721157ae682-8b93e5a499dmr14496827b3.103.1798221420722; Fri, 25 Dec 2026
 09:57:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com> <179772795961.3147.2503981041254255886@kernel.org>
In-Reply-To: <179772795961.3147.2503981041254255886@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 25 Dec 2026 19:56:47 +0200
X-Gm-Features: Aa3M54pI2ykTlifXjcPL94_4aH4J7Rdf1D7Hkc4CZvpDyre_d_CrR5FGwjYeTWA
Message-ID: <CAKb52UTfU=m9-eYnV3dxg0v=g-SoFeFp1XSJc7H-v+oV++KR8Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	joey@tinyisr.com, nbd@nbd.name, daniel@makrotopia.org, naseefkm@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_095703_095669_0C0164B6 
X-CRM114-Status: GOOD (  12.06  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Resending as plain text, the first copy was sent as HTML by mistake.]

> What happens if the MDIO provider sets GPC1.PHY_BASE to a non-zero value
> from 1 to 4?

Shared tuning would go to the wrong address and the per-port values would
be off, as described. But no provider does that. The only one is the
MT7620 switch driver from the DSA RFC [1]. Its mt7620_setup() clears
GPC1.PHY_BASE (register 0x7014, bits 20:16) and resets the PHYs before
the MDIO bus is registered, so any value left by the bootloader is gone
before the PHYs are probed. It also has no support for external PHYs, so
nothing needs the internal ones to move.

This was tested on a WE826-T2 (MT7620A) with my current switch driver
draft. With the switch driver unbound, PHY_BASE was set to 8 and the PHYs
were reset. They then answered at addresses 8 to 12. After binding the
driver again PHY_BASE was 0 and they were back at 0 to 4. WAN and LAN1
then passed 20 of 20 pings each.

> Could the base come from the hardware or the provider instead of being
> hard-coded?

It could, but the base is in a switch register, not a PHY register as in
lan8814. The PHY driver would have to reach into its MDIO provider for a
case that has no user. I'd rather keep it simple and add this together
with a provider that needs a non-zero base.

I'll keep the code as is and state the requirement in the v8 changelog.

> This isn't a bug, but should this paragraph go below the --- line?

Yes, I'll drop it from the changelog in v8.

[1] Message-ID:
<20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>

Claude (Opus 5.6) ran the board test and helped write this reply.

Thanks,
Gleb

