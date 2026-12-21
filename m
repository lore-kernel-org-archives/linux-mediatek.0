Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8979C606A335
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DkhotCUo;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=HsxPj8II
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1qIuITo0b/4OiUMG92pMlwbPonAewymwr4O1LdJCTjw=; b=DkhotCUo6qISLz
	kA9zwAFfhEHt4SWmuipNRhewo2CNKozuLzohgllqxHAP73p5Qnabp4vcyk/nwcVfRNQNPM1o6Y3W2
	BCotPdJRuAqqarNc5/yaw0Me2ySDPVDjbvovznOHegAjvYzmsa82lskfxioiomkdu+ZUj5VPyEl9x
	+ABdiXScXA47tpxSadn8hMEMnclnAQubVYjkoDq2ehdluaQqtrt24cJj7H9GMG93kxZ2LrT3S9VBd
	h/zTF2zBj3ql956Cg88ZRd/bYe7QZOPXOlfvS5YRJiEmrxgveG1bz37DDLgYV/ouFWeqYuPPvxZHn
	FziaHomeWKYaNpuYqkqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcRE-00000007zUI-0Pdw;
	Mon, 21 Dec 2026 12:24:24 +0000
Received: from mail-244121.protonmail.ch ([109.224.244.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcR8-00000007zSe-2LPN;
	Mon, 21 Dec 2026 12:24:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797855855; x=1798115055;
	bh=1qIuITo0b/4OiUMG92pMlwbPonAewymwr4O1LdJCTjw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=HsxPj8IIh38DSHvoj9A5jsX9HqDmb3WJdjTk0EQbQY46Ycf8pXMZ5JSbP2oGpekXo
	 OL/uKdWdniA2Exy2a/IdPpz6q0wv4HQjwtOzn7H70VI8SuRw/rFVdtHhE22C/vnTlJ
	 Glq9fbGcdIzjuF/sLCCR4AK+qYaooyFIwe5MH2JaZDy4rZ35EUuR+7Skc5FXVaatb5
	 Rw6aTKGdz0wMLq3TrwFtrSpO57ASG4SRsqZNI4HSzQKboXWyIFQe78RVS25l0dD61I
	 ldyAQqDaofwXlqSzMUfHCqGb1oEcuf3mhPxlnRZsFA7pjbRRdPdP8JHX7jWqFQuEDV
	 LuT0rXGqUA+oA==
Date: Mon, 21 Dec 2026 12:24:06 +0000
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, Philipp Zabel <p.zabel@pengutronix.de>, Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
Message-ID: <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
In-Reply-To: <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com> <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: c1da40478fb86feacd7655d1b2e1d001a35b35ce
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_042418_762878_9D156CD0 
X-CRM114-Status: GOOD (  13.22  )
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

On Monday, December 21st, 2026 at 2:12 PM, AngeloGioacchino Del Regno <ange=
logioacchino.delregno@collabora.com> wrote:

> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
> > This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
> > Redmi Note 9 smartphone (codenamed "merlin").
> >
> > The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
> > cores, typically paired with LPDDR4X memory and found in low to mid ran=
ge
> > phones.
> >
> > This series requires custom TF-A and U-Boot forks, because the device
> > shipped with broken PSCI implementation and bootloader that pollutes dt=
b.
> > TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
> > U-Boot: https://github.com/mt6768-mainline/u-boot
>=20
> Define broken?
>=20
> Is it as broken as literally all MediaTek SoCs from that era?

No, mt6768 is a bit better, because we have SMP working. However,
even on 6.6 vendor TF-A cpuidle would cause RCU stalls, and hotplug
requires invoking SiP to properly power down the core. DVFSRC init SiP
call doesn't exist on 4.14 TF-A.

This said, I would prefer to not rely on stock bootloader. The older
SoC (and device) the worse firmware it has.

> There must be a way to get this booted with the stock bootloader... perha=
ps
> remove the PSCI support from the DT for now, so that you can upstream it =
at
> least with basic serial?

I really don't want to go with stock bootloader because
1. it's not possible to boot without having SCP and chosen nodes
2. it needs device-specific dtbo with nonsense which shouldn't exist in
upstream
3. it injects root=3D/dev/ram after boot image cmdline, so booting from
eMMC without initramfs is not possible.
4. device name gets replaced with generic mediatek,MT6768

Best regards,
Roman

