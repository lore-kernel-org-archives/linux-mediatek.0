Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAAB606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 20:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4qunx/H7;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OSAbQFzx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=; b=4qunx/H7ABMXqJPnnbthGTcFHj
	vURZUYy4I9SpoSMGukqNtBbFJc45mSjOG2sEYAYVE3pMd+Xrl3IqMCi/8NT9W9g1M5v2VSp9UV92+
	J6V9oDe3PE/1rPCpDC1zzQOyAAtYnmhubEkxT35o0T1hJrj+HCQM8ws8Oeky2FwRLUHlvruYY8l7N
	AIIYVNB4XlcR0c/UXAhUlu6nHujW3TG59Q/mynQdNz4QVnNayP1l8p22Gu4RlDaApz5Clskj/+H4X
	sDd+4+dhkVvEEXaPseAQVsmGZGzKSvFEXpKrP9kY8s2F9VxIBwmv6xpjvIs5OEorzjoze+yimb9lv
	qM8okwTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6oj-0000000BXhh-21Kj;
	Tue, 22 Dec 2026 20:50:41 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6og-0000000BXev-1xV1
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 20:50:40 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8863215e9.3
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=OSAbQFzxX9HGIXpiCg4vA40ke0B6TZNYUCrNzmAozi54N3LNndenFdv8EDIrNl3FGq
         f9XjWbjPKalAcKSnwbVuLph0NuaVx80flx3L1TBJY6mSHENOheayaJn0h/XGyOEcpD4/
         7NXpQ02I9NP/HaoA9xeeW+ul/LJUL07lGvS+xUDBt8HPrsFTiXQSBnrG7cE8daZ/RO2h
         ePimf2tRbkpptg9AMUe0MUhEAwZP0urqpymT99hT78fcEyUcC+a2sCgZSr0XJvYN09+C
         KsryR39H4ue+xtS8pGGlKqczY2oSR0rb7HV6KRVWR9jkORjV0MQk0tvOey27WlPzBRgh
         owfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=vbbcoKuji1amaPhL8xId/ZuR3eW0pEAI/uzV2lMIhFBMrRfviUlF2MiRSgxOG/9koT
         a3Vp6w30xjN0/S/8voOfiznZZJJ7G4xXwWHmi1BBfdRBbap9A4juQ4jR8+UAcb+llzax
         EJMy3XtXL1SxJSQAiu6mxS468Wy3FUCCdXw0xK5JdyzDNiVC89cI3UZHoHc8j2n7YtmC
         hKdpKfzy0OYXnXCwV/RRJI5WXdPOJM6RYOg2vJ2RrB2V0sHNXa3Cilk+j6pBVoDPyTxs
         bFu0QhZRjUW8xax2rFNchSGyt8nqgalwzYUDD58/QTruN/ddAJ1y2tw/cbiI/O/Z+rLT
         CZ8g==
X-Forwarded-Encrypted: i=1; AL+hErGANhCobX5qdIsuNcBPQu/J+4ebgX/2/8Dp2lFSYiqXCOWQB/+cjitfFeVPL7l6yk0Xi2VKXdKHAmLfQzQUwA==@lists.infradead.org
X-Gm-Message-State: AB4q+uH4CILuPgJ52o0A7+yKltLYodcldjpGK8mqAFUitoaonBwhZ+jH
	szUcMb98njqzeeq879DbveGaH+SlusBM7LqSGdel1g3QGtLsBlaWR9VJ9XcI3lWWTVQ=
X-Gm-Gg: AZFdTZeEsq9fkT4dffEyJLFFSF7gh4R0J0bRG/P4csOvfHuaTS1+CPBYgHL1IxbgzMJ
	UNA/KJanW6APN/cCvI+WxnLq8KhoreQgoKUwr0Aoa9L0SnYIUmnLZMaSheTX8SEtFK3WC9/mhI6
	akXgSNx9x98Z+c6sNwlLFp0LeSbXgQQ4I7SgHn5Qea4g1lIAFDH7qeDhEKn78ntrTunEb+/66ie
	BWWAaH5AxazVXJy3ODujIbsmVZPG/tCdxikxDshKGFXjZa6iRnrHkB2Q/R8EoRKBK5vZV70GkFt
	fyoNwlD2SmYqmV8OwZ/Tno/pS2p8iEaIfK7TOEb5KHguuEtX9W9X0RI5CGKwoPN4s68msJMo5jq
	LJOQtQQRsbRCT9DV68EFf75NawkRAUDT14iYknHwQ0Tt4X4j3AfXmYIyjnl8ExLjAPHssAtYeR9
	qbf/aCHAKySoKma2VVBxa8nQiicGIKtRu2MHbbMQgehBh2J2sVQhmEE44qPoS+YUbIXnFQ57xrR
	auLsKTnNU058RrQaBFFYkxPkoUxXn/1zmzUAoUr8g+il5bltaXc+lMmyuvtKdLpGhp0wbOHUA+0
	Rto1hdQ8sx/jKmZrLR8jC4SfydOBKqcIA6/Or3vPa7Q3e5VrG+/1J9A=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_125038_518521_7A83DAA4 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--

