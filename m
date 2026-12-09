Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42AA606A333
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 00:20:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HmH6RV/y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Tr2ehxs8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=euKy8FUVcYS20xMmZolASH649o7btuJkxK5nGwiMD7A=; b=HmH6RV/yKwwVVnUeJJ6yeuiSHN
	/N0pEAGqNVppnJ5dWQG20nBOZxdwBPWFmrAE09iclNwaCOxoj7OQRVxMUGvaYQaQnJs28LCqYHwuH
	ZUBM+laYr8LDggkkBzv4GUPC5kr/5yltTGvXQQkZGRfxwvb4jRHydQqEzkEU9m+6PGzzY1lD4jThJ
	f4f7ohTMf3BFA6EOKc5X16cgYrnScm+6X0xmCVTcgdgn+aFvgh+XZa2HXm/YoSqgSRWImsO1+W8YN
	Iea3dr7GyEkigCI0XaE2sa3ztbtxGmGoXm5+U0O0hRtKdNeXNcTTPD6D9GBK2XmsxVvwzCFRtjBLC
	2FWYNWGA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5QA-0000000Ac6n-40Gq;
	Wed, 09 Dec 2026 00:20:34 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb5Q8-0000000Ac6E-10AW;
	Wed, 09 Dec 2026 00:20:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=euKy8FUVcYS20xMmZolASH649o7btuJkxK5nGwiMD7A=; b=Tr2ehxs80HPyyIc6ubJn31YZy0
	tLFT8aLkU75ZtfzrJba/2NgnD8zaFhz0EhyDnupxXdBicAf9fPQDa7C9gqH25ybgyL+BIThe6W8DJ
	LgLSsa2qTB+qjAz/rpsEyYlavWwUSoJOcRt5efVElebH0YKpXGZNjUFA4eDS5cuWbXIg=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xb5Pb-0041rg-72; Wed, 09 Dec 2026 01:19:59 +0100
Date: Wed, 9 Dec 2026 01:19:59 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	"Chester A. Unal" <chester.a.unal@arinc9.com>,
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?utf-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>,
	Landen Chao <Landen.Chao@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
Message-ID: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_162032_627981_2F55B937 
X-CRM114-Status: GOOD (  18.03  )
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  MEDIATEK I2C CONTROLLER DRIVER
> diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> index 30e9d22c8d1a..c52a25c98993 100644
> --- a/drivers/net/phy/Kconfig
> +++ b/drivers/net/phy/Kconfig
> @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
>  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
>  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
>  
> +config MT7620_EPHY
> +	tristate "MediaTek MT7620 Fast Ethernet PHYs"

When you move this into the mediatek directory, watch out for the
sorting. It should be based on the tristate string.

> +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> +{
> +	static const struct {
> +		u16 page;
> +		u8 reg;
> +		u16 bga;
> +		u16 qfn;
> +	} tuning[] = {

Strictly speaking, this break reverse Christmas tree.  You might want
to move the table out of the function.

> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
> +
> +	/* The integrated MDIO bus uses the hardware's base address zero. */
> +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> +		return -EINVAL;

Normally, we would not hard code knowledge like that here. If probe
has been reached then one of two things have happened:

ID registers are address 2 and 3 have been read, and match this device
driver. That means there really is hardware here which this driver can
drive.

There is a node in DT, with the compatible set to indicate this
driver. Now, that node could well be wrong, and all reads which this
driver does will return 0xffff. Bad things will happen eventually.

We might put checks in the MDIO bus driver. That is a step closer to
the switch, and it allows the PHY driver to be reused by a number of
different switches which might have different numbers of PHYs.

	Andrew

