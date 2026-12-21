Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95465606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 12:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H3U/97tm;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=N6zV1FbA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3SoIsFokdjwjFxSw8KhImDYertxDXqpPIEEn0GqBS4w=; b=H3U/97tmiuH2Ev
	FXWG5oNhTx93CnQNGCqOtH1MebJh+19l71fvFYQEUfKqfcPdd+fwjGo3czvevfWudeaqRq+DEnc49
	jLzD0+eQkJNLc8cymWO3KcOdU3agUqwbQ76270eAfQtufou/ByVuGj7CHVWyvWfHOYEZL5RBbdG7B
	8HnurEdzrbspcLR+DQuee4eDjrviHA2ZeMNWajAxs6U+WRYhvmJ0kgnI8StUgdpnTBQJV2DV3ebtR
	zojx+KD0sSiRnNLwfTw64azCjS5nL1oSRYOLgstQRlloweZf2rFvDguNakdh/imjhNR7YilVQX0nE
	sENSiTc6RmV+D5LcwRmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcth-000000081zq-1LNm;
	Mon, 21 Dec 2026 12:53:49 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfcte-000000081yE-3OYQ;
	Mon, 21 Dec 2026 12:53:48 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857624;
	bh=OvGtB4KhBZWDwkx+HhhXpS7mjCdbuuu4R0brbyVJNJ0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N6zV1FbA9BhHnAaneF5R9InB9Meec0atC2ZNZN/C5rSNH9lwoX/A+Z7hdAFh7SFz2
	 0/84p9JEUXIDlMv6DpKEHWYXuIVJ+xjZLjjmJ2TLsAOnoN4+pjdiXMTiTlEObjTlKQ
	 KvkMTKsA4jlDGEJijSN/YJmsGvJR2hpv8zeXyAFGagar+bqQ8rPkloZsDcsPctppgF
	 f/8pfEl6RbNadSro7O/JqnxJCsOx6tpXDwuI+B2rZDIRh5P/Is43sQdjfWrabxdCBd
	 SqJYT4jKdaF/6Bfss+fgMn6OmnD38YgfxFMGRzwvv7x+SXqAU3FooBvCVg/p3Ad1jM
	 zAsBOdemVRROw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E52D17E0E6F;
	Mon, 21 Dec 2026 13:53:44 +0100 (CET)
Message-ID: <671dbe1d-4a27-4133-9e2f-eb7e4e845156@collabora.com>
Date: Mon, 21 Dec 2026 13:53:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Matthias Brugger <mbrugger@suse.com>, linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
 <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
 <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_045347_042603_144294DF 
X-CRM114-Status: GOOD (  22.57  )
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 12:43, Roman Vivchar wrote:
> Hi Angelo,
> 
> On Monday, December 21st, 2026 at 1:36 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
>>> domains are not included since Linux must never touch them.
>>>
>>
>> Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?
> 
> No, as far as I remember, even adding this power domain with this flag
> or pd_ignore_unused would make the device hang. I think it's controlled
> by SPM anyway, so linux shouldn't know about it.
> 

Linux should know about everything - but okay this is one of those exceptions that
can be made. Let's leave it out.

>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>>> ---
>>>    drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 ++++++++++++++++++++++++++
>>>    drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
>>>    2 files changed, 270 insertions(+)
>>>
>>> diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
>>> new file mode 100644
>>> index 000000000000..f147fc33d418
>>> --- /dev/null
>>> +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
>>> @@ -0,0 +1,265 @@
>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>> +
>>> +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
>>> +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
>>> +
>>> +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
>>> +#include <linux/soc/mediatek/infracfg.h>
>>> +#include "mtk-pm-domains.h"
>>> +
>>> +/* Bus protection masks */
>>> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1	BIT(7)
>>> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2	(BIT(3) | BIT(4))
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2	BIT(6)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1	BIT(13)
>>> +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1	BIT(18)
>>> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2	(BIT(14) | BIT(16))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1	(BIT(19) | BIT(20) | BIT(30) | BIT(31))
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2	(BIT(16) | BIT(17))
>>> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3		(BIT(10) | BIT(11))
>>> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4		(BIT(1) | BIT(2))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1	BIT(25)
>>> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2	(BIT(21) | BIT(22))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1	BIT(20)
>>> +#define MT6768_SMI_COMMON_CLAMP_ISP		BIT(2)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1	(BIT(19) | BIT(21))
>>> +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2	BIT(20)
>>> +#define MT6768_SMI_COMMON_CLAMP_CAM		BIT(3)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1	BIT(31)
>>> +#define MT6768_SMI_COMMON_CLAMP_VENC		BIT(4)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1	BIT(30)
>>> +#define MT6768_SMI_COMMON_CLAMP_VDEC		BIT(1)
>>> +
>>> +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] = {
>>> +	BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
>>> +};
>>> +
>>> +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] = {
>>> +	[MT6768_POWER_DOMAIN_MD1] = {
>>> +		.name = "md1",
>>> +		.sta_mask = PWR_STATUS_MD1,
>>> +		.ctl_offs = 0x320,
>>> +		.ext_buck_iso_offs = 0x398,
>>> +		.ext_buck_iso_mask = BIT(0),
>>> +		.pwr_sta_offs = 0x180,
>>> +		.pwr_sta2nd_offs = 0x184,
>>> +		.sram_pdn_bits = 0,
>>> +		.sram_pdn_ack_bits = 0,
>>
>> Those zero values can be simply omitted (so just remove both sram_pdn_bits,
>> sram_pdn_ack_bits).
>>
>> Now, if there is no SRAM power setting, are you sure that the MD1 and CONN domains
>> should really use the generic power sequence?
> 
> Conn.. I think so. It works fine here. Modem was correctly flagged by
> sashiko. I will fix it in v2.
> 
>> That's a bit strange... and also, this SoC is modern enough that *may* actually
>> enable the modem power domain through a secure call - are you sure that there's
>> no SMC for that?
> 
> mt6768 is kind of weird, it's not really modern, but they just keep
> recycling it. Please take a look at DT series [1], which says that all
> users must install custom TF-A (which has relaxed devapc) and U-Boot.
> This is the best approach to avoid in-kernel hacks with 4.14-era TF-A
> on these devices.
> 

I did, and I replied to you already on that one ;-)

Let's try to do things properly as much as possible.

Cheers,
Angelo

