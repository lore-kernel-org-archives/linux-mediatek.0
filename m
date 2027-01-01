Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6DD606A687
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 10:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fp8G5RSu;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=RH/sIZ14
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:From:
	To:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=h68Q3T0Zco2F02s8yD0yCQUK+8OLoGnp5oIqobtVACg=; b=fp8G5RSu6FoKuD
	cElcE4emDjDAd4o+aI4NhEktuD5yEIJrFkmVqVooJ/pYrMxoNTg6zP0N75IHkXGP8I2gRHFCNL/4M
	gVt4uZijSP/d0/YojcxXne7oUG7VcuPnFUxu7u7juuahD+FsjY/TBZ/rhpFd3WL+KU+7Pdw+MN/oW
	V2CrzzuwMJmLqLPmzh+m/kVdkbzdTX9Xb0pE5FrIUeufPa4PFR9PGk3vsz1eUDuw3l/AWyvugcezA
	HPRDXqk2zwHWRuykDy176aBwhcD2OIW0VtE/AfBPZKohrCBcRwVogt7OLnjUQrwuXvtARD2JrGR40
	Y7zwvd009nojk5Uj2ejg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaFX-000000016qi-3x9N;
	Fri, 01 Jan 2027 10:52:43 +0000
Received: from mail-106118.protonmail.ch ([79.135.106.118])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjaFV-000000016pQ-42zD
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 10:52:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798800759; x=1799059959;
	bh=h68Q3T0Zco2F02s8yD0yCQUK+8OLoGnp5oIqobtVACg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=RH/sIZ14TZA+7umt95Qfot53xBcOLGval+XxPgCVvhk1TlwHMPC6h5VuKYB0ofYA8
	 RVMvj0yMReE7VIb0T8F+1QMhcDb4FJZKXw2gLxE9376xnM5cl2W5vfAXcb8NQutkaz
	 vEtD1HuyLNAsytZMZudIaEV78z8y1g5BLHuuXQcIxEVnK1jpRSvzdD4DPqmlbLMPGU
	 vVzmkRKcvdpFe+UylHidqXgYscFXeqw7i29UQSc+2+7L+Yp9x8P7Q/qqJ6xugCCe/L
	 kDj+yovli+1HFKgAqkqVeSWmKcyMgNPlG8U8PaXhyOzJ51T05pn2Aw03c11l0uzDM5
	 s/3wReP3JQMIw==
Date: Fri, 01 Jan 2027 10:52:34 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner <tglx@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 06/10] dt-bindings: timer: mediatek: Add MT6763 system timer
Message-ID: <IcWoDwlSK0cxkJtRpCLX7xAy9s7yOY3gGoEbPbNs-NnfrRpx94oGjUUMAVyZbB4i-lCGV2v-VCCjQR9MDUYiR9VgdsQb5XGq_wbEEMeK0d8=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-6-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: badf2d3ad72eb31b57d9dd4d9a94ecb5e6dcd701
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_025242_149883_C49636EE 
X-CRM114-Status: UNSURE (   8.23  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> The 13 MHz system timer on MT6763 uses the same register layout as
> MT6765. Document the SoC-specific compatible with the MT6765 fallback.
>=20
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>=20
> The MediaTek timer binding uses both -timer (MT8183) and -systimer
> (MT8365) for system timers. I used the more common -timer suffix for
> the MT6763 system timer at 0x10017000.
>=20
> MT6763 also has a general-purpose timer at 0x10008000. On MT6795,
> -timer identifies the general-purpose timer and -systimer identifies
> the system timer. Would you prefer that convention here?

There are 3 types of timers:
APXGPT (the oldest one with 6 timers inside)
SYST (since mt676x)
CPUXGPT (also named XGPT or CPUX, since mt6595)

The -systimer on mt6795 is CPUXGPT timer. mt6763 (and almost every 67xx)
has all 3 timer blocks, but in reality you need only SYST for cpuidle
wakeups. APXGPT can't raise per-CPU interrupts and CPUXGPT is managed
by secure firmware.

-timer suffix is fine here.
Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman

