Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97969606A330
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=N4VPUBoI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAS1TlnA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+/zLIVStFgs9kMTlkTuGpwb7IU2im4ecjY7jylIdybg=; b=N4VPUBoIJlPSkK
	LSQbS1BM5Cxiu+d3FZcIcZMVm0vLxhwdfCjwij43wFmaIUGcNcAS3aK5cxX3aqI2eGTp86Z6fEE9L
	rW2dLYlV6lrURLjP3+y9DFTCMwnbgMe/ntkJhal9ufuk/nRExUoJMaqCzk/8c63Ldo8fS5iZH+a/R
	2i/DUXiOPqFECQv440vXOxdiuc3mnQ9rZAhJWhZBw7RCuqUgz5xUqbijv7Vr+NRCNLj17KMegAoWF
	1BUlYeAYqsMUs0nuG0crb/a+ndTd1dlkqyH4cUKTkn61/bfcuUlh3VmrbT1AcAb7jShc6CGuICbf2
	GPTz3jrMRD4lCQHDOY4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctzJ-00000005ukW-1TJR;
	Mon, 14 Dec 2026 00:32:21 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctzH-00000005uk1-49U5;
	Mon, 14 Dec 2026 00:32:20 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0F889609F4;
	Mon, 14 Dec 2026 00:32:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5461D1F00936;
	Mon, 14 Dec 2026 00:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797208338;
	bh=+/zLIVStFgs9kMTlkTuGpwb7IU2im4ecjY7jylIdybg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=IAS1TlnAihHA/JXiO7hvzG2lwEgbEhzjbt2cJ1aLsF6DhqKqQZPLTf1N1cT7Uo6M7
	 MRclVeY5+f6CAn/xMyP4N0U5KE/qJ9JJoJQ3mYoqw56a4JqW15KKrR30jDwrmOsdxh
	 u1ZTuttk6JWCKYkKvgN6pc4L9O+mDOqU0KSdy5yzVG1ab9BQgPaH3EDzL8SDO0ciU7
	 onM/px3DViMJnqqA3ou5ZPjIcngtMLplXCasxzdx6UzLdA5JlOihVl9eSWpBjEWlJC
	 IQYisDPRv1k9Kc5lt9jl0FPCb7XBB5SEsY5aQvFKkU8/c/TuKbvQlGJpz1z09LgAVW
	 w7HIvybT6CeTw==
Date: Mon, 14 Dec 2026 00:32:09 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Chunfeng Yun <chunfeng.yun@mediatek.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, David Lechner
 <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy
 Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
 mfd@lists.linux.dev, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 06/12] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <20261214003209.09a93a98@jic23-hlaptop>
In-Reply-To: <20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
	<20261213-aries-mt6375-v2-6-622da5156ad6@yahoo.com>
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 22:20:57 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> Add a driver for the ADC of the MediaTek MT6375 SubPMIC, which measures
> the charger input, battery and system voltages, the input and battery
> currents, the USB Type-C pin voltages, the battery NTC and the die
> temperature.
> 
> The scales are the ones of the MediaTek downstream driver.

Ideally have a Link tag for that downstream driver source if it
is somewhere you an point at.

> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Just a few comments. In general this seems to be in a good state.

> diff --git a/drivers/iio/adc/mt6375-adc.c b/drivers/iio/adc/mt6375-adc.c
> new file mode 100644
> index 000000000000..732a75518998
> --- /dev/null
> +++ b/drivers/iio/adc/mt6375-adc.c
> @@ -0,0 +1,313 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * MediaTek MT6375 SubPMIC ADC (charger side: VBUS, VBAT, VSYS, IBUS, IBAT,
> + * Type-C pins, die temperature), battery thermistor and reference voltages.
> + */
> +
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/cleanup.h>
> +#include <linux/delay.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/errno.h>
> +#include <linux/fwnode.h>
> +#include <linux/iio/iio.h>
> +#include <linux/mod_devicetable.h>

The platform_device header should contain includes that mean we don't
need this.  If we do there are more specific includes now and this
file is going away.

> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/regmap.h>
> +#include <linux/types.h>
> +#include <linux/units.h>

> +static int mt6375_adc_read_aux(struct mt6375_adc *adc, unsigned int addr,
> +			       unsigned int request, int *val)
> +{
> +	unsigned int msb;
> +	__le16 raw;
> +	int ret;
> +
> +	ret = regmap_write(adc->regmap, MT6375_REG_AUXADC_RQST0, request);
> +	if (ret)
> +		return ret;
> +
> +	fsleep(1000);
> +	ret = regmap_read_poll_timeout(adc->regmap, addr + 1,
> +				       msb, msb & MT6375_AUXADC_READY, 500, 11000);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_raw_read(adc->regmap, addr, &raw, sizeof(raw));
> +	if (ret)
> +		return ret;
> +
> +	*val = le16_to_cpu(raw) & MT6375_AUXADC_RAW_MASK;
> +	return IIO_VAL_INT;
> +}
> +
> +static int mt6375_adc_read_channel(struct mt6375_adc *adc, int chan, int *val)
> +{
> +	unsigned int addr, regval;
> +	__be16 be_val;
> +	int ret, err;
> +
> +	guard(mutex)(&adc->lock);
> +
> +	if (chan == MT6375_ADC_BATON)
Seems like a switch statement might be more natural way of expressing
the various paths in here.

> +		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_BATON,
> +					   MT6375_BATON_REQUEST, val);
> +
> +	if (chan == MT6375_ADC_BIF_VREF)
> +		return mt6375_adc_read_aux(adc, MT6375_REG_AUXADC_VREF,
> +					   MT6375_VREF_REQUEST, val);
> +
> +	if (chan == MT6375_ADC_VBATMON) {
> +		/* The battery voltage monitor runs on its own, not one-shot */
> +		ret = regmap_set_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				      MT6375_VBATMON_EN_MASK);
> +		if (ret)
> +			return ret;
> +		fsleep(2 * MT6375_ADC_CONV_US);
> +		ret = regmap_raw_read(adc->regmap, MT6375_REG_ADC_MONRPTH,
> +				      &be_val, sizeof(be_val));
> +		err = regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +					MT6375_VBATMON_EN_MASK);
> +		if (ret || err)
> +			return ret ?: err;
> +	} else {
> +		ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG3,
> +					 MT6375_ONESHOT_MASK,
> +					 FIELD_PREP(MT6375_ONESHOT_MASK, chan));
> +		if (ret)
> +			return ret;
> +		fsleep(MT6375_ADC_CONV_US);
> +
> +		ret = regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3,
> +					       regval,
> +					       !(regval & MT6375_ONESHOT_MASK),
> +					       MT6375_ADC_POLL_US,
> +					       MT6375_ADC_TIMEOUT_US);
> +		if (ret)
> +			return ret;
> +
> +		addr = MT6375_REG_ADC_CH1RPTH + (chan - 1) * 2;
> +		ret = regmap_raw_read(adc->regmap, addr, &be_val, sizeof(be_val));
> +		if (ret)
> +			return ret;
> +	}
> +
> +	*val = be16_to_cpu(be_val);
> +	return IIO_VAL_INT;
> +}


> +
> +static void mt6375_adc_disable(void *data)
> +{
> +	struct mt6375_adc *adc = data;
> +
> +	regmap_clear_bits(adc->regmap, MT6375_REG_ADC_CFG1, MT6375_ADCEN_MASK);
> +}
> +
> +static int mt6375_adc_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct iio_dev *indio_dev;
> +	struct mt6375_adc *adc;
> +	int ret;
> +
> +	indio_dev = devm_iio_device_alloc(dev, sizeof(*adc));
> +	if (!indio_dev)
> +		return -ENOMEM;
> +
> +	adc = iio_priv(indio_dev);
> +	adc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!adc->regmap)
> +		return dev_err_probe(dev, -ENODEV, "No parent regmap\n");
> +
> +	ret = devm_mutex_init(dev, &adc->lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Enable the ADC with only one-shot conversions */
> +	ret = regmap_update_bits(adc->regmap, MT6375_REG_ADC_CFG1,
> +				 MT6375_ADCEN_MASK | MT6375_ZCVEN_MASK |
> +				 MT6375_VBATMON_EN_MASK, MT6375_ADCEN_MASK);
> +	if (ret)
> +		return ret;
> +
> +	ret = regmap_raw_write(adc->regmap, MT6375_REG_ADC_CHEN,
> +			       &(__le16){ 0 }, sizeof(__le16));
> +	if (ret)
> +		return ret;
> +
> +	ret = devm_add_action_or_reset(dev, mt6375_adc_disable, adc);
This only seems to undo the effect of the first of the two calls above.
Would it make more sense a few lines up, so immediately after that?

> +	if (ret)
> +		return ret;
> +
> +	indio_dev->name = "mt6375-adc";
> +	indio_dev->info = &mt6375_adc_info;
> +	indio_dev->modes = INDIO_DIRECT_MODE;
> +	indio_dev->channels = mt6375_adc_channels;
> +	indio_dev->num_channels = ARRAY_SIZE(mt6375_adc_channels);
> +
> +	return devm_iio_device_register(dev, indio_dev);
> +}



