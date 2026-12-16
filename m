Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022F1606A329
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m174gfv6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Py+GI7UU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J+cDRFqxrbXk68TqaB6zCQmJDShBUhdMoJfHFg7FZ6M=; b=m174gfv6VmSyvnO+HqYlCxG4Ab
	uFW97N2ppsUdKKeLj2geC6g+P/hNETyXeKC3qORJqRSdDfbz6wVgN0zfkaeps7oa/PUJFq7NLwcTT
	G+q+PI5si/dhenutMfW9E1pMqDdyd+4K66cqaxxhM5PVAV3LOuLn5lW15hlqdoJ3TiyQr5BtJPBY5
	/39pUJ5WSxU13ouEzffXgrClymEAD5UOqHu3KEAuslKro6o/o5yDVZbx/BGLV5W3g5239tebmy/F8
	uja/EAZgDO48cECOPAwYGSIHyRRKz7Y2+s5gjt2mKC+ibmN+4PMoTciy+rRypYAmV8h/mKquZm5Rl
	f7GYDovw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp1y-0000000DrxA-34aA;
	Wed, 16 Dec 2026 13:26:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdp1w-0000000Drwo-3QVR;
	Wed, 16 Dec 2026 13:26:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 919DE41856;
	Wed, 16 Dec 2026 13:26:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8B571F01562;
	Wed, 16 Dec 2026 13:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427612;
	bh=J+cDRFqxrbXk68TqaB6zCQmJDShBUhdMoJfHFg7FZ6M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Py+GI7UUWBx9mb0aAp0VLx95mfQFSW+maj7E9x0oFIXy7gFxSiyxVaNAcnddwQQ5Q
	 /z2hoe/rQMOsF33oGecMPXmSlucYuYsnUFz1zoP9p/xnxAkU9WecFCerUFVSJnj/Lb
	 hryijkZm56XqGHmVEKRE2IDfxccE44hwT+FJ5/bakY+6I1BOEcn06tDngCFUqPrgWE
	 IDVUCYggWbQEBXsa/JoZLqERAtqHP0wudyG5PrBqqc0rNvHYSspM+9TBFQwQmVatkt
	 iYI3JU52OsqLjbcrhzw3QZoxWuGYoi3knm/BHuPF4bKG7bmzLWg2HpcGwsNR3zTEWj
	 vo0KcUWYQxM0A==
Date: Wed, 16 Dec 2026 14:26:50 +0100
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
Message-ID: <ayKRmrbGn4A7qKsu@lore-desk>
References: <20261216063717.1771359-1-ansuelsmth@gmail.com>
 <20261216063717.1771359-3-ansuelsmth@gmail.com>
 <ayKO32b5kfNxaWAM@lore-desk>
 <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3eJcIrdv9y0pJmWM"
Content-Disposition: inline
In-Reply-To: <6b228ffe.8311a98b.14f5e6.9dff@mx.google.com>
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

--3eJcIrdv9y0pJmWM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> On Wed, Dec 16, 2026 at 02:15:11PM +0100, Lorenzo Bianconi wrote:
> > > The NPU can scale to different operating state from idle to normal to
> > > turbo. Attach a passive devfreq that will scale the NPU frequency wit=
h the
> > > CPU with the use of OPP table and opp-required properties.
> > >=20
> > > Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> > > ---
> > >  drivers/net/ethernet/airoha/airoha_npu.c  | 60 +++++++++++++++++++++=
+-
> > >  include/linux/soc/airoha/airoha_offload.h |  3 ++
> > >  2 files changed, 62 insertions(+), 1 deletion(-)
> > >=20
> > > diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/e=
thernet/airoha/airoha_npu.c
> > > index 4d3195eb00f7..107b2ed61273 100644
> > > --- a/drivers/net/ethernet/airoha/airoha_npu.c
> > > +++ b/drivers/net/ethernet/airoha/airoha_npu.c
> > > @@ -12,6 +12,8 @@
> > >  #include <linux/of_platform.h>
> > >  #include <linux/of_reserved_mem.h>
> > >  #include <linux/regmap.h>
> > > +#include <linux/pm_opp.h>
> > > +#include <linux/clk.h>
> > > =20
> > >  #include "airoha_eth.h"
> > > =20
> > > @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)
> > >  }
> > >  EXPORT_SYMBOL_GPL(airoha_npu_put);
> > > =20
> > > +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsig=
ned long *freq)
> > > +{
> > > +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> > > +
> > > +	*freq =3D clk_get_rate(npu->clk);
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static int airoha_npu_devfreq_target(struct device *dev, unsigned lo=
ng *freq,
> > > +				     u32 flags)
> > > +{
> > > +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> > > +
> > > +	return clk_set_rate(npu->clk, *freq);
> > > +}
> > > +
> > > +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> > > +					     struct devfreq_dev_status *stat)
> > > +{
> > > +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> > > +
> > > +	stat->busy_time =3D 0;
> > > +	stat->total_time =3D 0;
> > > +	stat->current_frequency =3D clk_get_rate(npu->clk);
> > > +
> > > +	return 0;
> > > +}
> > > +
> > > +static struct devfreq_dev_profile airoha_npu_devfreq_profile =3D {
> > > +	.target =3D airoha_npu_devfreq_target,
> > > +	.get_dev_status =3D airoha_npu_devfreq_get_dev_status,
> > > +	.get_cur_freq =3D airoha_npu_devfreq_get_cur_freq
> > > +};
> > > +
> > > +static int airoha_npu_devfreq_probe(struct device *dev)
> > > +{
> > > +	struct airoha_npu *npu =3D dev_get_drvdata(dev);
> > > +	struct devfreq *devfreq;
> > > +	int ret;
> > > +
> > > +	npu->clk =3D devm_clk_get_optional_enabled(dev, NULL);
> > > +	if (IS_ERR(npu->clk))
> > > +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n"=
);
> > > +
> > > +	ret =3D devm_pm_opp_of_add_table(dev);
> >=20
> > I guess this change is not backward compatible since the device probe w=
ill fail
> > if the OPP table is not defined, right?
> >
>=20
> Yes you are right... The idea is that if clock is there then OPP should be
> also there. Maybe I can update the DT patch and make it a required
> property?

I do not think this is acceptable, you can't do any assumption about dts he=
re
:)

>=20
> But still I think code should account this right? So -ENODEV should be
> ignored and return early...=20

Yes, I guess that's fine

Regards,
Lorenzo

> =20
> >=20
> > > +	if (ret)
> > > +		return dev_err_probe(dev, ret, "failed to parse NPU freq threshold=
s\n");
> > > +
> > > +	npu->gov_data.parent_type =3D CPUFREQ_PARENT_DEV;
> > > +	devfreq =3D devm_devfreq_add_device(dev, &airoha_npu_devfreq_profil=
e,
> > > +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> > > +
> > > +	return PTR_ERR_OR_ZERO(devfreq);
> > > +}
> > > +
> > >  static const struct airoha_npu_soc_data en7581_npu_soc_data =3D {
> > >  	.fw_rv32 =3D {
> > >  		.name =3D NPU_EN7581_FIRMWARE_RV32,
> > > @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_devic=
e *pdev)
> > > =20
> > >  	platform_set_drvdata(pdev, npu);
> > > =20
> > > -	return 0;
> > > +	return airoha_npu_devfreq_probe(dev);
> > >  }
> > > =20
> > >  static struct platform_driver airoha_npu_driver =3D {
> > > diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linu=
x/soc/airoha/airoha_offload.h
> > > index 7589fccfeef6..ac776dc31487 100644
> > > --- a/include/linux/soc/airoha/airoha_offload.h
> > > +++ b/include/linux/soc/airoha/airoha_offload.h
> > > @@ -6,6 +6,7 @@
> > >  #ifndef AIROHA_OFFLOAD_H
> > >  #define AIROHA_OFFLOAD_H
> > > =20
> > > +#include <linux/devfreq.h>
> > >  #include <linux/skbuff.h>
> > >  #include <linux/spinlock.h>
> > >  #include <linux/workqueue.h>
> > > @@ -167,6 +168,8 @@ struct airoha_npu {
> > >  #if (IS_BUILTIN(CONFIG_NET_AIROHA_NPU) || IS_MODULE(CONFIG_NET_AIROH=
A_NPU))
> > >  	struct device *dev;
> > >  	struct regmap *regmap;
> > > +	struct clk *clk;
> > > +	struct devfreq_passive_data gov_data;
> > > =20
> > >  	struct airoha_npu_core {
> > >  		struct airoha_npu *npu;
> > > --=20
> > > 2.55.0
> > >=20
>=20
>=20
>=20
> --=20
> 	Ansuel

--3eJcIrdv9y0pJmWM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayKRmgAKCRA6cBh0uS2t
rAw1AQDpUYS61E2nK+eS/1H7VermRktTGEgaWyFsXmvgUCNqPAEAt/A/lJAFEHp5
3FHVuJXU1SkZmHXUwuD15Ngyt0X63A8=
=09Kr
-----END PGP SIGNATURE-----

--3eJcIrdv9y0pJmWM--

