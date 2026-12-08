Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B78606A330
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 23:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lUmP2mE8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9X2ILfMobda+m6BYEe+5FhzakSDbXm5Q/ntKQBhrh1Y=; b=lUmP2mE8C/NLX8GHJ5WC3LIxzv
	qZAhcQWRV4UKOmO1hO3E8gJrl0q9Bbw6AaeqOsArW10ywyWeqakVvH1Rqd0A29nxKoe1NDi/Jdjlb
	PEau+O8tgs1FIGmILWcUWSEBB52waSTJNON3Ls1b0wcuQgWHbLMn9jFbrIVkHl3w54eK6ZbQof+q+
	ITgyzWrLcocMobI1LymAdBdQCQgpO/Rl74VVrX3flbsVkaLxeAe+9HwCPHRyJ/6kyRbQHrjgmMc8T
	gQTKIrtOUxTX6KPrU1SFZ/99MQcl3pw8HNrLiv0I3xZT7TK6QC0QGqHRFN5qG70vlxRlaUYNkMesJ
	4XHMdSVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb541-0000000AbHb-362O;
	Tue, 08 Dec 2026 23:57:43 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb53x-0000000AbGn-1r4A;
	Tue, 08 Dec 2026 23:57:38 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xb3Si-000000004S1-2HTI;
	Tue, 08 Dec 2026 23:57:20 +0000
Date: Tue, 8 Dec 2026 23:57:16 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: dormancygrace@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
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
Message-ID: <axiZXDT3muhpVkrU@makrotopia.org>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_155737_507617_83256BE4 
X-CRM114-Status: GOOD (  30.66  )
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

see my comments inline below:

On Tue, Dec 08, 2026 at 08:33:26PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs embedded in MT7620 need a set of analog
> tuning values that depends on the SoC package, written partly to global
> registers behind PHY address 1 and partly to each PHY.
> 
> Add a PHY driver for them. PHY package state makes sure the global
> registers are written once; the sequence holds the MDIO bus lock across
> page selection, restores the page on errors, and is only marked done
> when every write succeeded so that a failed attempt can be retried. The
> per-port part uses the phylib paged accessors. The package is taken
> from the SoC information.
> 
> The tuning values come from the Ralink initialisation sequence used by
> OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> 
> The ID matches the PHYs observed on an MT7620A ECO 6; other revisions
> have not been verified.
> 
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS                   |   1 +
>  drivers/net/phy/Kconfig       |  10 +++
>  drivers/net/phy/Makefile      |   1 +
>  drivers/net/phy/mt7620-ephy.c | 175 ++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 187 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index b6331b007ae7..be89e141c5c8 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17057,6 +17057,7 @@ F:	drivers/net/phy/mediatek/mtk-ge-soc.c
>  F:	drivers/net/phy/mediatek/mtk-phy-lib.c
>  F:	drivers/net/phy/mediatek/mtk-ge.c
>  F:	drivers/net/phy/mediatek/mtk.h
> +F:	drivers/net/phy/mt7620-ephy.c

The driver should be in drivers/net/phy/mediatek/

> diff --git a/drivers/net/phy/mt7620-ephy.c b/drivers/net/phy/mt7620-ephy.c
> new file mode 100644
> index 000000000000..a07d1b47bfda
> --- /dev/null
> +++ b/drivers/net/phy/mt7620-ephy.c
> @@ -0,0 +1,175 @@
> [...]
> +struct mt7620_ephy_shared {
> +	bool bga;
> +	bool initialized;

Drop `initialized` and use `phy_package_init_once()` instead.

> +static int mt7620_ephy_config_init(struct phy_device *phydev)
> +{
> +	static const u16 local[] = { 0x1111, 0x1010, 0x1515, 0x0f0f, 0x1313 };
> +	struct mt7620_ephy_shared *shared = phy_package_get_priv(phydev);
> +	int ret = 0;
> +
> +	/* Retry failed initialization; do not retune the other active PHYs
> +	 * when one port is reattached or resumes from power down.
> +	 */
> +	phy_package_lock(phydev);
> +	if (!shared->initialized) {
> +		ret = mt7620_ephy_init_shared(phydev);
> +		if (!ret)
> +			shared->initialized = true;
> +	}
> +	phy_package_unlock(phydev);

Should be done with phy_package_init_once(phydev). Did you actually see
the shared init failing, ie. are you sure the retry is actually needed?


> +	if (ret)
> +		return ret;
> +
> +	ret = phy_write_paged(phydev, 0x8000, 30, 0xa000);
> +	if (ret)
> +		return ret;
> +
> +	return phy_write_paged(phydev, 0xa000, 16, local[phydev->mdio.addr]);
> +}
> +
> +static const bool mt7620_ephy_bga = true;
> +static const bool mt7620_ephy_qfn;

Remove those two.

> +
> +static const struct soc_device_attribute mt7620_ephy_soc_match[] = {
> +	{ .family = "Ralink", .soc_id = "mt7620a", .data = &mt7620_ephy_bga },
> +	{ .family = "Ralink", .soc_id = "mt7620n", .data = &mt7620_ephy_qfn },

Keep it Simple:
	{ .family = "Ralink", .soc_id = "mt7620a", .data = (void *)1UL },
	{ .family = "Ralink", .soc_id = "mt7620n" },

> +{ }
> +};
> +
> +static int mt7620_ephy_probe(struct phy_device *phydev)
> +{
> +	const struct soc_device_attribute *soc;
> +	struct mt7620_ephy_shared *shared;
> +	int ret;
> +
> +	/* The integrated MDIO bus uses the hardware's base address zero. */
> +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> +		return -EINVAL;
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
> +	shared = phy_package_get_priv(phydev);
> +	phy_package_lock(phydev);
> +	shared->bga = *(const bool *)soc->data;


