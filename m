Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD46606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QpB7EA8P;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=t0okyHpD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6aEsZ3UzGRczk7WeO6TMAMBkLAihOQBb69piC+12XU=; b=QpB7EA8P2lYq6dijB7qA/LfZSo
	jvSx4R1mumvk+7wSXiX8sLJ3pHOqp7FJxtsco0ZZ1KsWjnGXTTwmd9TdUYlpIfipfeoSHgkagM7Z9
	yP7SKAHLxHTNf4aWgxwCTT2ebWovHbuUh+PG5H++zKUyWM2XvP4Rzumry7dQDCuVzlmY93XhnFLCq
	7TS9G0hrJjLsm32jr3KpR2tYSnk+1gG0mmEqIhrj8b9RCxbadAZ+dtyDIzBzpdgq1reg++5/bjQ6J
	YMv0QebNP61BCpeCH0mR7FGflaLGng0v9fULvJzwfrBHZKsZ18svnl7Bke14KDa1R2ASNnWDNDbmY
	U66iFolg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6WK-00000007l7r-1qTa;
	Mon, 14 Dec 2026 13:55:16 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6WH-00000007l6O-2cuw;
	Mon, 14 Dec 2026 13:55:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=O6aEsZ3UzGRczk7WeO6TMAMBkLAihOQBb69piC+12XU=; b=t0okyHpDoEMIfRahdNWTjQ5Nos
	Fw2MAY/7TfTRGwZEHYuz7L0DPAtICdLoNNF8a84h3AtgQdQ4qHRb7Uf9u1pGjYOmGBUJqTbJ57cH5
	ypNw77Xeg2orjtMj1jjh599w5E9zANPRCcwejxEcd8wZXe6Qpvj6JFl3NiMas+ohfHxA=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xd6Vj-0055Vr-Gy; Mon, 14 Dec 2026 14:54:39 +0100
Date: Mon, 14 Dec 2026 14:54:39 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: dormancygrace@gmail.com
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
Subject: Re: [PATCH RFC net-next v5 1/8] net: phy: add a driver for the
 MT7620 embedded PHYs
Message-ID: <af1e2928-07e2-4963-a326-8254076cd265@lunn.ch>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
 <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-1-04f79bebed10@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_055513_666900_C50D0A29 
X-CRM114-Status: GOOD (  16.91  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 11:44:50PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> tuning values that depends on the SoC package, written partly to global
> registers behind PHY address 1 and partly to each PHY.

This did not apply cleanly to net-next. As a result, none of the CI
checks have been run.

       Andrew
> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> +	int addr = phydev->mdio.addr;
> +	int ret = 0;
> +
> +	if (addr >= ARRAY_SIZE(mt7620_ephy_local))
> +		return -EINVAL;
> +
> +	/* Leave shared tuning retryable after an MDIO error. */
> +	phy_package_lock(phydev);

Is this because of an LLM review? MDIO errors don't happen. If they
do, they are generally fatal. Don't make the code more complex trying
to recover when there is probably no recovery. Ignore the LLM.


> +	if (!shared->init_done) {
> +		ret = mt7620_ephy_init_shared(phydev);
> +		if (!ret)
> +			shared->init_done = true;
> +	}
> +	phy_package_unlock(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> +	if (ret)
> +		return ret;
> +
> +	return phy_write_paged(phydev, 0xa000, 16, mt7620_ephy_local[addr]);
> +}
> +
> +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> +	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
> +	{ .family = "Ralink", .soc_id = "mt7620n" },
> +	{ }
> +};
> +
> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
> +
> +	soc = soc_device_match(mt7620_ephy_soc_match);
> +	if (!soc)
> +		return dev_err_probe(&phydev->mdio.dev, -ENODEV,
> +				     "MT7620 SoC identification unavailable\n");
> +
> +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev, 0,
> +				    sizeof(*shared));
> +	if (ret)
> +		return ret;
> +

Generally, there is a call to phy_package_init_once() here, in order
to initialise share registers.


    Andrew

---
pw-bot: cr

