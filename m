Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA52606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 10:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zRcQfQc8;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=cAc/Jjwc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pN3ZltXyabOfjA9lUCzDMQxEqHh9trhVTVBLci0Yam4=; b=zRcQfQc8Gzq8bN
	KUuRMvO7EOwG8xYZT1i9SHMcAF9omeuT7QuFdczbup6jrRalyzCapGe42fKVN9Tx8in5mZTgzDOWV
	DjWzVNDCOAa5CJv6JfWh2nRZ986XfzC1B13HNx7dIjk4EGCaJfkXm5FlKV44iVuNVj3UAJZUO+fql
	M/TzQiF8McY570D0KsIczWlFK0CWI14mIMQHus1gS13zbD9jLPCLIPnhDQ8G4Lk8bMdVo7sPp+QhK
	05OAQ35Uo3wZ87/XVsJin0qOviPFHj+gn6UNrf8hK8Yjymur3w5l9Ev2kubCfTD3Uj2Wh5tKAGzUo
	7XBYsOfznR2x2VtDk0kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja7n-000000016NL-3iWO;
	Fri, 01 Jan 2027 10:44:43 +0000
Received: from mail-106121.protonmail.ch ([79.135.106.121])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xja7l-000000016MX-1IWz
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 10:44:42 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800277; x=1799059477;
	bh=pN3ZltXyabOfjA9lUCzDMQxEqHh9trhVTVBLci0Yam4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=cAc/JjwcAa4iJsLw+jmmUvE3ox0C0DI5oVTjKF5BNn1qjrE2CfaGW4yt5wmLozZh/
	 4RHBNJo+ZTBhtQMLQuYmQuPzM4ePTfmZfhF8yalSjhJQcTtXT57tvcrlti5dWZvaC4
	 Y2jJ9uvoYu2j2RXg6KHzcXFoSBKHcHbVZICdZPvhqBQsuTiUf5cosGy0JSDihW5qHs
	 rN1fxnZ6CIC56JP6pGPY7o2ZL3UWTBufz+Hh3vOPivLTiQg3JbFNGk/os/DzXvIFfX
	 Hrs70EDIFCLhXz/6EPZU1jotOsvxG6Z9gj9NdOL2pB+K98SwBxlL4wv3U5ewvV6SXc
	 HX09h0D70o1Bg==
Date: Fri, 01 Jan 2027 10:44:28 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Guenter Roeck <linux@roeck-us.net>, Jiri Slaby <jirislaby@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, Sean Wang <sean.wang@mediatek.com>, Thomas Gleixner <tglx@kernel.org>, Wim Van Sebroeck <wim@linux-watchdog.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
Subject: Re: [PATCH 00/10] arm64: mediatek: Initial MT6763 and Volla Phone support
Message-ID: <6hP7cxdaGqn4ueQr8los38kypwxBIhDS77Mc9NCaHtRRIf45QUQM5ddq3EMe5IVWo9aYgmnNQlY1Mtjfa-GxAbjoTDArFDxT6yTV1doDwZo=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: ec6f3d1e585e1cc942fa494dd2c94bbd2707fe29
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_024441_500879_B16F44DB 
X-CRM114-Status: GOOD (  19.02  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Dear Maintainers,
>=20
> Please consider this series for initial support for the MediaTek MT6763,
> the Volla Phone (Yggdrasil) and the Volla Phone X (Yggdrasil X). The two
> phones use the MT6763V. Each board reserves 256 KiB for Arm Trusted
> Firmware.
>=20
> Both boards require a bootloader that passes the RAM size and fixed
> firmware reservations to Linux. The U-Boot revision in [1] imports
> these from the stock bootloader (LK) and preserves no-map. Older
> builds that supply only the RAM size can leave firmware memory
> available for allocation.

What kind of older builds?

> The SoC description includes both Cortex-A53 clusters. On the original
> Volla Phone, the first four CPUs came online with PSCI, but CPU_ON
> stalled when starting the second cluster. The stock firmware needs an
> additional cluster power-up operation. The Volla Phone X uses a different
> firmware call for this operation. Both board descriptions initially
> expose only the first cluster. Feedback on this restriction would be
> particularly welcome.

Consider using custom TF-A firmware to have proper PSCI.

> Roman Vivchar reported related PSCI limitations on MT6768 [2]. SMP
> startup worked there, but entering CPU idle caused RCU stalls and taking
> a CPU offline required an additional SiP call to power down the core.
>=20
> The first two patches register the Volla and Gigaset vendor prefixes
> used by several boards. The watchdog binding can go through the
> watchdog tree. The MT6768 fallback lets the existing driver handle
> all twelve subsystem resets on MT6763.
>=20
> I tested both device trees on hardware using an earlier build of my
> staging tree [3]. Both phones boot from eMMC with working displays,
> touchscreens and USB networking. The staging kernel uses additional
> firmware calls to bring all eight CPUs online. With the new CPU
> description on the original phone, Linux reported a separate 512 KiB
> L2 cache for each cluster. I also verified PMU overflow interrupts on
> all eight CPUs.
>=20
> On the original Volla Phone, I also tested dual-SIM operation, LTE data,
> Wi-Fi, Bluetooth audio and both front and rear cameras. Incoming GSM
> and VoLTE calls woke the phone from deep suspend, with two-way audio
> after resume. The additional firmware calls and peripheral drivers are
> outside the scope of this initial series.

It would be great if you could mention the difference between Volla
Phone and Volla Phone X. As far as I understand, the only difference
is memory type?

Best regards,
Roman

