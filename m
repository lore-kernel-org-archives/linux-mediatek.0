Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C012E606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 10:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0zABt8EK;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Lb/6mYOJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lDSnSmGGKOPha8JtdQ3BX0QBFx4xzWPIc9E3+G1l1yI=; b=0zABt8EKXaAINj
	NTTIP+aEdGSyAhxfCHe8nLxPVa+Upv378s/eCFsehxmZ722UnFE+/J5AyUu/bdO1rYgTqKMNXI3Zn
	ESrtK8zvQq4RpjKOS8iPn7lWtnYtZZ9eIgtE6cYr5gMMjjfo8kUOjE1K18ltMtuvXnewGziXkYbky
	xSqugWe3ZtBcd84E2GmNp5hT4aMLJTgIxIT0vWWeLgMZ84TOGkS5G3mxknPU3fdIvUl7e36BljQHD
	Ltn+GxUnl2f1lQK/6G/i6BWZrZeuV+W0PEaoYYdDa5QM1AjbuHS0OM/+WSFgZVnNObZdIQLx56GaI
	cNOZgrS1IN6zwM79WWwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZi9-000000015GF-27rh;
	Fri, 01 Jan 2027 10:18:13 +0000
Received: from mail-244121.protonmail.ch ([109.224.244.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjZi7-000000015EX-2tfY
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 10:18:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798798680; x=1799057880;
	bh=lDSnSmGGKOPha8JtdQ3BX0QBFx4xzWPIc9E3+G1l1yI=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Lb/6mYOJ9nebvsHG2Jj23UtbtY5j1x1hVAZdlPdnfRhcYk+n2f5lJcZmiHgBuY6rD
	 HpXynFpGWnZEh/1xm39JIawwqzWVBNxiqyjBj8wgBZG1g4UAZKYigPwYvJ1PQld7yC
	 mAy4yT9+iOXBEVILJxNrAgZo157cG26+G/1GhH+r3xl9y2z1WDza7C1D08DRghGn6g
	 NKpIeK9/tb0yOYBHy+KtYkXz6oUnHTfQ1ZZaQXLXVE61M8KhyuABaRm9r3RO/TP31e
	 FPzARS2fZGAZNoaO1sd0Wd7CxbJIZ6/xPXSlWgm7SwV1XuDyOifM4JLWK42eZHcLNe
	 WcoM4vq2dpYbw==
Date: Fri, 01 Jan 2027 10:17:54 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 2/2] arm64: dts: mediatek: Add Volla Phone 22
Message-ID: <70v3F-BLpDWzhqkzbR4MsD_73M4t6tH15bQ0-3KNvZDOxR4Ea-07k8BAp8sWfnp1tHTyOvXYxVePNRAeCt-ho9nUWPQHhbbgJqtYndHhFTw=@protonmail.com>
In-Reply-To: <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
References: <20261231-mt6768-initial-v1-0-fa7d7b7e6a12@erikinkinen.fi> <20261231-mt6768-initial-v1-2-fa7d7b7e6a12@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 8ad94473f8fd462ea8699efb46f352e6481615e4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_021811_872270_2B200B09 
X-CRM114-Status: GOOD (  15.38  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Friday, January 1st, 2027 at 2:51 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Use the MT6768 description for the MT6769Z-based Volla Phone 22. Enable
> UART0 for the serial console.
>=20
> Reserve 384 KiB for Arm Trusted Firmware. The bootloader supplies
> the RAM banks and the remaining reservations, which depend on the
> firmware version.
>=20
> The stock firmware stalls when Linux enters the shared PSCI CPU sleep
> state. Disable that state on this board and retain architectural idle.
>=20
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  arch/arm64/boot/dts/mediatek/Makefile         |  1 +
>  .../dts/mediatek/mt6769-volla-mimameid.dts    | 43 +++++++++++++++++++
>  2 files changed, 44 insertions(+)
>  create mode 100644 arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dt=
s
>=20
> diff --git a/arch/arm64/boot/dts/mediatek/Makefile b/arch/arm64/boot/dts/=
mediatek/Makefile
> index 4fe50c95321f..713b403d55a4 100644
> --- a/arch/arm64/boot/dts/mediatek/Makefile
> +++ b/arch/arm64/boot/dts/mediatek/Makefile
> @@ -2,6 +2,7 @@
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt2712-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6755-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6768-xiaomi-merlin.dtb
> +dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6769-volla-mimameid.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6779-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6795-evb.dtb
>  dtb-$(CONFIG_ARCH_MEDIATEK) +=3D mt6795-sony-xperia-m5.dtb
> diff --git a/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts b/arc=
h/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
> new file mode 100644
> index 000000000000..a44f74752045
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6769-volla-mimameid.dts
> @@ -0,0 +1,43 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi> */
> +
> +/dts-v1/;
> +
> +#include "mt6768.dtsi"
> +
> +/ {
> +=09model =3D "Volla Phone 22";
> +=09compatible =3D "volla,mimameid", "gigaset,gs5",
> +=09=09     "mediatek,mt6769", "mediatek,mt6768";
> +=09chassis-type =3D "handset";
> +
> +=09aliases {
> +=09=09serial0 =3D &uart0;
> +=09};
> +
> +=09memory@40000000 {
> +=09=09device_type =3D "memory";
> +=09=09reg =3D <0 0x40000000 0 0>;
> +=09};
> +
> +=09reserved-memory {
> +=09=09ranges;
> +=09=09#address-cells =3D <2>;
> +=09=09#size-cells =3D <2>;
> +
> +=09=09/* 384 KiB for Arm Trusted Firmware. */
> +=09=09secmon@4ce00000 {
> +=09=09=09reg =3D <0 0x4ce00000 0 0x60000>;
> +=09=09=09no-map;
> +=09=09};
> +=09};
> +};
> +
> +&cpu_sleep {
> +=09/* The firmware stalls when entering this state through PSCI alone. *=
/

Why not use firmware from the mt6768 series cover letter? There's no
benefit keeping stock, since you can't even power down the device
without cooking it.

Best regards,
Roman

