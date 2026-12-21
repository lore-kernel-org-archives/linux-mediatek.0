Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58555606A687
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eoehQQFO;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=OVZOxEw6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P5y1X61qEaus78H+XV8ksDPiYJbySvM4aP7vaCnDAME=; b=eoehQQFOC0kXUN
	IY+nSXXJO45YAZZ1EeUPpMCnswlyBb3Zg0MiraTpLo5pXrFYRbJtoXxiTssGpaEHl2IRp3ncfJZp0
	/lH7w/CpSuBNZ6884ze8bAihRpsb6Dzeuv7YKpXynUf2ytD1BYHY8nk7uDguFd/F/vCFPCwMrmF2M
	gG/+2IndADKb74hXEU9KPQr6SMh61LriR34/cmZhfryTh3H9IF6DM880E1ftFYnjckJBIrtSud3OP
	64LNMKtV55g2+LVSQVYe0LYkCPcpC0PACEyjap0qG9aSu5YW3MVw6cRT4AiS+xyzuDSv1Kjlhi8T7
	BbiEQnZFCs2njMPQkH4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd71-000000083Wu-45ma;
	Mon, 21 Dec 2026 13:07:35 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd6y-000000083Vs-2S6U;
	Mon, 21 Dec 2026 13:07:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858450;
	bh=dird9li3MLAARnyPwvLA06lUlN1dZ70gK5VX+fi6fI8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=OVZOxEw64zVgNj4n2+dlATJXXBGmy8dYvfDd9T2cFmMYQQm3/GIMaHxns+q7M+ka4
	 FipzCCy7XFt3ALG6h837+n1TKpdzz/Vh3VEE5+l+1f+9MiaPyuVRz0qbwkEFf87HdS
	 oLE5O6sfUdC9LIS30LzWjnwdgsJPqD6nmJaXW/slJ6ozQ5vmIpxBCY1NjG3k7xs25K
	 i1KV+3QEdvhFBLPclGtUnpyqEkAbfDrThVWuLaFMlgW4KeFlF8NWofzDKaGdUBVKss
	 DOuEw29T8kIlu9ShFc1DqATHlC45qwhsm3qWi2ENg4hZxs19MRjYSgJPfBTLpfXhwg
	 4LVBkH96MFA3g==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 88B0417E0E33;
	Mon, 21 Dec 2026 14:07:29 +0100 (CET)
Message-ID: <fa71e674-ba3b-439e-999c-87681b830968@collabora.com>
Date: Mon, 21 Dec 2026 14:07:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/8] arm64: mediatek: initial support for mt6768
To: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Sean Wang <sean.wang@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Wim Van Sebroeck
 <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-serial@vger.kernel.org, linux-watchdog@vger.kernel.org
References: <20261126-6768-init-v1-0-abc364a2447e@protonmail.com>
 <af676d90-23cb-4df4-a02f-0679aedb02ec@collabora.com>
 <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <cYCBxSlTrFfWzcZbGL7udkazT7XVAFfrM9xsBODQtOCEVYrRZGiiw0JD3xyFZUITQv3HQaYD9E4NjdkUaioJzF6rWm-Rxm47x_pCaaNGcy4=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050732_809690_4FB57411 
X-CRM114-Status: GOOD (  17.01  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 13:24, Roman Vivchar wrote:
> On Monday, December 21st, 2026 at 2:12 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 11/26/26 13:39, Roman Vivchar via B4 Relay wrote:
>>> This series adds basic support for the MediaTek mt6768 SoC and Xiaomi
>>> Redmi Note 9 smartphone (codenamed "merlin").
>>>
>>> The mt6768 is a 64-bit SoC featuring six Cortex-A55 and two Cortex-A75
>>> cores, typically paired with LPDDR4X memory and found in low to mid range
>>> phones.
>>>
>>> This series requires custom TF-A and U-Boot forks, because the device
>>> shipped with broken PSCI implementation and bootloader that pollutes dtb.
>>> TF-A: https://github.com/mt6768-mainline/arm-trusted-firmware
>>> U-Boot: https://github.com/mt6768-mainline/u-boot
>>
>> Define broken?
>>
>> Is it as broken as literally all MediaTek SoCs from that era?
> 
> No, mt6768 is a bit better, because we have SMP working. However,
> even on 6.6 vendor TF-A cpuidle would cause RCU stalls, and hotplug
> requires invoking SiP to properly power down the core. DVFSRC init SiP
> call doesn't exist on 4.14 TF-A.
> 
> This said, I would prefer to not rely on stock bootloader. The older
> SoC (and device) the worse firmware it has.
> 
>> There must be a way to get this booted with the stock bootloader... perhaps
>> remove the PSCI support from the DT for now, so that you can upstream it at
>> least with basic serial?
> 
> I really don't want to go with stock bootloader because
> 1. it's not possible to boot without having SCP and chosen nodes
> 2. it needs device-specific dtbo with nonsense which shouldn't exist in
> upstream
> 3. it injects root=/dev/ram after boot image cmdline, so booting from
> eMMC without initramfs is not possible.
> 4. device name gets replaced with generic mediatek,MT6768
> 
I see. That's really the usual brokenness.

I guess that you're *also* upstreaming the TF-A and U-Boot support then to the
respective projects?

Cheers,
Angelo

