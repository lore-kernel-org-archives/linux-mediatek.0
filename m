Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A2C606A329
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:04:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MJTR+qVN;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CtCBookW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=go3z3hd3Kp6DPV/Aqw4jTlv+nrSHaMmCD2mSMYE30pI=; b=MJTR+qVNd88G3M
	MAiBknHYaV8fBDBBLRZkTmRXEMF6Qel4EVxaOp5OGCuUJylU9vVyE2CBbMwz6hIte/kHsg3RIUpeD
	Vy8iWZGWCJ6Pp20ZhicRioWLeUU2Sr8m6V0YjScT19Eh3FvYTu3KRPWr4Gk8jE8b+YqJrQGB91uI7
	INMXc+GUmTMjCLCDCQ2YoneX94RZWjIjD/WrnVW+xT8uvN12kYXHPnqPfegcx3pikru0B6b0t+nll
	EYc8vfF+Ez8LVpX331pBAMIFAyAcXCbF/KFQoKUr8v2pvCSJ5Y8fbmAK9geMiEflbHOPGo1FzHx/y
	O40PKOez/PG8a3qEeJAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeks-0000000FNYQ-2jJb;
	Thu, 10 Dec 2026 14:04:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbekn-0000000FNVZ-3mKz;
	Thu, 10 Dec 2026 14:04:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7D75344ED1;
	Thu, 10 Dec 2026 14:04:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7230B1F0092B;
	Thu, 10 Dec 2026 14:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796911453;
	bh=go3z3hd3Kp6DPV/Aqw4jTlv+nrSHaMmCD2mSMYE30pI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CtCBookWAGGwl1WF5AmVvoGo5rM+x2Khf29utJVx17W9c1gPqe813hesG3GHuCJSQ
	 OR8hXegXAoGva1B2X/G33si2Arvjt1mh1Ogq5usW6X8EwviDrS+Sea5ccENL5JHn9G
	 x/sOBAiPPkTM1tdrzLSl2pJICl0H3iirDVxUhqlN7y4dr2NsXsh3b0VbItFtWlcUnD
	 QirPRJVI81qXNeYPvzE8mg8HFutAL1Fvnm5vslXi7370GIN0WM+W++D0ebHrgL5vAg
	 msCkE4G0ejdTo2XmD/P1bvNy9TWdGM3H06rXJJPvzKsR/3v6Nx/w32fB1KHzet7N+Z
	 ChQv1AwwtfhnA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373
 SPMI PMIC Regulators
From: Mark Brown <broonie@kernel.org>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: lgirdwood@gmail.com, broonie@kernel.org, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
In-Reply-To: <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
Date: Thu, 10 Dec 2026 14:04:06 +0000
Message-Id: <179691144690.176092.17471848872421729253.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3152; i=broonie@kernel.org;
 h=from:subject:message-id; bh=tZDHFmjBMkU15eQnDdrJwtwMcAgVoOg01QUUpb8dbQA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKlNoZ/O6Z0SIXHxa41+Y521tNzpx49mxGuzX9e0zcji
 aFHZGJTRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACYyX4jhf7yhtL1Z6JzUz1tr
 1v562VDe99TGZM6Gkyx7vhttzuh+FcLwP06+5ZnfLObsI6LXUgvUstUi3V3ygucms8/bZBCzQVC
 NFwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Add a driver for the regulators found on the MediaTek MT6373 PMIC,
> fully controlled by SPMI interface.
> This PMIC regulates voltage with input range of 2.6-5.0V, and features
> 10 buck converters and 21 LDOs.
> 
> This PMIC is usually found on board designs using the MT6991 or
> MT8196 SoC, in combination with the MT6363 PMIC.
> 
> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> ---
>  drivers/regulator/Kconfig                  |  10 +
>  drivers/regulator/Makefile                 |   1 +
>  drivers/regulator/mt6373-regulator.c       | 759 +++++++++++++++++++++
>  include/linux/regulator/mt6373-regulator.h | 155 +++++
>  4 files changed, 925 insertions(+)
>  create mode 100644 drivers/regulator/mt6373-regulator.c
>  create mode 100644 include/linux/regulator/mt6373-regulator.h
>
> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
> index 390d109ad932..b5eef6aab6ef 100644
> --- a/drivers/regulator/Kconfig
> +++ b/drivers/regulator/Kconfig
> @@ -1014,6 +1014,16 @@ config REGULATOR_MT6370
>  	  This driver supports the control for DisplayBias voltages and one
>  	  general purpose LDO which is commonly used to drive the vibrator.
>  
> +config REGULATOR_MT6373
> +	tristate "MT6373 SPMI PMIC regulator driver"
> +	depends on SPMI
> +	select REGMAP_SPMI

You also need IRQ_DOMIN for irq_create_fwspec_mapping() and
irq_find_host().

> +static inline unsigned int mt6373_map_mode(unsigned int mode)
> +{
> +	switch (mode) {
> +	case MT6373_REGULATOR_MODE_NORMAL:
> +		return REGULATOR_MODE_NORMAL;
> +	case MT6373_REGULATOR_MODE_FCCM:
> +		return REGULATOR_MODE_FAST;
> +	case MT6373_REGULATOR_MODE_LP:
> +		return REGULATOR_MODE_IDLE;
> +	case MT6373_REGULATOR_MODE_ULP:
> +		return REGULATOR_MODE_STANDBY;

set_mode() doesn't implement _STANDBY?

> +static int mt6373_vmch_eint_enable(struct regulator_dev *rdev)
> +{
> +	const struct regulator_desc *rdesc = rdev->desc;
> +	int ret;
> +
> +	/* Handle pulldown/pullup here as this needs to be set before power enable */
> +	ret = regmap_update_bits(rdev->regmap,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR,
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT,
> +				 rdev->constraints->pull_down ?
> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT : 0);

This looks like it's setting an interrupt polarity - why is that keyed
off a pull down?

> +static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
> +{
> +	u16 key;

This isn't used, it should warn and fail to build.

> +static int mt6373_set_ocp(struct regulator_dev *rdev, int lim, int severity, bool enable)
> +{
> +	struct mt6373_regulator_info *info = rdev_get_drvdata(rdev);
> +
> +	/* MT6373 supports only enabling protection and does not support limits */
> +	if (lim || severity != REGULATOR_SEVERITY_PROT || !enable)
> +		return -EINVAL;

-EOPNOTSUPP

> +static const struct of_device_id mt6373_regulator_match[] = {
> +	{ .compatible = "mediatek,mt6373-regulator" },
> +	{ /* sentinel */ }
> +};

MODULE_DEVICE_TABLE()

-- 
Mark Brown <broonie@kernel.org>

