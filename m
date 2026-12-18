Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A8F606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 10:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hf79wUru;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=qYEgNSQ/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=AlB5aIzh9Doxfscei+q+OImG1ElmP86SUXolwUVFuBU=; b=hf79wUruCEoUzM
	9MCzVGK8ezrbs5RDUZ1hZGbE12u/xH+BqhSPINKFyErfa/krSWqQQ2BxIv5bCO8GH79BLTXQV/Lbr
	RQSlfJb8i7aSTDU8n5ScztttcMlU/JfwAPeUXzfe9i/uTrPmLtkUErrheqFyJRJyqSZvzjDyh0ffL
	LIwYAH8YMrAJ1XQ+Xb6sYJN7qwK9GAy2F/m45ToNUrYW8cgMemVS6JOUOGPlRpRWoahJHHV+zFhYD
	cs6BBPUqZOvBzOcQrsmtNMS+VVY+rRGf6Z9NRuyTrqEb2Ma7bM/O/PO2HTviMZLCzZfTyrmN10KXx
	HfTmvnPh+EdtuS93e0eQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUmf-00000001wSi-2cHr;
	Fri, 18 Dec 2026 10:01:53 +0000
Received: from mail-24417.protonmail.ch ([109.224.244.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUmY-00000001wO1-2pMe;
	Fri, 18 Dec 2026 10:01:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797588102; x=1797847302;
	bh=AlB5aIzh9Doxfscei+q+OImG1ElmP86SUXolwUVFuBU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=qYEgNSQ/Jjz7Jd1G/5e9PGrzx7TfPIl8bilDGNk3SdYI4HMHdDGC4wvt2LNm5nTpm
	 pC2CVkatWsjv2DcXl4UyvKMfTttgM68lC7hj4vHC5HcOKMg5IVVJGozcXhuqw/UN9G
	 nqIEG/Y6ncPop8JyS1Ixk7xS6EoYuOzab4EGx6cmxL8Rcio+vq3Qp95kodILzBJCO+
	 Vc6i41Fu+Hdm5Orh0cAPYJOxnHAzZRp0x4py7Rc9Ms8CQoL3N8wTZMOIBZSdbsB+22
	 gHNciOF76d3Z4CCoitcGb6bIaounZHg5bxIakrdxdzKo4M2790b7k+adzFdPy8TvTS
	 XDjXd6eUAVAKg==
Date: Fri, 18 Dec 2026 10:01:39 +0000
To: venkat.yadlapati@yahoo.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Alexander Letuchiy <asalde.le1@gmail.com>, Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 3/3] pinctrl: mediatek: Add MT6983 pin controller driver
Message-ID: <eW9bTjNiEGpn7ZOa0rVBfGUX5iS6jIlbFSBHKP5N4RFmW7l5og39QARRxYPqdY-N5LI5BaVb-mIlvdLly9HEoBuPot0jXod63XA8SmXqyGY=@protonmail.com>
In-Reply-To: <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com>
References: <20261213-aries-pinctrl-v2-0-73445c27e3f6@yahoo.com> <20261213-aries-pinctrl-v2-3-73445c27e3f6@yahoo.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 74d1eb9f3c3a6c159f6d054748bb646226d68443
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_020146_881684_7441BD8B 
X-CRM114-Status: GOOD (  16.85  )
X-Spam-Score: -2.5 (--)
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sunday, December 13th, 2026 at 6:51 PM, Venkat Yadlapati via B4 Relay <d=
evnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> Add the pin controller driver for the MediaTek MT6983 (Dimensity 9000):
> 234 pins configured through thirteen IO configuration groups, with
> PU/PD and PUPD/R1/R0 bias, RSEL pull resistance selection and advanced
> drive strength, and 245 external interrupts in five EINT blocks.
>=20
> The pin, function and EINT tables are based on the MediaTek downstream
> driver, with the register tables merged into ranges.

If you're referring to vendor downstream driver, please use a Link tag.

> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Few comments below, I didn't check the pin or register tables since
I can't verify them, but from a quick look the rest seems fine.

...

> +static struct platform_driver mt6983_pinctrl_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "mt6983-pinctrl",
> +=09=09.of_match_table =3D mt6983_pinctrl_of_match,
> +=09=09.pm =3D pm_sleep_ptr(&mtk_paris_pinctrl_pm_ops),
> +=09},
> +=09.probe =3D mtk_paris_pinctrl_probe,
> +};
> +
> +static int __init mt6983_pinctrl_init(void)
> +{
> +=09return platform_driver_register(&mt6983_pinctrl_driver);
> +}
> +arch_initcall(mt6983_pinctrl_init);

Perhaps use module_platform_driver like mt8163?

> +MODULE_DESCRIPTION("MediaTek MT6983 Pinctrl Driver");
> +MODULE_LICENSE("GPL");
> diff --git a/drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h b/drivers/pinc=
trl/mediatek/pinctrl-mtk-mt6983.h
> new file mode 100644
> index 000000000000..9eb625f08976
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mtk-mt6983.h
> @@ -0,0 +1,2921 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright (C) 2021 MediaTek Inc.
> + * Copyright (C) 2026 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> + *
> + * Author: Light Hsieh <light.hsieh@mediatek.com>
> + */
> +
> +#ifndef __PINCTRL_MTK_MT6983_H
> +#define __PINCTRL_MTK_MT6983_H
> +
> +#include "pinctrl-paris.h"
> +
> +#define EINT_INVALID_BASE 0xff
> +
> +#define MTK_PIN_VEINT(_number)=09=09=09\
> +=09MTK_PIN(=09=09=09=09\
> +=09=09_number, "veint" #_number,=09\
> +=09=09MTK_EINT_FUNCTION(0, _number),=09\
> +=09=09DRV_GRP4,=09=09=09\

DRV_FIXED, it's not a real GPIO.

> +=09=09MTK_FUNCTION(0, NULL)=09=09\
> +=09)

Best regards,
Roman

