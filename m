Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D51606A31F
	for <linux-mediatek@archiver.kernel.org>; Sun,  6 Dec 2026 16:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t8c205NV;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=fXT3EU2O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=; b=t8c205NVzRGR5r6HzbLLBfw3rP
	w2EYorkF9lkZotCiFYl7oRGCfX7lvfvKD2gU8j3R4IIVyhLV7CF2SzOaDeWDoZ/OIHvbervMLdHau
	4c6vTiwWvyINOXr/dadnW6EQhBX86JSfkNF2RJgvK67TONJ6nu2+Gq47vlDZIwmZtntoEL584FtoQ
	eLkDr7cAsrLZo8J7PSZWG/vMMoWm9xRGHYjFh6I+X6Z/fPtRR3jM4wemxyxkOaZeZuxG0PCANPLnp
	tZcAoDZjKgJcocasJ/a4MVJ9yERA76tY+YXTHt2Wil0YO+BoaUQIp4j0eKRtggdOz86DTvY0ud7Sd
	TI0N/pRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaF8d-00000003kOH-3OrZ;
	Sun, 06 Dec 2026 16:30:59 +0000
Received: from sender6-pp-f112.zoho.com ([165.173.180.112])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaF8a-00000003kNd-3dyK;
	Sun, 06 Dec 2026 16:30:58 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796574648; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Bs5lmuuOdo1Udox2zh2zKOmhhb82NJ7+bzyGCTmpFAXV8d80pZhkKRUBrRY7vfPaPU0Bk4ANq4kA5fq+IzG0adBlDNIcBSRcL4HdsSHuWtF4G0JuOfZ8gVCfrKgovVKHds7X5U3tuABBuR3uzDTyKGGG8RCI/4VTbIveCDkOqT8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796574648; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=; 
	b=ZedSKKGUxQc+sWWFMT7n1tdy/s+x7e+pNYuZ1QsT3mPfLJAGyP6PsjLUgPjI7GJfcNF/SHV7reRc0500Y8nX6nyR7g1XlbXDRC6HLyqtBzpTUq6O6kL7z9zbb88nMLlvnERFDqZUu+iZ0VEwipzl8whAawgE8WMAnZqurbb82Ow=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=fXT3EU2OWyGKmCOJJYPl6x/4md877tBdsealheqNMkG9d2cR0Fph0rSsNQAP6cKM/V1WeB/u68xDUOrxKai3EihWhsL5ZOYAcnb70tyc4+786D0We02USq+LZkhbcRXf6/PyBAlEYCsyJWebnthSXaQJHf2Fpxe22+g28k/cNr0=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=1EBXhdUwiFwf1vM7F7WAstTGZMl9AGitu3n2UwPhJdA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796574645718774.1588933445939;
	Sun, 6 Dec 2026 08:30:45 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Moudy Ho <moudy.ho@mediatek.com>,
 Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH 0/3] Add the MT8196 GPU temperature sensor
Date: Sun, 06 Dec 2026 17:30:39 +0100
Message-ID: <nLSP-gbNTJSEwsZEESZ0ow@collabora.com>
In-Reply-To: <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
 <Vrdt09nZT2iMW5lPBHQhyQ@collabora.com>
 <CAFGrd9qc_oQzbhr+FeUABx4x=rK=9EZ7HFk=yrenH-WujUePsw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_083057_184113_62B312D1 
X-CRM114-Status: GOOD (  20.26  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-4.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Friday, 4 December 2026 12:24:00 Central European Standard Time Alexandre Mergnat wrote:
> On Tuesday, 1 December 2026 14:10:25 CET, Nicolas Frattaroli wrote:
> [...]
> 
> > ACK from me for the general approach, as for implementation I haven't
> > looked too closely at it but am wondering whether this also means I messed
> > up when making the mtk-mfg-pmdomain.c driver a clock provider, instead of
> > having a clock provider driver suckling on an auxiliary bus there. Any
> > thoughts on whether that should be refactored, i.e. if there's a benefit?
> 
> A split would not change the DT: an auxiliary device created with
> devm_auxiliary_device_create() shares the node of the gpufreq device,
> so the clock provider would stay on that node. The two clocks only
> report the rate that the GPUEB gives, and the DVFS goes through the
> performance states of the power domain, so the clock driver would only
> hold that read. The benefit would be mostly organisational: the clock
> code would live in drivers/clk and reach the clk maintainers, the same
> way the thermal sensor reaches the thermal ones in this series. If you
> and the maintainers find it worth the churn, I can look at it in a
> separate series after this one.
> 

Thanks for the offer, but I think the current approach is fine then.
The clock provider within this driver is tiny, so the churn of moving
it elsewhere would not be worth the very few times a clock maintainer
would want to look at this part.

Kind regards,
Nicolas Frattaroli



