Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF3A2606A330
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCT4riVY;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCL3KJo0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=; b=PCT4riVYqktYVQvU24Kl0hqlNv
	blrhIGpH6ivcWkZ03ti+la6ZN4402ghaWwR2W16LemWwCs3nxkh5cahN5/xNJYkXkrAnHnUWVqHu+
	fodz7BtgJDQ/7ePKxGbXyxgw0EsTB4PQ6fYS/cYFheymI0CmScSe7D92q+HxqWbUvf9h3j2wUKeo3
	x5j44QNbcnKWcCWPdLoU2WyUNuFwApGfa+j6DGzBvKgM81DpUEdp27p7O/DTTNaVajV7nuAalV0fC
	Hxi5BQdDcgC5I4H4axoRf9uZ/RVNhhxAtbvH/niCbP8XQO6EGffwlffYT7xG/0PF6QHCWp4Dx3Vaz
	rXXpG59A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCwM-0000000BDKu-0MH4;
	Wed, 09 Dec 2026 08:22:18 +0000
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuu-0000000BD7C-1bY8
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:18 +0000
Received: by mail-yx1-xb12e.google.com with SMTP id 956f58d0204a3-67c0bd676eeso521145d50.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 00:20:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804447; cv=none;
        d=google.com; s=arc-20260327;
        b=I+Dkg3YGiAl+YL52GW6/0WahxHmgCeAm+VAmiAPy5Z8/2x9iXvhkXqmymJQMfDp1ax
         +FerNJatl8fn0IM1lk8vlljGfv1xBYY+8WwCKvg2AMYIl6CaAmD2u/xVFnXL7AhxH88F
         eHI0B46CYHi6snDOvhCH5qx8zt911/2EVWmpwhu2q3BLt/8xwLZm7nDi17+6sHh2iyf9
         WXxm4jMxhmelMeHZo3051AbVLrFNJrTIvwpJn2eWqJmPKZbyAjL2GcppQIv1SrfMfsyy
         4UJ2/+oyFXwh5DZWAr2I6dBjl7h4D3iYsb3D7nS+Kttxkvs8Zw19KeSOTkC+zE8oo+5P
         t4Zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        fh=B5xUB4uJYGm6AMu3mWS1lDiORhIIkSsZQzUMLGKtD6o=;
        b=A0PrOSdRPRg5Jylwshz3JBKvQP9a02r0c5HKHm4xgKS9kgxEagckSCnOg+m+XfT4D5
         dtbR5anphTjjl9onTORAVB8NpGWXE7q8Xo8nKDhZmPzyCmxe8+LaXELsHCBnGD59jZNU
         8ox7bbxGe4PG/XpHfXBTgh3KeWhfhDy9dJuXmfZdqjqTlUj5WUTk7S/G99P8i39fDU7f
         Zzrvsuy8Srj7eOP18WsjWCgCyW6BGcaAyK9WY8P4cdVIUz3b8Yy9u3mZC05vYa5A9yrj
         aiookqGrr02eZ/WNE34Ffnd4wsOcqPAIEwtBz15OSDLsSfdrI2IbKXMj5puehzQK4Ygu
         st5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804447; x=1797409247; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=oCL3KJo0QXXy6Xz8U+cj8uRLt/HrVAMhQCfQgomSWRNjhJcpXu6fBA95iZnRPVFuzc
         gpIMmsSbfL2MdBGH3XLsSIor4/k/8aol0JhD4G2DlFED3Ndj1ASJeiUojXLVR2qiOEp1
         /iaZkEeA0oZ22Bc97DWqEm27Nbue6r1XSRuvnG+Jwa0Q12mbUC2aTsKuXtU57c8bMG0h
         nO3glkcM6XpIT7pj3WeaZbi2QK6x1LsjV8biqFC40HPn7wok0liHcXbIdsj6LyXTfgQG
         Pp2JrHdL5l949v+ptzh1VKWkRlBtljL0Md0HuN4fZq3FyV7yZ+SqBfY1WaS2nK4efYFw
         LNbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804447; x=1797409247;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=81LTY2qDMIceMxqTO6xiukditUkJFMaXVtoHh53Ners=;
        b=N7K7f6ZALY8sNTYZSgqB5KK6vnzpCVV0dpUQ7YW37se/C8nd5hy7eCHF+SioNNH2Na
         qNFIFg/W/o8KKl+pjWY6UvjbcSEwDQW3lVs7MQNiSeXeQZ79yKVQ2DYtCdDXbxq35Bcu
         P9hvYbtJ1qVwrpeC9I10JVMcscKBWkMWCn9gwgdFYzXIyM7VrSds8yKTKkHaNkbUlueS
         JQMUXeuRN3nbF9Xv/E1v/IN9cNQ8WvpBa07wv5SYt4178lTnD5UyimSH6MhWfKRbSUmF
         Va/0b/Et9caARPku9c3ARssYLZogM8T4UQ4ngvSFTO0GjEmak4RXYzU8vEa1B+obrXjz
         YtoA==
X-Forwarded-Encrypted: i=1; AL+hErEPAyU8c20CaxkKL2dsfZ5cuHlZ9p7rOo5DOQVmzjQkyB/OrQTDhcUe0Ifu16SoCdg8iXtJyej8uD0DVJMV3w==@lists.infradead.org
X-Gm-Message-State: APuU4Z80pEvz6EfzFdO1IJv/G1wfsjgjlDK4JBAF+vqKLrXMeYCDQveV
	y748Uaflw9dpEv22htKxgA6qeKEUZ3YnA8rUb29XIAG2MKiFR7bdiTn9oATD6Bge2W69CPTypnz
	LFYwI8sf6RpCh9ccY16pX8or6jQfxLGw=
X-Gm-Gg: AZFdTZfGYi3yV1XB9VcRqn8/+joaS7FxISDCCJO5FfjgN1m68HmBAb0mDxx9uPe7/Lz
	TXlFtqOzwUgvA9CNEi2ZAbLdKHGza/JpE/uK3kMx2fwx2mV3TmHmxC27xJdS3OkGmn1xvItLjQz
	EWu/1+p2PAWB8VnCNCp5MfCVaCwZ6lSbOHSJouHY3zBuanRLtWmFx+M82iAJ6JlTEaU2eE02K/P
	TkvWqgKZ1tNYdtbMu+3zpnmGKH7ob5RlYBCcaO+qJORj6D+7K/Qlw6MCBpsoC2ZNZFvgfbRFZys
	4h1BOpZd4SiQ/NRMmpKvAO02S7kaJS4jNudcHfZTnoVnxwHf6XleZ2huKWKjk1NDj3pJRjRHQpF
	WcvQ929ucXtV5JSZt82f5Bh0HEpTbiBpxlKcf7UubTyDJ/DEGA9hqpjKMhOmfEEjvyqsqeuozmn
	D8seZPH+Pvf7gTC7vMxIa6UijWekD9F0SDOjGiI7pCiVaAknLpdOfHfhx9DYTIkNDdxzmTHq+PK
	/mSrecPIsBQWryMJ1R98N3szmRgumeea1aB2a0=
X-Received: by 2002:a05:690e:13c7:b0:67d:c167:18da with SMTP id
 956f58d0204a3-6802dad938cmr1005291d50.21.1796804446911; Wed, 09 Dec 2026
 00:20:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:46 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:15 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <axiZXDT3muhpVkrU@makrotopia.org>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <axiZXDT3muhpVkrU@makrotopia.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:46 -0800
X-Gm-Features: Aa3M54pQBnSbRTfXSeJqL4MknIvJ2fd10Mj-WiVM5T5lbzfAglhEOUNul03CN18
Message-ID: <CAKb52UTEjL_7eb9R85dArtksyQvq1y5gp=TYShC-szSCZn1Tzg@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Daniel Golle <daniel@makrotopia.org>
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Qingfang Deng <dqfext@gmail.com>, SkyLake Huang <SkyLake.Huang@mediatek.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002100_698987_60E04AD3 
X-CRM114-Status: GOOD (  37.66  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Daniel,

> Did you actually see the shared init failing, ie. are you sure the
> retry is actually needed?

I found no shared-init failure in the WE826 logs and have no hardware
case for retrying it. I've switched v2 to phy_package_init_once().
The package lock covers the sequence and its return value, so a second
port sees the same MDIO error if the first port fails partway through.

I've also moved the driver under drivers/net/phy/mediatek/ and used
match data only for the BGA variant, as you suggested.

Thanks,
Gleb


On Tue, 08 Dec 2026 23:57:16 +0000, Daniel Golle <daniel@makrotopia.org> wrote:
> Hi,
>
> see my comments inline below:
>
> On Tue, Dec 08, 2026 at 08:33:26PM +0000, Gleb Pesin via B4 Relay wrote:
> > From: Gleb Pesin <dormancygrace@gmail.com>
> >
> > The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> > tuning values that depends on the SoC package, written partly to global
> > registers behind PHY address 1 and partly to each PHY.
> >
> > Add a PHY driver for them. PHY package state makes sure the global
> > registers are written once; the sequence holds the MDIO bus lock across
> > page selection, restores the page on errors, and is only marked done
> > when every write succeeded so that a failed attempt can be retried. The
> > per-port part uses the phylib paged accessors. The package is taken
> > from the SoC information.
> >
> > The tuning values come from the Ralink initialisation sequence used by
> > OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> >
> > The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
> > have not been verified.
> >
> > Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> > ---
> >  MAINTAINERS                   |   1 +
> >  drivers/net/phy/Kconfig       |  10 +++
> >  drivers/net/phy/Makefile      |   1 +
> >  drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 187 insertions(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index b6331b007ae7..be89e141c5c8 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
> >  F:	drivers/net/phy/mediatek/mtk-phy-lib.c
> >  F:	drivers/net/phy/mediatek/mtk-ge.c
> >  F:	drivers/net/phy/mediatek/mtk.h
> > +F:	drivers/net/phy/mt7620-ephy.c
>
> The driver should be in drivers/net/phy/mediatek/
>
> > diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
> > new file mode 100644
> > index 000000000000..a07d1b47bfda
> > --- /dev/null
> > +++ b/drivers/net/phy/mt7620-ephy.c
> > @@ -0,0 +1,175 @@
> > [...]
> > +struct mt7620_ephy_shared {
> > +	bool bga;
> > +	bool initialized;
>
> Drop `initialized` and use `phy_package_init_once()` instead.
>
> > +static int mt7620_ephy_config_init(struct phy_device *phydev)
> > +{
> > +	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
> > +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> > +	int ret = 0;
> > +
> > +	/* Retry failed initialization; do not retune the other active PHYs
> > +	 * when one port is reattached or resumes from power down.
> > +	 */
> > +	phy_package_lock(phydev);
> > +	if (!shared->initialized) {
> > +		ret = mt7620_ephy_init_shared(phydev);
> > +		if (!ret)
> > +			shared->initialized = true;
> > +	}
> > +	phy_package_unlock(phydev);
>
> Should be done with phy_package_init_once(phydev). Did you actually see
> the shared init failing, ie. are you sure the retry is actually needed?
>
>
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> > +	if (ret)
> > +		return ret;
> > +
> > +	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
> > +}
> > +
> > +static const bool mt7620_ephy_bga = true;
> > +static const bool mt7620_ephy_qfn;
>
> Remove those two.
>
> > +
> > +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> > +	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
> > +	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },
>
> Keep it Simple:
> 	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
> 	{ .family = "Ralink", .soc_id = "mt7620n" },
>
> > +{ }
> > +};
> > +
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
> > +
> > +	soc = soc_device_match(mt7620_ephy_soc_match);
> > +	if (!soc)
> > +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> > +				     "MT7620 SoC identification unavailable\n");
> > +
> > +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> > +				    sizeof(*shared));
> > +	if (ret)
> > +		return ret;
> > +
> > +	shared = phy_package_get_priv(phydev);
> > +	phy_package_lock(phydev);
> > +	shared->bga = *(const bool *)soc->data;

