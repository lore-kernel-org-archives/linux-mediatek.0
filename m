Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC1E606A32E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qoWNSeDG;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=Eszca1cr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=; b=qoWNSeDGRM3vRY
	1SI7VTmyllddSUOIdp99smgWIOafFVKMW1Z9vfY/M1LecnvMMeJtWK7HyEYwBDE7SdXwf8vofM2wA
	zUc25dXnsdnqJA1TOT/BG6kOq6Qsl0NCbOD2jscCLdVoqmDuptY9EedwIQc3s+NosN7rRYVNDHpkG
	0Vw3VZi166Y/QlYQZmp7ZI4x7v9rRGi25Pl9sHhzTnESNdJK+j0nOB3v2eMAQa7DkcvjOySyhE6xT
	Vq+UADVTX5P7b0AD8dngPt/543O7EMfo53yitScQ2rKifTyxKKgcvEiOjv4cOl0PVF4WoQFAs9ucT
	rKOUebv4PBpP7X+bvprA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTEC-00000001a5L-06By;
	Fri, 18 Dec 2026 08:22:12 +0000
Received: from mail-24416.protonmail.ch ([109.224.244.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTE7-00000001a25-1XSG
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 08:22:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797582124; x=1797841324;
	bh=CqTdETu9YaCElDLmXgHvXEtP1h0cGg+4GcNUkqhlPuE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Eszca1cr4tbKh6X+7w5cAaZizVVoUhYh0chCMj8vCX7r2gO9VVJjkdJ8t6S5+56J0
	 lA8YHx8jQdc70JuqQMmRGHiym0daF8dX3YUzltYnlYqcc9dKE0R8DEnbl9CbCwv4xZ
	 jFUFdqDollJvAX6h3JPVlB+dCaEjA9plyfoQllTiSUZowF3SEapr7ZdEw/+0Bqw3dV
	 c36CEgtYIxyHX3TynpIAQxKkVJRdN2ohCP1R98FQ0ti8Zv+96IMSpylHY3wfAjcu1m
	 Y7T4X97sMPkaYrRz+omEyFrPqjG0gzTsX2D+tr7vFdre9bW/QNWPrsUUf3ISs6xd7v
	 Do/VN+f9vYhUw==
Date: Fri, 18 Dec 2026 08:21:57 +0000
To: jimmie.lin@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@mediatek.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 6/6] arm64: dts: mediatek: add Motorola Moto Pad 2026 (sycamore)
Message-ID: <CejFbWhpjH3QKWnF2a8xYnxwopFXoE77HV2Re8RigZxpfTd4CRxaNmNrHuZEJwwpmMjZyj6YxkI4t8wTrQBBgDRnKB13ng1kQ9477ICICj0=@protonmail.com>
In-Reply-To: <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
References: <20261218-b4-mt6835-minimal-v1-0-3020a777e8e6@gmail.com> <20261218-b4-mt6835-minimal-v1-6-3020a777e8e6@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: f885858750fe89dd3b2c869690c3c402b1790dc9
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_002210_422597_7AD09273 
X-CRM114-Status: GOOD (  11.59  )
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

On Friday, December 18th, 2026 at 7:02 AM, Haipeng Lin via B4 Relay <devnul=
l+jimmie.lin.gmail.com@kernel.org> wrote:

> From: Haipeng Lin <jimmie.lin@gmail.com>
>=20
> Add the initial board devicetree for the Motorola Moto Pad 2026
> (XT2575), an MT6835 tablet with 8 GiB of RAM manufactured by Lenovo
> under the codename "sycamore".
>=20
> Describes the board and its memory node. The bootloader updates the
> memory node at boot with the detected DRAM layout.
>=20
> Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
> ---

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts b/ar=
ch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> new file mode 100644
> index 000000000000..1856789602ef
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6835-lenovo-sycamore.dts
> @@ -0,0 +1,22 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +/*
> + * Motorola Moto Pad (2026) (XT2575, Lenovo codename "sycamore").

codename is already included in the filename.

> + *
> + * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "mt6835.dtsi"
> +
> +/ {
> +=09model =3D "Motorola Moto Pad (2026) (XT2575)";
> +=09compatible =3D "lenovo,sycamore", "mediatek,mt6835";
> +=09chassis-type =3D "tablet";
> +
> +=09/* 8 GiB. This node is updated by the bootloader at boot. */

Does this device have only one variant with 8 GiB?

> +=09memory@40000000 {
> +=09=09device_type =3D "memory";
> +=09=09reg =3D <0 0x40000000 2 0>;
> +=09};
> +};

Best regards,
Roman

