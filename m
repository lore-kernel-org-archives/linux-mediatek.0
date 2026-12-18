Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1F8606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 09:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WsI9Z4f4;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=LzJd/Do7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=W1lXAZqzgtQ5zHrr2FDEMpH7U52Arygdi//0lfdcS9c=; b=WsI9Z4f4yJIYeP
	ckiZ4JDvjCGy0D++3c+3OV3stz3x1lqOQZwjgKCL9FSdjVgZg8StZsx6D9QCF38BeKAS4ZxRrv3fo
	FlK6qno4isajDg8vUx3DySEt12aHnnXzffkX3OU8+YYW0Mah8EO+YKp0RDefR4msQSONjcRGcT74Z
	pkYsSnvn90ipOJJqtF5OH0O9qhHsaObqTzWdKBcJzAzvfuxMSOUEWeNK+OTo7lK5hJ1zQapb89SXk
	FnBlHueNzKIbWtJXBo0BuE9k166ZzFAGQDtDhzm1waMwla5TH8aCq+g+MJhrkVpMRIHStMaC8gbJz
	8nFSK5EhY/cxowCsLTSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUgG-00000001u9o-2aS7;
	Fri, 18 Dec 2026 09:55:16 +0000
Received: from mail-43102.protonmail.ch ([185.70.43.102])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUgA-00000001u7G-0FPe
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 09:55:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797587704; x=1797846904;
	bh=W1lXAZqzgtQ5zHrr2FDEMpH7U52Arygdi//0lfdcS9c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LzJd/Do7wEjZqI8IYVL7YsUqzZFd+GXij3IXa2TCAN0qeAsTmG/2LLUkiTMeVPo5r
	 Mi/UYw5xA1vfvlrsMdeaJQ/83ItK5yMReL9xfbpdsR7sL/LCq8viqkjLPbhGYck4gq
	 Ot8P4JnoFdc/NBogC24fQMMYLYUUSXhChWrxVh0b+rQ2eqo+oYKcUVCuSMbkK8o6ud
	 V7EDiAnMN3rpM8h7dBS2KPfOWrxlDlxVbe9wkG//Nlnx51qmwp6YJ3D8dxDfwiv1me
	 GCXXY5cQDwKNZOoM0xr3UeRdYtVe06VUDNgT5wYn/ko1+qSQbrESQPafAhzyXF+xY5
	 5ZPCWsmSQuWow==
Date: Fri, 18 Dec 2026 09:54:59 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/3] pinctrl: mediatek: add MT6835 pinctrl driver
Message-ID: <-lpBAJCRI0_N6ClqJIl1uvgWQYsIas-dB4HAyVzIq5-Agaj5WI3KHGW7R2VP9DxCfTXzVueEFMnQNM2HgxuNc4QUfim98Up0R8JNCfUxaS8=@protonmail.com>
In-Reply-To: <20261217-mt6835-pinctrl-v1-2-d20dbbb65f03@gmail.com>
References: <20261217-mt6835-pinctrl-v1-0-d20dbbb65f03@gmail.com> <20261217-mt6835-pinctrl-v1-2-d20dbbb65f03@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 6a9dab163d6d02c0181e45aaec6d5bfaf3fe48a9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_015510_251638_0DAF9967 
X-CRM114-Status: GOOD (  25.96  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thursday, December 17th, 2026 at 7:23 AM, Haipeng Lin via B4 Relay <devn=
ull+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add a paris-based pin controller driver with EINT support for the
> MediaTek MT6835 SoC.
>=20
> A LLM-generated script was used to convert from MediaTek's downstream
> MT6835 driver and devicetree in Motorola's kernel-mtk tree [1]. The
> license and MediaTek attribution are retained from the source.
>
> These sources provided the register field tables, pin descriptors, and
> EINT mappings. Then the following changes were made for upstreaming:
> - Assign mainline drive groups from each pin's DRV field width:
>   3-bit fields use DRV_GRP4 (2-16 mA), 2-bit fields on GPIO79-84 use
>   DRV_GRP2 (2-8 mA), and GPIO159 (no DRV field) uses DRV_FIXED.
> - Omit PINCTRL_PIN_REG_SR. The vendor table aliases SR to the DIR
>   range, which would toggle pin direction on slew-rate requests, and
>   no dedicated slew-rate register table is present.
> - Omit the vendor-only enhanced-drive (EH) table.
> - Keep RSEL support on I2C pins GPIO127-146 using raw
>   MTK_PULL_SET_RSEL_* values (no SI-unit ohm mapping is published).

A large part of this should go under --- or to the cover letter. This is
not v2 over vendor driver. You can say something like:

'This driver is based on MediaTek's downstream [1], but uses proper
drive strength groups, removes broken SR table, *other things*'.

> EINTs 193-212 have no physical pins and carry internal block interrupts
> (such as EINT 209 for SPMI PMIC requests). Following MT6878, they are
> represented as pins with a single unnamed function so the common code
> treats them as virtual GPIOs and skips pin configuration.
>=20
> [1] https://github.com/MotorolaMobilityLLC/kernel-mtk/tree/MMI-W1WEOS36.4=
8-22-3-3-4-9/drivers/pinctrl/mediatek
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---
>  drivers/pinctrl/mediatek/Kconfig              |   12 +
>  drivers/pinctrl/mediatek/Makefile             |    1 +
>  drivers/pinctrl/mediatek/pinctrl-mt6835.c     |  943 +++++++++++
>  drivers/pinctrl/mediatek/pinctrl-mtk-mt6835.h | 2135 +++++++++++++++++++=
++++++
>  4 files changed, 3091 insertions(+)
>=20
> diff --git a/drivers/pinctrl/mediatek/Kconfig b/drivers/pinctrl/mediatek/=
Kconfig
> index 912d782fb6a5..71affa550c64 100644
> --- a/drivers/pinctrl/mediatek/Kconfig
> +++ b/drivers/pinctrl/mediatek/Kconfig
> @@ -173,6 +173,18 @@ config PINCTRL_MT6797
>  =09default ARM64 && ARCH_MEDIATEK
>  =09select PINCTRL_MTK_PARIS
>=20
> +config PINCTRL_MT6835
> +=09tristate "MediaTek MT6835 pin control"
> +=09depends on OF
> +=09depends on ARM64 || COMPILE_TEST
> +=09default ARM64 && ARCH_MEDIATEK
> +=09select PINCTRL_MTK_PARIS
> +=09help
> +=09  Say yes here to support the pin controller and GPIO driver on
> +=09  the MediaTek MT6835 SoC, including pin multiplexing, pin
> +=09  configuration, and EINT interrupt support. If built as a module,
> +=09  it will be called pinctrl-mt6835.
> +
>  config PINCTRL_MT6858
>  =09tristate "MediaTek MT6858 pin control"
>  =09depends on OF
> diff --git a/drivers/pinctrl/mediatek/Makefile b/drivers/pinctrl/mediatek=
/Makefile
> index 9982866359af..f25b27035ed3 100644
> --- a/drivers/pinctrl/mediatek/Makefile
> +++ b/drivers/pinctrl/mediatek/Makefile
> @@ -23,6 +23,7 @@ obj-$(CONFIG_PINCTRL_MT6765)=09=09+=3D pinctrl-mt6765.o
>  obj-$(CONFIG_PINCTRL_MT6779)=09=09+=3D pinctrl-mt6779.o
>  obj-$(CONFIG_PINCTRL_MT6795)=09=09+=3D pinctrl-mt6795.o
>  obj-$(CONFIG_PINCTRL_MT6797)=09=09+=3D pinctrl-mt6797.o
> +obj-$(CONFIG_PINCTRL_MT6835)=09=09+=3D pinctrl-mt6835.o
>  obj-$(CONFIG_PINCTRL_MT6858)=09=09+=3D pinctrl-mt6858.o
>  obj-$(CONFIG_PINCTRL_MT6878)=09=09+=3D pinctrl-mt6878.o
>  obj-$(CONFIG_PINCTRL_MT6893)=09=09+=3D pinctrl-mt6893.o
> diff --git a/drivers/pinctrl/mediatek/pinctrl-mt6835.c b/drivers/pinctrl/=
mediatek/pinctrl-mt6835.c
> new file mode 100644
> index 000000000000..c40c05abd928
> --- /dev/null
> +++ b/drivers/pinctrl/mediatek/pinctrl-mt6835.c
> @@ -0,0 +1,943 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (C) 2022 MediaTek Inc.
> + * Author: Will Shiu <Will.Shiu@mediatek.com>
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + *
> + * MediaTek MT6835 pin controller.
> + *
> + * Register layout from MediaTek's MT6835 vendor driver.

No need to reference downstream drivers.

> The pin
> + * configuration registers are spread over these bases (reg-names order)=
:
> + *   base      0x10005000
> + *   lm        0x11b10000
> + *   rb        0x11c40000
> + *   bl        0x11d10000
> + *   bm        0x11d30000
> + *   br        0x11d40000
> + *   lt        0x11e30000
> + *   rm        0x11eb0000
> + *   rt        0x11ec0000
> + * The i_base argument of PIN_FIELD_BASE() indexes this list.
> + */
> +

...

> +static struct platform_driver mt6835_pinctrl_driver =3D {
> +=09.driver =3D {
> +=09=09.name =3D "mt6835-pinctrl",
> +=09=09.of_match_table =3D mt6835_pinctrl_of_match,
> +=09=09.pm =3D pm_sleep_ptr(&mtk_paris_pinctrl_pm_ops),
> +=09},
> +=09.probe =3D mtk_paris_pinctrl_probe,
> +};
> +
> +static int __init mt6835_pinctrl_init(void)
> +{
> +=09return platform_driver_register(&mt6835_pinctrl_driver);
> +}
> +arch_initcall(mt6835_pinctrl_init);

Perhaps use module_platform_driver like mt8163?

I didn't check the pin or register tables since I can't verify them,
but from a quick look the rest seems fine.

Best regards,
Roman

