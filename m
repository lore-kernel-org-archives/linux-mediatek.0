Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE38606A680
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:17:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OEZlLx5v;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=h3S+yka/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=83AgSglSTeSyOXgXY2Zl06jA78smQtYoP2w0R9cGhq8=; b=OEZlLx5veg7pJ3
	iDgsiZQJOztr2twRnmx1+QBSwZu464/bdjSKT04xWS8K40ZZPFOqqeSaXUZLnu7VQoRiUD3c/zoHA
	e7QCt9ZiZMSNudmbnNNtmokTAJkzKsiWuWPIRop9YuhKaEG/L4UOj+5QfJxCir79POxPQ9RYaKPmw
	gjlvHVouf/7JVEKeo19slx3yF6lK/DN2XfIyUFSLPwog6tI4CogNUcSRsZv0ZKS1wl10DsfYzgjp5
	rXUHtvprjsXjUPsRkJNT4XcpzbQ6S858Awtrufa/6U8tajLwfi3iDztdojG8AwMgiNJv0+CiHrGt5
	RW2gj/CPsFkW9AcmUebg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdGQ-000000084aR-0KbU;
	Mon, 21 Dec 2026 13:17:18 +0000
Received: from mail-4316.protonmail.ch ([185.70.43.16])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdGN-000000084Z9-2ifP;
	Mon, 21 Dec 2026 13:17:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797859030; x=1798118230;
	bh=83AgSglSTeSyOXgXY2Zl06jA78smQtYoP2w0R9cGhq8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=h3S+yka/hdEYIWybUYvEguSMmwvTOW+RMCzhT9X+Cg6RjyYljhFoHQZG1PTBPZgEo
	 pqJbi3pEtca3VnfmFq42gxmiDLQHWFlDlc9qe8PEW7FsamOY2p77ZQrCyXw8g6qTpR
	 q1wkt2+PoAXVIyD9XSLkzZv7aErZBhv0oIs+IwMrU+Dex6ja1Ci6+WQtyUxGApFpoZ
	 qEhwqeAJCU9QighyYPvfCmqtfFLmOjSkUHCFyoBy2KYGEcE/Xc8uTIC05I7OR2x4OH
	 G60UtV6JVQmjHZmUpl1h7c9XGapiR+HWKkM8j9klrYbv6byg6ljfmY/g+hqj/HPMmb
	 70qGHvLoogU9Q==
Date: Mon, 21 Dec 2026 13:17:05 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
Message-ID: <tbRJWr9dvh9tW1p-Xw8yQrt6cvASGsmaTcC8OBuG0DsoiEMz9O0kend8jIYGRVE6EjymOHVk0brX0OthjXoIAOSQHxDziBh52eiPiDMwoYE=@protonmail.com>
In-Reply-To: <fa71e674-ba3b-439e-999c-87681b830968@collabora.com>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com> <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com> <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com> <fa71e674-ba3b-439e-999c-87681b830968@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 10a73e70bd2630cd604ac83acfc5fc6026ac2245
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_051715_873796_90324830 
X-CRM114-Status: GOOD (  21.41  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Monday, December 21st, 2026 at 3:07 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 12/21/26 13:24, Roman Vivchar wrote:
> > On Monday, December 21st, 2026 at 2:12 PM, AngeloGioacchino Del Regno <=
angelogioacchino.delregno@collabora.com> wrote:
> >
> >> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> >>> This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
> >>> Redmi Note 9 smartphone (codenamed "merlin").
> >>>
> >>> The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A7=
5
> >>> cores, typically paired with LPDDR4X memory and found in low to mid r=
ange
> >>> phones.
> >>>
> >>> This series requires custom TF-A and U-Boot forks, because the device
> >>> shipped with broken PSCI implementation and bootloader that pollutes =
dtb.
> >>> TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
> >>> U-Boot: https://github.com/mt6768-mainline/u-boot
> >>
> >> Define broken?
> >>
> >> Is it as broken as literally all MediaTek SoCs from that era?
> >
> > No, mt6768 is a bit better, because we have SMP working. However,
> > even on 6.6 vendor TF-A cpuidle would cause RCU stalls, and hotplug
> > requires invoking SiP to properly power down the core. DVFSRC init SiP
> > call doesn't exist on 4.14 TF-A.
> >
> > This said, I would prefer to not rely on stock bootloader. The older
> > SoC (and device) the worse firmware it has.
> >
> >> There must be a way to get this booted with the stock bootloader... pe=
rhaps
> >> remove the PSCI support from the DT for now, so that you can upstream =
it at
> >> least with basic serial?
> >
> > I really don't want to go with stock bootloader because
> > 1. it's not possible to boot without having SCP and chosen nodes
> > 2. it needs device-specific dtbo with nonsense which shouldn't exist in
> > upstream
> > 3. it injects root=3D/dev/ram after boot image cmdline, so booting from
> > eMMC without initramfs is not possible.
> > 4. device name gets replaced with generic mediatek,MT6768
> >
> I see. That's really the usual brokenness.
>=20
> I guess that you're *also* upstreaming the TF-A and U-Boot support then t=
o the
> respective projects?

Not at the moment. On most retail devices Preloader can't be replaced,
so TF-A needs some hacks and workarounds.

As for U-Boot, it makes more sense to get the Linux upstream support
first so it can eventually use OF_UPSTREAM instead of maintaining 2
separate devicetrees.

Best regards,
Roman

