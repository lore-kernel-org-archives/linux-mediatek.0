Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9806B606A33E
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 11:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pmau/33u;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KelLZAZd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gb2Ff5ym7RXt3MDi/UjpPrTvDdTCIDsvQ3Uj+iJ+UPw=; b=Pmau/33ubianqq
	K/dPkoQW4iV4B6eI1vfnXpknzI+moc/o8EghfQFZ1f6ji1RWhsy4D672BA5qmbh7/JV+sdWrTg3zs
	LyDCYXwXlmHiu3Bce1C29DA6UEQG6vR1/+mr2kR9kEF6Ft23EWOE2pr560ZGXul4nkwhIIzrbWI0C
	LDCPbdDdtzPbUpwsG9FxVS5SvXjkuVsZtCmTqhn76qS6e9VemaV6HSK7tVgecunJRYqIVJFNwYaHk
	PYnWM92lEYQ4lcdtmKgTC2x0MHDYJx80cEdg409nM+jCam3o5N/RYxxEECGa8Jz63HhGkjK1SoFjW
	FnU/Cphb/N+XkbD2Ddhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbgW-00000007qMJ-1BV1;
	Mon, 21 Dec 2026 11:36:08 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfbgT-00000007qLN-0xkW;
	Mon, 21 Dec 2026 11:36:06 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797852963;
	bh=CvT4RD8HHLYoFUelRlNBm6RLKrwvoASdGTgBOeVMLGU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KelLZAZdpClK407m5W5Ovx6zC5V+c6ftcGrQl+0HkNa0iaW0I5pMOXbXBxTXN0kK8
	 /sFm9kWg5wAlRu7QhYxlnUDwv8iPkuVCR0/JcvEvnwMGVbLcdf6CPGKAdxh5RtmsgZ
	 mRft4cNfoGOxahIVlCDtftJn0jkVmzFlREbEU25O9CtTcZTtaL7/+OYHedPtAFvt/5
	 QiDM+yxqbuD5x9JLqZN89wqZw0YykvKO6JsZGNqO9iCNyRpej2pz4GHyjeT4vkCEcd
	 H/VCM09kY2o2SZXGwW0SzdZLtrDO+7izO2osqMzvE/q3jc1OHwgbnPrn+ZrrTe/COI
	 dE6wFh6SHs0Vg==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id A95C017E0311;
	Mon, 21 Dec 2026 12:36:02 +0100 (CET)
Message-ID: <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
Date: Mon, 21 Dec 2026 12:36:02 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
To: rva333@protonmail.com, Lee Jones <lee@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, Ulf Hansson <ulfh@kernel.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Matthias Brugger <mbrugger@suse.com>,
 linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_033605_610222_D16F32A9 
X-CRM114-Status: GOOD (  20.83  )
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

On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
> From: Roman Vivchar <rva333@protonmail.com>
> 
> Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
> domains are not included since Linux must never touch them.
> 

Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?

> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> ---
>   drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 ++++++++++++++++++++++++++
>   drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
>   2 files changed, 270 insertions(+)
> 
> diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> new file mode 100644
> index 000000000000..f147fc33d418
> --- /dev/null
> +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
> @@ -0,0 +1,265 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +
> +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
> +
> +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
> +#include <linux/soc/mediatek/infracfg.h>
> +#include "mtk-pm-domains.h"
> +
> +/* Bus protection masks */
> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1	BIT(7)
> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2	(BIT(3) | BIT(4))
> +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2	BIT(6)
> +
> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1	BIT(13)
> +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1	BIT(18)
> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2	(BIT(14) | BIT(16))
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1	(BIT(19) | BIT(20) | BIT(30) | BIT(31))
> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2	(BIT(16) | BIT(17))
> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3		(BIT(10) | BIT(11))
> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4		(BIT(1) | BIT(2))
> +
> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1	BIT(25)
> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2	(BIT(21) | BIT(22))
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1	BIT(20)
> +#define MT6768_SMI_COMMON_CLAMP_ISP		BIT(2)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1	(BIT(19) | BIT(21))
> +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2	BIT(20)
> +#define MT6768_SMI_COMMON_CLAMP_CAM		BIT(3)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1	BIT(31)
> +#define MT6768_SMI_COMMON_CLAMP_VENC		BIT(4)
> +
> +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1	BIT(30)
> +#define MT6768_SMI_COMMON_CLAMP_VDEC		BIT(1)
> +
> +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] = {
> +	BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
> +};
> +
> +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] = {
> +	[MT6768_POWER_DOMAIN_MD1] = {
> +		.name = "md1",
> +		.sta_mask = PWR_STATUS_MD1,
> +		.ctl_offs = 0x320,
> +		.ext_buck_iso_offs = 0x398,
> +		.ext_buck_iso_mask = BIT(0),
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,

Those zero values can be simply omitted (so just remove both sram_pdn_bits,
sram_pdn_ack_bits).

Now, if there is no SRAM power setting, are you sure that the MD1 and CONN domains
should really use the generic power sequence?

That's a bit strange... and also, this SoC is modern enough that *may* actually
enable the modem power domain through a secure call - are you sure that there's
no SMC for that?

If there is one, please just use that - your device(s) may not be crashing with
using the registers directly, but nobody knows if there's a firmware around that
enables DEVAPC protection around those (again, *IF* there's a secure call, eh).

Please just recheck this part and confirm that it really works as expected.

Everything else looks good, though!

Cheers,
Angelo

> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MD1_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF | MTK_SCPD_EXT_BUCK_ISO,
> +	},
> +	[MT6768_POWER_DOMAIN_CONN] = {
> +		.name = "conn",
> +		.sta_mask = PWR_STATUS_CONN,
> +		.ctl_offs = 0x32c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CONN_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MM] = {
> +		.name = "mm",
> +		.sta_mask = BIT(5),
> +		.ctl_offs = 0x30c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_MM_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP3,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MM_STEP4,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +	},
> +	[MT6768_POWER_DOMAIN_ISP] = {
> +		.name = "isp",
> +		.sta_mask = BIT(6),
> +		.ctl_offs = 0x308,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_ISP,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_CAM] = {
> +		.name = "cam",
> +		.sta_mask = BIT(7),
> +		.ctl_offs = 0x344,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = GENMASK(9, 8),
> +		.sram_pdn_ack_bits = GENMASK(13, 12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_CAM_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_CAM,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_VDEC] = {
> +		.name = "vdec",
> +		.sta_mask = BIT(8),
> +		.ctl_offs = 0x370,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VDEC,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_VENC] = {
> +		.name = "venc",
> +		.sta_mask = BIT(9),
> +		.ctl_offs = 0x304,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_1_SET,
> +					MT8183_TOP_AXI_PROT_EN_1_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1_1),
> +			BUS_PROT_WR(SMI, MT6768_SMI_COMMON_CLAMP_VENC,
> +				    MT8183_SMI_COMMON_CLAMP_EN_SET,
> +				    MT8183_SMI_COMMON_CLAMP_EN_CLR,
> +				    MT8183_SMI_COMMON_CLAMP_EN),
> +		},
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG] = {
> +		.name = "mfg",
> +		.sta_mask = BIT(11),
> +		.ctl_offs = 0x338,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.bp_cfg = {
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP1,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +			BUS_PROT_WR_IGN(INFRA, MT6768_TOP_AXI_PROT_EN_MFG_STEP2,
> +					MT8183_TOP_AXI_PROT_EN_SET,
> +					MT8183_TOP_AXI_PROT_EN_CLR,
> +					MT8183_TOP_AXI_PROT_EN_STA1),
> +		},
> +		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_CORE0] = {
> +		.name = "mfg_core0",
> +		.sta_mask = BIT(12),
> +		.ctl_offs = 0x34c,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_CORE1] = {
> +		.name = "mfg_core1",
> +		.sta_mask = BIT(13),
> +		.ctl_offs = 0x310,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = BIT(8),
> +		.sram_pdn_ack_bits = BIT(12),
> +		.caps = MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +	[MT6768_POWER_DOMAIN_MFG_ASYNC] = {
> +		.name = "mfg_async",
> +		.sta_mask = BIT(14),
> +		.ctl_offs = 0x334,
> +		.pwr_sta_offs = 0x180,
> +		.pwr_sta2nd_offs = 0x184,
> +		.sram_pdn_bits = 0,
> +		.sram_pdn_ack_bits = 0,
> +		.caps = MTK_SCPD_DOMAIN_SUPPLY | MTK_SCPD_KEEP_DEFAULT_OFF,
> +	},
> +};
> +
> +static const struct scpsys_soc_data mt6768_scpsys_data = {
> +	.domains_data = scpsys_domain_data_mt6768,
> +	.num_domains = ARRAY_SIZE(scpsys_domain_data_mt6768),
> +	.bus_prot_blocks = scpsys_bus_prot_blocks_mt6768,
> +	.num_bus_prot_blocks = ARRAY_SIZE(scpsys_bus_prot_blocks_mt6768),
> +};
> +
> +#endif /* __SOC_MEDIATEK_MT6768_PM_DOMAINS_H */
> diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> index 6ec77ed0dd66..8a544f583f89 100644
> --- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
> +++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
> @@ -19,6 +19,7 @@
>   #include <linux/soc/mediatek/mtk_sip_svc.h>
>   
>   #include "mt6735-pm-domains.h"
> +#include "mt6768-pm-domains.h"
>   #include "mt6795-pm-domains.h"
>   #include "mt6858-pm-domains.h"
>   #include "mt6893-pm-domains.h"
> @@ -1285,6 +1286,10 @@ static const struct of_device_id scpsys_of_match[] = {
>   		.compatible = "mediatek,mt6735-power-controller",
>   		.data = &mt6735_scpsys_data,
>   	},
> +	{
> +		.compatible = "mediatek,mt6768-power-controller",
> +		.data = &mt6768_scpsys_data,
> +	},
>   	{
>   		.compatible = "mediatek,mt6795-power-controller",
>   		.data = &mt6795_scpsys_data,
> 

