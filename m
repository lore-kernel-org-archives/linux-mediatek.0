Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E65606A33E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 17:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AF+rzFpn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LWlxmNqi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=; b=AF+rzFpny8/k8TvEyjlyVxjjOI
	fmhpPIYpzWxmyOqSaXiqQ9B4obYqvlPoR2hgYnet9FVekp1CqdniSeJNKbHswZ511360m/Ear2WUX
	wirEoxaVnk+8Zk2SFnD/dJpKOqOGPzKe6re8y1c1f18L7C4Cj4F6mm6bl8HP8Qkqraqix7VFWnzic
	FQbgku5l7NkTSNIzY4XcUyO7zqedo8scXugPS6zNsLIaSEkUqj3b1Eqkh3Se1THWxQbrRK8nmBTQF
	rKyiBmwCyMwmHJ4aQQMOEGFRsdjgE0Y280JvQdBm29rAsXRMcxdXphuNzzZaRXXox+86cuqDJuMqt
	Fn1YcoYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhq7-0000000G7Ue-3ZZm;
	Thu, 10 Dec 2026 17:21:55 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhq3-0000000G7Ti-3euo
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 17:21:53 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67dae7d3f7dso2518613d50.2
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 09:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923310; cv=none;
        d=google.com; s=arc-20260327;
        b=QsvqaU9gDsQXuSeV4UM1UE0v/Nh2Zzu3RMkft5b0bjthnXXFrgKJk8gA2yPkqY9U4U
         ozNi+zrSKgAwBZHiKvzb7Mpx24vpqPgxvYil7zwEM57TKjDFOxvhTvZ7bHD3lPsPA+zr
         ZvYwJPYXOsFHpQ78nCBZe+t32+6exXeSvUNQLxKaDTd9KJHpCMVNW5Z1I9O5nbRioXy9
         nVnNQwx1ZEIsp/ozLEznirz3nXHWv64VunqFrpzZjMO8MjU35G5NDSOhTlCx44evgu2p
         YEbiZ6bqHWRXVAckP0DIO8RDKfyFE04IRJ/EAu3HlYN5Ex1uwTST4ljozkXS3LOCyGhn
         594g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        fh=6tIx4M4VLWIbXyk1VFo+vu94ErlfTkiwzmy+exumW14=;
        b=lYywf/z8I3LesGfXlXcuYrSKnrR0hn8+RNhlimd1Movv+As+IqUkAgj2Z+jBUFXOfu
         ThqgJhDoH2ZYzrkF9Svdk6WDJAsZ6Ttval1msnIA4HrYMYPsVnvfc8SJmG4U34HsGLaH
         DGCAKuw3jIoSaIaNjhGd/jrPWaeVAnWjTYyhR8kp5D0ARxxuLzF3eREPvxaHeyK6rqEp
         veCtgtNRHROp8YTZyfOl7nwmvymC1YcSDXBRydPjKSvAxXAMYiyoYlQp4aPWNyNwWZub
         9aJWIix0jKzLbzK98hHFbBxkNdHBPzdim5BUMO47iZxm5xUW11pEXz8T9F97pB9gJ2hu
         NQFg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796923310; x=1797528110; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=LWlxmNqiVUUPkaU8iwWu8QtOBtQHPG7QvF9AMQ0km/RzoQmDfSskjXED22v73IWTbR
         /prvtdEtVxfU8PEgZD6/Ui+BSgZfX1omC9qkYnMjD/XPl5o+YZq1BBDoyYI+qaUK5Ap8
         m4uZHHtBFB2pyatfBx5xEX+iApsBLwdp1o3FB2gEH+61NO6g25TiuLPT/2yKBa+cZZqv
         6fyp9SKfJRfY8hUO92ODKjsW2pGOhzGRKKjmZGLJ8FLPut8NWZxwUYR1zzcfFUoP0ELX
         E0HuGdnG7S6EO9iXvvsH4gV2H8NjMOxWwPaCYkjLYts/PVfjWApBBX1j/SzTTU5GfqBq
         e/ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923310; x=1797528110;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XJb0OimIVTNUz8WkDm86EmrBVe1MNcchJMQq541KKHI=;
        b=c6rQa5P0s8PR2D0ugbzrXTalXvQtQL4vRv5bBrvufzKqhauixaL3kefgHMG1nGRP80
         A6AAgKIDSNiM4opOd4Rf715eoYU+fhA56+md1Xl0fy4CQYWxbVwns+zDK8XJzfSHM6Np
         02R/rgUxG1NTS93WZGynQA/8cBHj7dxBkgg9Mxhp6XKDeSspq+bUrecnSvlsFJY6dP/d
         3dNEaD3wTuRjXH7497zS6QukBdKVQPkKgZKzcZL5ln3HtUowSMvWzLYDiuqN5vyJuPXx
         LsTc+4X1G3xRDSfDgg8Sho2lFFspww3pxBXDZqV3crz/0L1FzWmoZgS/GvRzxNcj6uHI
         Nk6A==
X-Forwarded-Encrypted: i=1; AL+hErFx1Z/4+YTBz2Cw3rSbaQ6laOZWiHyC9DdCLnIlPh7nb9LNsLvg1OZhESkhxX6zZNIIhFcIi5EhnimJq/XspA==@lists.infradead.org
X-Gm-Message-State: APuU4Z+YlTS/j92Th1YLn3G1XXVY9lJ/SEFvys23JMjGONqb7877YrOF
	4PFVVotIjYtvzQRkXzDP/Nw+k1eRRPU5zrxGTsLJIgCJPxtb3mKxGp58j5zQC9KXNr6aaI+D1KG
	tgaGA2gOJZ+n3EoIEQ67GXeeJv6CajIU=
X-Gm-Gg: AZFdTZdX5IBe8+nxRF6ISgcJHR1fhpqOGFnj7+TRGWIkOOArn8B7gzACjxM5YCT0QJW
	qn2xdHQw84343RjmFrM0YXKkpgAlg7t/mY5e1pz0izL+lmWPtEBom/N1eLR5Qlimk0Kim6g9DxQ
	fveF3j9QyWQv9QehR1BjpJVn/cWrLzrB+y77K6pEp0Tf6UL20ZPJZX5uviRNnPquO6GyYe1uwTh
	VKwiRcmoeC7L9xY14yrJM6Dz2kzkjwMaZsUQkKroT44AJWkIduhR6daFxYphYp+stj5TcV5t+Tn
	RRZBiVWXvgZKYsKmyS7D1hS/ZaBHQP9dBa5PFi17Lo0t1mYOU9Yt23bx90BwQMuKkaXAFUCVa2H
	8/doYpx5R3pdtA6r/6AK0AULPLZJjJJW9Js7l5UbCqA4Mm7NmrPaGnG74Y/6pGOrXRdRJbKBC4A
	WKdaOAxeJD4GmkrsSKLwNo7s0nKpArMR5roE0TY5i2HIB1UccjK8vghza3EEtWeCabxcwHkSGj5
	sm9Wb9msDq2C9PzPPyM
X-Received: by 2002:a05:690e:408e:b0:67d:f3eb:9e80 with SMTP id
 956f58d0204a3-680500bd5ecmr8544d50.61.1796923309986; Thu, 10 Dec 2026
 09:21:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 10 Dec 2026 12:21:49 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
	 <20261210-mt7620-dsa-rfc-draft-20261208-v2-8-18fc0c79bd05@gmail.com> <7f59002383e686509974449e2f64e4f6703d9182.camel@pengutronix.de>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Thu, 10 Dec 2026 12:21:49 -0500
X-Gm-Features: Aa3M54p564DCKLrZH_Eo_63lA_-r97BToYsATmpvup8hYW_U9kOWqzDFL75CAm8
Message-ID: <CAKb52URkmeAMx8+rxR8xoN+EM08Y53ZKAhoN_8p4hPDKQqJPXw@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v2 8/8] net: dsa: mt7530: add the MT7620
 integrated switch
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_092151_932685_AFA979A2 
X-CRM114-Status: GOOD (  32.69  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Philipp,

> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.

I checked EPHY_RST on a ZBT WE826-T2 (MT7620A rev 2 ECO 6) using
uncached reads of SYSC RSTCTRL (offset 0x34, bit 24). It read 0 before
assertion, 1 immediately afterwards and still 1 after 11.019 ms. It read
0 after reset_control_deassert(). The delay was for the measurement
only. The mtmips reset callback also clears the bit in software.

I've switched mt7620_setup() to reset_control_assert() followed by
reset_control_deassert(), checking both return values. The EPHY reset
handle is now local to mt7620_setup(), and the MMIO probe uses
devm_reset_control_get_exclusive().

With those changes and no added delay, all five PHYs bound. WAN and
LAN1 negotiated 100 Mb/s full duplex and passed traffic both ways.

Thanks,
Gleb

On Thu, 10 Dec 2026 17:53:07 +0100, Philipp Zabel
<p.zabel@pengutronix.de> wrote:
> On Do, 2026-12-10 at 16:27 +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > MT7620 contains a memory mapped member of the MT7530 family with five
> > 10/100 PHYs. It reuses the existing bridge, FDB, STP, flooding and
> > mirroring operations and differs in the following points:
> >
> > - indirect PHY access and receive length registers at other offsets,
> > - no in-band CPU tag: the mtk-oob tag protocol is used and the CPU
> >   port carries plain 802.1Q tags,
> > - a 16-entry VLAN table addressed through a VID mapping, with entry
> >   zero reserved for VLAN-unaware bridging,
> > - packed 16/32-bit MIB counters that are extended in software; the
> >   gigabit CPU port is sampled every 20 ms and the user ports every
> >   tenth tick,
> > - a link interrupt handled by the switch and delivered to the PHYs as
> >   a MAC interrupt; it is requested after the MDIO bus is registered
> >   and masked before unwinding,
> > - a shortest receive length mode of 1518 bytes whose VLAN allowance
> >   does not cover S-tags, so room for two VLAN headers is reserved when
> >   the mode is selected, without going beyond the 2 KB frame limit,
> > - fixed MAC configuration that follows the embedded PHY status,
> > - no EEE, no traffic control offload, no external port 5.
> >
> > The hooks that only MT7620 needs are added here: VID mapping, per-port
> > link interrupt control, interrupt teardown, software counter storage,
> > the VLAN receive allowance and a named reset. Errors from VLAN table
> > commands are reported for tables with a VID mapping only; the existing
> > switches behave as before.
> >
> > The register differences were checked against the MT7620 Programming
> > Guide, section 2.20.
> >
> > Link: https://github.com/openwrt/openwrt/pull/24493
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  drivers/net/dsa/Kconfig       |   3 +-
> >  drivers/net/dsa/mt7530-mmio.c |   5 +-
> >  drivers/net/dsa/mt7530.c      | 557 ++++++++++++++++++++++++++++++++++++++++--
> >  drivers/net/dsa/mt7530.h      |  41 ++++
> >  4 files changed, 590 insertions(+), 16 deletions(-)
> >
> [...]
> > diff --git a/drivers/net/dsa/mt7530-mmio.c b/drivers/net/dsa/mt7530-mmio.c
> > index 5d467be2a32c..773867448dc1 100644
> > --- a/drivers/net/dsa/mt7530-mmio.c
> > +++ b/drivers/net/dsa/mt7530-mmio.c
> > @@ -13,6 +13,8 @@ static const struct of_device_id mt7988_of_match[] = {
> >  	{ .compatible = "airoha,an7583-switch", .data = &mt753x_table[ID_AN7583], },
> >  	{ .compatible = "airoha,en7581-switch", .data = &mt753x_table[ID_EN7581], },
> >  	{ .compatible = "econet,en7528-switch", .data = &mt753x_table[ID_EN7528], },
> > +	{ .compatible = "mediatek,mt7620-switch",
> > +	  .data = &mt753x_table[ID_MT7620] },
> >  	{ .compatible = "mediatek,mt7988-switch", .data = &mt753x_table[ID_MT7988], },
> >  	{ /* sentinel */ }
> >  };
> > @@ -44,7 +46,8 @@ mt7988_probe(struct platform_device *pdev)
> >  	if (ret)
> >  		return ret;
> >
> > -	priv->rstc = devm_reset_control_get(&pdev->dev, NULL);
> > +	priv->rstc = devm_reset_control_get(&pdev->dev,
> > +					    priv->info->reset_name);
>
> Please switch to devm_reset_control_get_exclusive() while you're at it.
>
> >  	if (IS_ERR(priv->rstc)) {
> >  		dev_err(&pdev->dev, "Couldn't get our reset line\n");
> >  		return PTR_ERR(priv->rstc);
> > diff --git a/drivers/net/dsa/mt7530.c b/drivers/net/dsa/mt7530.c
> > index 4fab10e89f0f..39830a9e0a47 100644
> > --- a/drivers/net/dsa/mt7530.c
> > +++ b/drivers/net/dsa/mt7530.c
> [...]
> > @@ -3296,6 +3652,118 @@ static const struct phylink_pcs_ops mt7530_pcs_ops = {
> >  	.pcs_an_restart = mt7530_pcs_an_restart,
> >  };
> >
> > +static int mt7620_setup(struct dsa_switch *ds)
> > +{
> > +	struct mt7530_priv *priv = ds->priv;
> > +	int ret, port;
> > +
> > +	if (!dsa_is_cpu_port(ds, 6) || dsa_is_user_port(ds, 5))
> > +		return -EINVAL;
> > +
> > +	priv->sysc = syscon_regmap_lookup_by_phandle(priv->dev->of_node,
> > +						     "mediatek,sysc");
> > +	if (IS_ERR(priv->sysc))
> > +		return PTR_ERR(priv->sysc);
> > +	priv->rst_ephy = devm_reset_control_get_exclusive(priv->dev, "ephy");
>
> It looks like rst_ephy is not used anywhere outside mt7620_setup(), so
> this could be a local variable.
>
> > +	if (IS_ERR(priv->rst_ephy))
> > +		return PTR_ERR(priv->rst_ephy);
> > +	priv->irq = of_irq_get(priv->dev->of_node, 0);
> > +	if (priv->irq <= 0)
> > +		return priv->irq ?: -EINVAL;
> > +
> [...]
> > +
> > +	ret = reset_control_reset(priv->rst_ephy);
> > +	if (ret)
> > +		return ret;
>
> Is this a self-clearing reset? If not, calling assert + deassert would
> be more appropriate.
>
> regards
> Philipp

