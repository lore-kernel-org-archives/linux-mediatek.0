Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF98D606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 12:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P6xBCvlX;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aCbbVtMc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=bSfiWHKvU0s/tTaLeeRDQC1YGn1V2tqTrG1vuwoyMgg=; b=P6xBCvlXRfc70a
	jlHzDMfCKd//zpAUHWpqB1c4HgR4RDiA0ZEmjPa6UEzKXDxqAoNgCAqG4kmcjQ8JyPbgHsowI41W4
	nxfKuMawCePa7Qiam/FBdSbUHRFRQ0ShYPpNfa2YUoKF8qec1GaQpJZTY49KI5Vf6zVegoMqfimtH
	wlFdASThoABXd3rzq6At3roZapA6OWf8LrUlaW8h7s6LaI9Sq0ISeC/FJIUAegkz0z0AEdcC5/TRd
	Y7DhUwSumjWcwgNCp9LTBRuR09CF0PjOv1BDWX20pR2bx23cwtWdFrm8kv4L888WSZsGImbAPiv7g
	dT+sH4iG7sFb7waDIe3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Zv-00000007Xf8-1DL6;
	Mon, 14 Dec 2026 12:54:55 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5Zs-00000007XeP-1IPn;
	Mon, 14 Dec 2026 12:54:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797252889;
	bh=JoRaBq9a95phrnboD8rtOMU4ySink3Tk95tmc/r4oME=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=aCbbVtMcKArFTFQoMX3gzN2kQr7V/WbKZCgBfAM+lZCfO4n1B+Lv2hht6hbLbXYRS
	 lZ9gL80BKhYii8zUa9X/pFlMcnhz3jHdhMwr66OtACEeD24l/9JjaItStGkDXfG2n3
	 eRRv2nasGzmS0uJNEq0OOWPHIgsiiL3ebewTFTUrkLGNpctKBtdC92wpkeF2D9r4gv
	 JOkShIw/9HYOIrNXm1vuxAsRCvsmkLhaG2ULnjw7ppOdzhhjgwXCRy89SpTmM1/oYD
	 3WXQNOZvGOTiDulcC1KQ45Yn+ouO/TQrxp4vghjanL9OwwA7AH6AAAu3gUX7h4qlA0
	 Ugczmi9tApIFQ==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 632DE17E04C7;
	Mon, 14 Dec 2026 13:54:49 +0100 (CET)
Message-ID: <baa6f2ca-42ce-4356-b2cc-b446045fd7cf@collabora.com>
Date: Mon, 14 Dec 2026 13:54:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v13 2/2] regulator: Add support for MediaTek MT6373 SPMI
 PMIC Regulators
To: Mark Brown <broonie@kernel.org>
Cc: lgirdwood@gmail.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, matthias.bgg@gmail.com, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
References: <20261210101219.9931-1-angelogioacchino.delregno@collabora.com>
 <20261210101219.9931-3-angelogioacchino.delregno@collabora.com>
 <179691144690.176092.17471848872421729253.b4-review@b4>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <179691144690.176092.17471848872421729253.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_045452_534678_BC94F5E4 
X-CRM114-Status: GOOD (  24.07  )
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:04, Mark Brown wrote:
>> Add a driver for the regulators found on the MediaTek MT6373 PMIC,
>> fully controlled by SPMI interface.
>> This PMIC regulates voltage with input range of 2.6-5.0V, and features
>> 10 buck converters and 21 LDOs.
>>
>> This PMIC is usually found on board designs using the MT6991 or
>> MT8196 SoC, in combination with the MT6363 PMIC.
>>
>> Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
>> ---
>>   drivers/regulator/Kconfig                  |  10 +
>>   drivers/regulator/Makefile                 |   1 +
>>   drivers/regulator/mt6373-regulator.c       | 759 +++++++++++++++++++++
>>   include/linux/regulator/mt6373-regulator.h | 155 +++++
>>   4 files changed, 925 insertions(+)
>>   create mode 100644 drivers/regulator/mt6373-regulator.c
>>   create mode 100644 include/linux/regulator/mt6373-regulator.h
>>
>> diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
>> index 390d109ad932..b5eef6aab6ef 100644
>> --- a/drivers/regulator/Kconfig
>> +++ b/drivers/regulator/Kconfig
>> @@ -1014,6 +1014,16 @@ config REGULATOR_MT6370
>>   	  This driver supports the control for DisplayBias voltages and one
>>   	  general purpose LDO which is commonly used to drive the vibrator.
>>   
>> +config REGULATOR_MT6373
>> +	tristate "MT6373 SPMI PMIC regulator driver"
>> +	depends on SPMI
>> +	select REGMAP_SPMI
> 
> You also need IRQ_DOMIN for irq_create_fwspec_mapping() and
> irq_find_host().

Whoops. Right.

> 
>> +static inline unsigned int mt6373_map_mode(unsigned int mode)
>> +{
>> +	switch (mode) {
>> +	case MT6373_REGULATOR_MODE_NORMAL:
>> +		return REGULATOR_MODE_NORMAL;
>> +	case MT6373_REGULATOR_MODE_FCCM:
>> +		return REGULATOR_MODE_FAST;
>> +	case MT6373_REGULATOR_MODE_LP:
>> +		return REGULATOR_MODE_IDLE;
>> +	case MT6373_REGULATOR_MODE_ULP:
>> +		return REGULATOR_MODE_STANDBY;
> 
> set_mode() doesn't implement _STANDBY?
> 

I forgot to remove it, thanks - initial plan was to support that but then I
realized that I don't actually have enough information to confidently enable
support for that, so... removed in v14 - both here and in bindings.

>> +static int mt6373_vmch_eint_enable(struct regulator_dev *rdev)
>> +{
>> +	const struct regulator_desc *rdesc = rdev->desc;
>> +	int ret;
>> +
>> +	/* Handle pulldown/pullup here as this needs to be set before power enable */
>> +	ret = regmap_update_bits(rdev->regmap,
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_ADDR,
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT,
>> +				 rdev->constraints->pull_down ?
>> +				 MT6373_PMIC_RG_LDO_VMCH_EINT_POL_BIT : 0);
> 
> This looks like it's setting an interrupt polarity - why is that keyed
> off a pull down?
> 

Because I genuinely thought that this was controlling regulator pull down, but
thanks for spotting that because, upon further inspection, that register write
was here to fixup a wrong register default value.

Besides, this regulator being documented in the datasheet as the one for vmmc
that also controls detection (internally to the pmic) and being used as such in
all of the smartphones, chromebook and genio boards makes it safe to apply the
correct default polarity bit unconditionally - and I'll do just that.

Sorry about the overlook.

>> +static int mt6373_buck_write_secure(struct regmap *map, u16 reg, u16 mask, u16 val)
>> +{
>> +	u16 key;
> 
> This isn't used, it should warn and fail to build.
> 

Yeah, locally it doesn't fail to build - but I missed that, fixed for v14.

>> +static int mt6373_set_ocp(struct regulator_dev *rdev, int lim, int severity, bool enable)
>> +{
>> +	struct mt6373_regulator_info *info = rdev_get_drvdata(rdev);
>> +
>> +	/* MT6373 supports only enabling protection and does not support limits */
>> +	if (lim || severity != REGULATOR_SEVERITY_PROT || !enable)
>> +		return -EINVAL;
> 
> -EOPNOTSUPP
> 
>> +static const struct of_device_id mt6373_regulator_match[] = {
>> +	{ .compatible = "mediatek,mt6373-regulator" },
>> +	{ /* sentinel */ }
>> +};
> 
> MODULE_DEVICE_TABLE()
> 

Both also fixed for v14.

Thanks,
Angelo

