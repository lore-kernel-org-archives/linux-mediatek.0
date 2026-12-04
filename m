Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B280E606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 19:07:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jgDWDB4+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=fi0kHWckHbcooIkY2jU0GrdmuNFYVAQ1taGiM/AYW6g=; b=jgDWDB4+OCjP69
	lygYAYZCPD4d9bwjC1Hw17/iwPepNSvSJGnWAGWft24IDExfPXLL2A7K5ufjENn1+fFjDa5YQxXzn
	tztB1RZ29qFWVggQU/xbuRG71HlxlOIT5rqmivRWSynxeDusOOKmkDqnmY1oqx0imp9s5ejh506gI
	tOWGFk8hBBazDAMOKr5wekzD2YCf0JetbcxHK9fUMwcqaWRPvoftEgCCR2In275ZmMbdmQPtRCwaS
	vOIGvU+pEPoDMyV/35s+8eYH2lGlegh5cZ6A+eebnTjHO/YI1QICVU5ffLCAOEpD/PMFj5uRvm6SX
	oV/0sO9neAwUQ0DHcxHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYdP-00000001FWO-1V0v;
	Fri, 04 Dec 2026 19:07:55 +0000
Received: from nbd.name ([46.4.11.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZYd8-00000001FUz-274m
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 19:07:54 +0000
Received: from [2a04:4540:1400:b6fc:d47b:9d03:18f3:eea3]
	by ds12 with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.96)
	(envelope-from <john@phrozen.org>)
	id 1xZYd4-00Cj9q-0y;
	Fri, 04 Dec 2026 20:07:34 +0100
Message-ID: <22814a98-1beb-4763-baf6-753df1e02f33@phrozen.org>
Date: Fri, 4 Dec 2026 20:07:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] pwm: airoha: add support for AN7589
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Christian Marangi
 <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com,
 Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-pwm@vger.kernel.org,
 mfd@lists.linux.dev, Rajeev.kumar@airoha.com, upstream@airoha.com,
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
References: <20261201194434.3132187-1-john@phrozen.org>
 <20261201194434.3132187-4-john@phrozen.org> <axE-SRESi4pZFykp@monoceros>
Content-Language: en-GB
From: John Crispin <john@phrozen.org>
In-Reply-To: <axE-SRESi4pZFykp@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_110752_612603_78E05A38 
X-CRM114-Status: GOOD (  13.64  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Uwe,

On Thu, Dec 03, 2026 at 11:47:36AM +0100, Uwe Kleine-König wrote:
> > The AN7589 PWM controller has no device tree node of its own. The GPIO
> > system controller MFD driver registers it as a cell. Match the cell by
> > name and use the device tree node of the parent, which is the PWM
> > provider.
>
> Why do we have this difference? And why is the PWM's parent device the
> PWM provider?

This comes from the DT side. Conor did not want a child node for the
PWM since it has no resources of its own [1], and asked for #pwm-cells
on the system controller node with the driver probed through
mfd_add_devices() [2]. I put that into the commit message for v2.

[1] https://lore.kernel.org/r/20261113-fame-smock-6ea3b8fadcd0@spud
[2] https://lore.kernel.org/r/20261117-illicitly-translate-2d16b1279df9@spud

> > +#define AIROHA_PWM_GPIO_FLASH_SET_ID_WIDE    GENMASK(3, 0)
>
> What is bit 3 for en7581? If it's reserved and reads as zero, you can
> set it to GENMASK(3, 0) unconditionally.

Sadly not, on the EN7581 bit 3 is the enable bit of the channel
(AIROHA_PWM_GPIO_FLASH_EN, one line above).

The rest is fixed in v2, which I will send tomorrow.

	John

