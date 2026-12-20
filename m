Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119BF606A332
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SUtyFsH6;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oh/mBHm4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4jChAaHsmOTzsTJO9FZs+x4usFSWu650JiW18R+kOSY=; b=SUtyFsH6xIOMDl
	CjkWfB4pPteHH8IcywL+CN42h519qdEwucB/4eOIUMQYAaZ2HBmGf8DL147HX4I2DLN4O0fVGxaAQ
	7g0CkoqZ0iZ3qDi/HZUOyP0+M1C2oNv52lTl7q8ElOHDWEP8CTfS7NDCpLRoFqqxF8WqcDkNxikfP
	moZRJZwsqhSpR2xeL4tvbJrzdwygqztG+g08mGDn/PulmRHKTAIGeCgDS4iD8FIT45HVQ3TySeORO
	r+EzbBK72ze6xMq4kVkpMqXicdXfk631UTNxtKHeyrzAzyMSzRkp+rk5qXgM930r/C4lGHyBBRtxh
	0IYpyBOFPB5y8wkHA2FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIhl-00000006R0u-3JSo;
	Sun, 20 Dec 2026 15:20:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfIhk-00000006R0g-0iZC;
	Sun, 20 Dec 2026 15:20:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 418EE6182B;
	Sun, 20 Dec 2026 15:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B46B1F000D9;
	Sun, 20 Dec 2026 15:20:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797780007;
	bh=4jChAaHsmOTzsTJO9FZs+x4usFSWu650JiW18R+kOSY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Oh/mBHm42TzxsI9XX5N/yZU8DmjIPiBILoyxY9wsRfLJfCCJlgvoYmAD4iPuHLBVE
	 noK4u0o86K8VmJhOd1K1wI7DRwWGZaXHRkrjFVi8oxBvPS3tcYc88xXzRfLhr6IX+r
	 k9oNEyS5FfHqr6OpF+Eg+F0jej5T8JoHx/+2SDV4kEfDkwc+PlP2GV0InEBF42mwED
	 mSVb7zo4VbRg5ERbUkZuP9JIXxiR0FRF1bZAGv/QaNouBuKW2tOMVHgR/QpXQjBPP7
	 Acgln2sz7y0WnA2+iSZsgk4nwqwTPaQH5PQuQDL79tr9ujE+DQkprA6jrL9HEyA5g2
	 jL/DTmCkysktg==
Date: Sun, 20 Dec 2026 15:19:55 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Cc: rva333@protonmail.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Matthias Brugger
 <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, Zhiyong Tao
 <zhiyong.tao@mediatek.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Ben Grisdale <bengris32@protonmail.ch>
Subject: Re: [PATCH 4/4] iio: adc: mt6577_auxadc: Add efuse calibration
 support
Message-ID: <20261220151955.2032643b@jic23-hlaptop>
In-Reply-To: <20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
References: <20261219-6768-adc-v1-0-6f05e5eb6d37@protonmail.com>
	<20261219-6768-adc-v1-4-6f05e5eb6d37@protonmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 17:05:00 +0200
Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> Commit 6d97024dce23 ("iio: adc: mediatek: mt6577-auxadc, add mt6765
> support") added mt6765 support with mt_auxadc_get_cali_data() that
> returned passed parameter as-is, without any processing. However, SoCs
> compatible with the mt6765 auxadc support calibration for better voltage
> reporting. Add support for efuse calibration in the auxadc driver.
> 
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6768
> [rva333: reword commit, clamp result to 0, use FIELD_* APIs]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>

One question inline.  I'd rather not generally add prints to the kernel
log.  I guess there is no other way of telling if we are calibrated
or not, but it would be good to understand if expectation is that almost
all production devices will have this calibration.

> +static int mt6577_auxadc_update_cali(struct device *dev,
> +				     struct mt6577_auxadc_device *adc_dev)
> +{
> +	struct mt6577_adc_cali_info *adc_cali = &adc_dev->cali;
> +	u32 val;
> +	int ret;
> +
> +	if (!device_property_present(dev, "nvmem-cells"))
> +		return 0;
> +
> +	ret = nvmem_cell_read_u32(dev, NULL, &val);
> +	if (ret) {
> +		if (ret == -EOPNOTSUPP)
> +			return 0;
> +
> +		return dev_err_probe(dev, ret, "failed to read calibration data\n");
> +	}
> +
> +	adc_cali->cali_en = FIELD_GET(MT6765_AUXADC_CALI_EN_MASK, val);
> +	if (adc_cali->cali_en) {
> +		adc_cali->cali_oe = (s32)FIELD_GET(MT6765_AUXADC_CALI_OE_MASK, val) -
> +				    MT6765_AUXADC_CALI_OFFSET;
> +		adc_cali->cali_ge = (s32)FIELD_GET(MT6765_AUXADC_CALI_GE_MASK, val) -
> +				    MT6765_AUXADC_CALI_OFFSET;
> +	} else {
> +		dev_info(dev, "Device not calibrated, using default calibration values\n");

That's a little noisy but I assume we don't expect to ever see this on production
devices?

> +	}
> +
> +	return 0;
> +}



