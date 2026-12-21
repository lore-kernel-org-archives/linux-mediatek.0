Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6394606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 13:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n/yZi/3i;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XCnS1LIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MNvavdSMk8qHag/o1thqUv+vpJSSuIdx/dUT4CN5emY=; b=n/yZi/3iptmAv6
	G/jKLZw+8vGMMZZITKbmZ5nKimCiKhYQWLo3ERveLkWmAH9rFWpEfQBdQrCbqmyOIfx7d7PMQ2PB7
	/NxEpb3rrVKP+uiVnWYeMANflCREnOlTx/6onkF0my6Lq39U98tr2lTEX/CX4TcLI/iAT0EfZd4wH
	T+pfHUu7wBHya8Giw3wfzErrrp5IB0z3mhYMyhpq7hZO4FJnWfSbgMs9cgJ6JfJc0hkpwNZYwIuVi
	33hDBT7lEqU5GrbczzlMHBR9mWEbXwp7+/4iJXlf3OJPszH75AafbqvSDhWCjKj0g3nT0Q1P6kKdH
	I47WUkF8gfFVlpTXqZSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0K-000000082bW-1x4A;
	Mon, 21 Dec 2026 13:00:40 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfd0A-000000082YE-2g2o;
	Mon, 21 Dec 2026 13:00:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858028;
	bh=aGmA8DrVa9JhFOJwW2h2scsrT2S68R+I6datmfuOxxo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XCnS1LIBG2q5uD5WkvimZenDbFAWT+fsbABB8BDmBX2ADbAR+NYxdFT/WSwo7qw2E
	 KfEeP+dJiNJMwXm1UqfCVr9J/PFOFi4ovagEKqVTPQZip43wE/sn7+gnk3m5KhZw+S
	 F4PuuMaYoNmDLiHni4XgV9Wg1GP3klgjARpOld4Vj2Mfjm+2vOIUimg6/BcrkIEWk2
	 QJFd1VDtzt0SOUDQVOmUu76WZSOpHu60rasOYtVyo7DGEnetwLdti7ftUpiT0OGd/v
	 MEWxyYnJxextZI/t60IyCNvXY3oCN6t36TMxXypanrOcMSMiKjpb1sQb1BYNfo9WNB
	 yl6Mk70dQTKmw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FFD217E0F3F;
	Mon, 21 Dec 2026 14:00:27 +0100 (CET)
Message-ID: <1a557527-414e-4b41-a70b-2ad2e09a68ab@collabora.com>
Date: Mon, 21 Dec 2026 14:00:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/5] thermal/drivers/mediatek: Add efuse calibration
 support for mobile SoCs
To: bengris32@protonmail.ch, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-2-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-2-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_050030_864648_844E77E8 
X-CRM114-Status: GOOD (  27.80  )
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> The efuse calibration layout on mobile MediaTek SoCs (MT67xx / MT68xx)
> seems to sit in between the V1 and V2 layout. Whilst it overall is
> mostly V1, it has additional entries for ADC_OE, which is otherwise
> only seen in the V2 efuse layout [1] [2] [3] [4].
> 
> The downstream driver's implementation for raw_to_mcelsius uses a modified
> version of the V2 calculations, with differences being: VTS value for each
> sensor and slightly adjusted constants / slope correction.

Commit title: don't state that this is for all mobile SoCs, because you can't
possibly know that.

"thermal/drivers/mediatek: Support eFuse calibration for some mobile SoCs"
looks a bit better.

The code is correct though, so, after fixing the title

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


> 
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L326-L659 [1]
> Link: https://github.com/NotKit/kernel-4.4-alps/blob/master/drivers/misc/mediatek/thermal/mt6757/src/mtk_tc.c#L257-L570 [2]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6768/src/mtk_tc.c#L280-L643 [3]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6873/src/mtk_tc.c#L212-L584 [4]
> [rva333: select calibration value from the struct field instead]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>   drivers/thermal/mediatek/auxadc_thermal.c | 78 +++++++++++++++++++++++++++++--
>   1 file changed, 75 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
> index 57a067dc4a94..4c8f155c8a50 100644
> --- a/drivers/thermal/mediatek/auxadc_thermal.c
> +++ b/drivers/thermal/mediatek/auxadc_thermal.c
> @@ -140,6 +140,12 @@
>   #define CALIB_BUF0_O_SLOPE_SIGN_V1(x)	(((x) >> 7) & 0x1)
>   #define CALIB_BUF1_ID_V1(x)		(((x) >> 9) & 0x1)
>   
> +/*
> + * Layout of the fuses providing the calibration data
> + * These macros could be used for MT67XX and MT68XX.
> + */
> +#define CALIB_BUF1_ADC_OE_V1_5(x)	(((x) >> 12) & 0x3ff)
> +
>   /*
>    * Layout of the fuses providing the calibration data
>    * These macros could be used for MT7622.
> @@ -180,6 +186,7 @@ enum {
>   
>   enum mtk_thermal_version {
>   	MTK_THERMAL_V1 = 1,
> +	MTK_THERMAL_V1_5,
>   	MTK_THERMAL_V2,
>   	MTK_THERMAL_V3,
>   };
> @@ -724,6 +731,36 @@ static int raw_to_mcelsius_v1(struct mtk_thermal *mt, int sensno, s32 raw)
>   	return mt->degc_cali * 500 - tmp;
>   }
>   
> +static int raw_to_mcelsius_v1_5(struct mtk_thermal *mt, int sensno, s32 raw)
> +{
> +	s32 format_1;
> +	s32 format_2;
> +	s32 g_oe;
> +	s32 g_gain;
> +	s32 g_x_roomt;
> +	s32 tmp;
> +
> +	if (raw == 0)
> +		return THERMAL_TEMP_INVALID;
> +
> +	raw &= 0xfff;
> +	g_gain = 10000 + (((mt->adc_ge - 512) * 10000) >> 12);
> +	g_oe = mt->adc_oe - 512;
> +	format_1 = mt->vts[sensno] + 3350 - g_oe;
> +	format_2 = (mt->degc_cali * 10) >> 1;
> +	g_x_roomt = (((format_1 * 10000) >> 12) * 10000) / g_gain;
> +
> +	tmp = (((((raw - g_oe) * 10000) >> 12) * 10000) / g_gain) - g_x_roomt;
> +	tmp = tmp * 15 / 18;
> +
> +	if (mt->o_slope_sign == 0)
> +		tmp = (tmp * 1000) / (mt->conf->cali_val + mt->o_slope * 10);
> +	else
> +		tmp = (tmp * 1000) / (mt->conf->cali_val - mt->o_slope * 10);
> +
> +	return (format_2 - tmp) * 100;
> +}
> +
>   static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
>   {
>   	s32 format_1;
> @@ -930,7 +967,8 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
>   	writel(auxadc_phys_base + AUXADC_CON1_CLR_V,
>   	       controller_base + TEMP_ADCMUXADDR);
>   
> -	if (mt->conf->version == MTK_THERMAL_V1) {
> +	if (mt->conf->version == MTK_THERMAL_V1 ||
> +	    mt->conf->version == MTK_THERMAL_V1_5) {
>   		/* AHB address for pnp sensor mux selection */
>   		writel(apmixed_phys_base + APMIXED_SYS_TS_CON1,
>   		       controller_base + TEMP_PNPMUXADDR);
> @@ -989,7 +1027,7 @@ static u64 of_get_phys_base(struct device_node *np)
>   	return res.start;
>   }
>   
> -static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
> +static int mtk_thermal_extract_efuse_v1_common(struct mtk_thermal *mt, u32 *buf)
>   {
>   	int i;
>   
> @@ -1025,6 +1063,18 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
>   	}
>   
>   	mt->degc_cali = CALIB_BUF0_DEGC_CALI_V1(buf[0]);
> +
> +	return 0;
> +}
> +
> +static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
> +{
> +	int ret;
> +
> +	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
> +	if (ret)
> +		return ret;
> +
>   	if (CALIB_BUF1_ID_V1(buf[1]) &
>   	    CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]))
>   		mt->o_slope = -CALIB_BUF0_O_SLOPE_V1(buf[0]);
> @@ -1034,6 +1084,22 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
>   	return 0;
>   }
>   
> +static int mtk_thermal_extract_efuse_v1_5(struct mtk_thermal *mt, u32 *buf)
> +{
> +	int ret;
> +
> +	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
> +	if (ret)
> +		return ret;
> +
> +	mt->adc_oe = CALIB_BUF1_ADC_OE_V1_5(buf[1]);
> +	mt->o_slope_sign = CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]);
> +	if (CALIB_BUF1_ID_V1(buf[1]))
> +		mt->o_slope = CALIB_BUF0_O_SLOPE_V1(buf[0]);
> +
> +	return 0;
> +}
> +
>   static int mtk_thermal_extract_efuse_v2(struct mtk_thermal *mt, u32 *buf)
>   {
>   	if (!CALIB_BUF1_VALID_V2(buf[1]))
> @@ -1110,6 +1176,9 @@ static int mtk_thermal_get_calibration_data(struct device *dev,
>   	case MTK_THERMAL_V1:
>   		ret = mtk_thermal_extract_efuse_v1(mt, buf);
>   		break;
> +	case MTK_THERMAL_V1_5:
> +		ret = mtk_thermal_extract_efuse_v1_5(mt, buf);
> +		break;
>   	case MTK_THERMAL_V2:
>   		ret = mtk_thermal_extract_efuse_v2(mt, buf);
>   		break;
> @@ -1270,11 +1339,14 @@ static int mtk_thermal_probe(struct platform_device *pdev)
>   
>   	mtk_thermal_turn_on_buffer(mt, apmixed_base);
>   
> -	if (mt->conf->version != MTK_THERMAL_V1)
> +	if (mt->conf->version != MTK_THERMAL_V1 &&
> +	    mt->conf->version != MTK_THERMAL_V1_5)
>   		mtk_thermal_release_periodic_ts(mt, auxadc_base);
>   
>   	if (mt->conf->version == MTK_THERMAL_V1)
>   		mt->raw_to_mcelsius = raw_to_mcelsius_v1;
> +	else if (mt->conf->version == MTK_THERMAL_V1_5)
> +		mt->raw_to_mcelsius = raw_to_mcelsius_v1_5;
>   	else if (mt->conf->version == MTK_THERMAL_V2)
>   		mt->raw_to_mcelsius = raw_to_mcelsius_v2;
>   	else
> 


