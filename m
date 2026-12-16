Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580BF606A331
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ALb9PioD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SfYmY946
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZnB2Ld9xKyPJFDPkvGIi6TjJ7bl+yHKsN4yY24kyUHc=; b=ALb9PioDBgB/JXFddPLPL5d/wT
	Gc3MM4mDq3YUhHFH4IOzJnSjqg429LoAT0reVVJTeJpoUE+GgxayxbESSyx2PXbpfSuxUiIiqcMRK
	X5fMtoqiXGxA0bWTow3qxmQdKBtXLVTW8Ro/1CnUdZJM/6xRCyotkLMhriJKmIFL9AxyPUpUkIeqJ
	+tfRQtticK/MaL6xbXPsgKnxKjDZNPE7C2+lDQrrrgVWUGrpOHmakzqIactS98Op/J493kor62ZxM
	x5+8FaunaM+6OcPPO3PPBMFijzOT1GGE71AYoqg/PBp4FXvSI0Hy8IVj5+o/lkZET8nasGlmU+MiC
	lcJmkHRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoqi-0000000DpSH-04Z6;
	Wed, 16 Dec 2026 13:15:16 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoqg-0000000DpRi-1EjK;
	Wed, 16 Dec 2026 13:15:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B955D61518;
	Wed, 16 Dec 2026 13:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C0A61F00936;
	Wed, 16 Dec 2026 13:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797426913;
	bh=ZnB2Ld9xKyPJFDPkvGIi6TjJ7bl+yHKsN4yY24kyUHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SfYmY946ImKmtwazzk8b9SYzLg7ucSgpDlDVYNziWc63eDNCiLTD3UbQn/b6uC/6o
	 0DHzCfpkNaTf2DBU7avRaaYw0kh81LG8QQsN8XmsPS3NZIYI/giWLQCfbsWVXFZAzR
	 rVsBSmKr+DWYbpImB5oZ06VIrlwck0AUGZ1zeB1x4cJdeOM6GltmTGGh2f6YpUiU2g
	 orgscxiz+hsI2BHJH1qe9+PM6xawzXgQnNO278s8tqto7QOp84BKADwiJ7POdiYl1T
	 R+BqffWUXq83vWy6z1R6DYMP3BbD4hPuLP9Raq1svI7qQ8wqnGRNRg4yxlpKeZDkqy
	 UEJKfq+dLy8OQ==
Date: Wed, 16 Dec 2026 14:15:11 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq
 scaling
Message-ID: <ayKO32b5kfNxaWAM@lore-desk>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="S55NyY5MxZbeWTPW"
Content-Disposition: inline
In-Reply-To: <20261216063717.1771359-3-ansuelsmth@gmail.com>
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--S55NyY5MxZbeWTPW
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The NPU can scale to different operating state from idle to normal to
> turbo. Attach a passive devfreq that will scale the NPU frequency with the
> CPU with the use of OPP table and opp-required properties.
>=20
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  drivers/net/ethernet/airoha/airoha_npu.c  | 60 ++++++++++++++++++++++-
>  include/linux/soc/airoha/airoha_offload.h |  3 ++
>  2 files changed, 62 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ether=
net/airoha/airoha_npu.c
> index 4d3195eb00f7..107b2ed61273 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> @@ -12,6 +12,8 @@
>  #include <linux/of_platform.h>
>  #include <linux/of_reserved_mem.h>
>  #include <linux/regmap.h>
> +#include <linux/pm_opp.h>
> +#include <linux/clk.h>
> =20
>  #include "airoha_eth.h"
> =20
> @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
>  }
>  EXPORT_SYMBOL_GPL(airoha_npu_put);
> =20
> +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned =
long *freq)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +
> +	*freq =3D clk_get_rate(npu->clk);
> +
> +	return 0;
> +}
> +
> +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *=
freq,
> +				     u32 flags)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +
> +	return clk_set_rate(npu->clk, *freq);
> +}
> +
> +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> +					     struct devfreq_dev_status *stat)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +
> +	stat->busy_time =3D 0;
> +	stat->total_time =3D 0;
> +	stat->current_frequency =3D clk_get_rate(npu->clk);
> +
> +	return 0;
> +}
> +
> +static struct devfreq_dev_profile airoha_npu_devfreq_profile =3D {
> +	.target =3D airoha_npu_devfreq_target,
> +	.get_dev_status =3D airoha_npu_devfreq_get_dev_status,
> +	.get_cur_freq =3D airoha_npu_devfreq_get_cur_freq
> +};
> +
> +static int airoha_npu_devfreq_probe(struct device *dev)
> +{
> +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> +	struct devfreq *devfreq;
> +	int ret;
> +
> +	npu->clk =3D devm_clk_get_optional_enabled(dev, NULL);
> +	if (IS_ERR(npu->clk))
> +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> +
> +	ret =3D devm_pm_opp_of_add_table(dev);

I guess this change is not backward compatible since the device probe will =
fail
if the OPP table is not defined, right?

Regards,
Lorenzo

> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n"=
);
> +
> +	npu->gov_data.parent_type =3D CPUFREQ_PARENT_DEV;
> +	devfreq =3D devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> +
> +	return PTR_ERR_OR_ZERO(devfreq);
> +}
> +
>  static const struct airoha_npu_soc_data en7581_npu_soc_data =3D {
>  	.fw_rv32 =3D {
>  		.name =3D NPU_EN7581_FIRMWARE_RV32,
> @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *p=
dev)
> =20
>  	platform_set_drvdata(pdev, npu);
> =20
> -	return 0;
> +	return airoha_npu_devfreq_probe(dev);
>  }
> =20
>  static struct platform_driver airoha_npu_driver =3D {
> diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/so=
c/airoha/airoha_offload.h
> index 7589fccfeef6..ac776dc31487 100644
> --- a/include/linux/soc/airoha/airoha_offload.h
> +++ b/include/linux/soc/airoha/airoha_offload.h
> @@ -6,6 +6,7 @@
>  #ifndef AIROHA_OFFLOAD_H
>  #define AIROHA_OFFLOAD_H
> =20
> +#include <linux/devfreq.h>
>  #include <linux/skbuff.h>
>  #include <linux/spinlock.h>
>  #include <linux/workqueue.h>
> @@ -167,6 +168,8 @@ struct airoha_npu {
>  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROHA_NP=
U))
>  	struct device *dev;
>  	struct regmap *regmap;
> +	struct clk *clk;
> +	struct devfreq_passive_data gov_data;
> =20
>  	struct airoha_npu_core {
>  		struct airoha_npu *npu;
> --=20
> 2.55.0
>=20

--S55NyY5MxZbeWTPW
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKO3wAKCRA6cBh0uS2t
rEJcAQDRjMu0hWlaqh6ZqyIXqGnGrSe4voaAAvQRCno0DMjFwwD+Ks522/F/Ixzb
Rs40SB3b8ZDGmxEBkhW6XPFsId7NWAc=
=29+K
-----END PGP SIGNATURE-----

--S55NyY5MxZbeWTPW--

