Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41B4606A31D
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kIuE8r9;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b5wrzLvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+2PWxnav/dQWEIM2GaGMtF2LlypG1GI8oERZ27rV+D0=; b=2kIuE8r9sWyhlLMSvITOrB3NDD
	VTqb4/y7B+rYOTJHVfmIBdHOAdnbWh8QlzJ/s4c9PTNYG7+ndPsKxDsctccPCk1boY1LWjvT5UbUg
	o6wogQHIQXTYjZRwKnHBr+K7tvDDlV+ja9Uzr0mZdEqkuuwTl9ip20FZ8bpqaxNjAlcnDmW48dHsw
	gNtqRdejJ0Fu88wApXLerh2Xc1QUKBrKBjk1xmqh2s1cOjbGcjG807yb3Pw+vy0QA/2vlRFo0HqTe
	BwCvlacGppKxfbQUWvk/wljv6NC+Sf+69uzPEabe1YBbwSSq6K40yE4fejb79pGcqkOk1wwEtpUgy
	kkj05Q4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckQj-000000055cq-2Tss;
	Sun, 13 Dec 2026 14:20:01 +0000
Received: from mgamail.intel.com ([192.198.163.9])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckQg-000000055bo-0VmW;
	Sun, 13 Dec 2026 14:19:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171598; x=1828707598;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+2PWxnav/dQWEIM2GaGMtF2LlypG1GI8oERZ27rV+D0=;
  b=b5wrzLvy3qVB1Hay4blDuEaVCG3CEzVnP/eBC1AFFr0rHazS7jQWnuTW
   7ZZQDXVAWJnvUZp67k/+0byakEBdqJt8WGRz+i/tSL2x6jgULTs/wzZBZ
   dBbskF1t0TRQkV397kE3W/+NHbT7LtXFaGG+CRNEAlvgRbw8vmdXXi25F
   DNBJ3ZFAijPZC2GMpeVM8OhFOBKZrMVf0GtXZeC2OmGDBrX3zbO9PWln/
   kIr9TXXM/r77qGX2/2rbAZB5trhyrJYcWYnmcnvAAUGZQ+cXvSIkR4l83
   /DsgTClsruB4cxDQvkvN99uhSJmivYi2cclOqpTJIV07nzu5K+uz2EkCk
   g==;
X-CSE-ConnectionGUID: 4D9L/JSmTqi8CK7jnwPeRg==
X-CSE-MsgGUID: 644Pgu4qTR6Qh6pPnmXIww==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6082093"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6082093"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:19:58 -0800
X-CSE-ConnectionGUID: ySoYUbdXSZ6XJcCBfk+waA==
X-CSE-MsgGUID: alDmvxj+TMW81JW1TrIZug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16133291"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:19:50 -0800
Date: Sun, 13 Dec 2026 16:19:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 06/11] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <ax6phPVExzLUwas0@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_061958_176527_776E1983 
X-CRM114-Status: GOOD (  22.42  )
X-Spam-Score: -5.7 (-----)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 02:04:29PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> Add a driver for the ADC of the MediaTek MT6375 SubPMIC, which measures
> the charger input, battery and system voltages, the input and battery
> currents, the USB Type-C pin voltages, the battery NTC and the die
> temperature.
> 
> The scales are the ones of the MediaTek downstream driver.

...

> +config MEDIATEK_MT6375_ADC
> +	tristate "MediaTek MT6375 ADC"

Make this text be closer to the top comment below, id est

	tristate "MediaTek MT6375 SubPMIC ADC"

> +	depends on MFD_MT6375
> +	help
> +	  Say Y or M here to support the ADC of the MediaTek MT6375 SubPMIC,
> +	  which measures the charger input, battery and system voltages, the
> +	  input and battery currents, the USB Type-C pin voltages and the
> +	  battery and die temperatures.

...

> +#include <linux/bits.h>
> +#include <linux/delay.h>
> +#include <linux/iio/iio.h>
> +#include <linux/module.h>
> +#include <linux/mutex.h>
> +#include <linux/platform_device.h>
> +#include <linux/property.h>
> +#include <linux/regmap.h>

Follow IWYU principle, for example, cleanup.h and asm/byteorder.h are missing.
There are more.

...

> +static int mt6375_adc_read_raw(struct iio_dev *indio_dev,
> +			       struct iio_chan_spec const *chan,
> +			       int *val, int *val2, long mask)
> +{
> +	struct mt6375_adc *adc = iio_priv(indio_dev);
> +
> +	switch (mask) {
> +	case IIO_CHAN_INFO_RAW:
> +		return mt6375_adc_read_channel(adc, chan->channel, val);
> +	case IIO_CHAN_INFO_SCALE:
> +		/* IIO wants mV / mA (and milli degrees C) */
> +		if (chan->type == IIO_TEMP) {
> +			*val = 1000;

MILLI from units.h?

> +			return IIO_VAL_INT;
> +		}
> +		if (chan->channel == MT6375_ADC_BATON ||
> +		    chan->channel == MT6375_ADC_BIF_VREF) {
> +			*val = 2760;
> +			*val2 = BIT(12);
> +			return IIO_VAL_FRACTIONAL;
> +		}
> +		*val = mt6375_adc_scale(chan->channel);
> +		*val2 = 1000;

Ditto.

> +		return IIO_VAL_FRACTIONAL;
> +	case IIO_CHAN_INFO_OFFSET:
> +		*val = -56;	/* die temperature: raw - 56 = degrees C */
> +		return IIO_VAL_INT;
> +	}
> +
> +	return -EINVAL;
> +}

...

> +static int mt6375_adc_xlate(struct iio_dev *indio_dev,
> +			    const struct fwnode_reference_args *iiospec)
> +{
> +	unsigned int i;

This is local to the loop.

> +	if (!iiospec->nargs)
> +		return 0;
> +
> +	for (i = 0; i < indio_dev->num_channels; i++)
> +		if (indio_dev->channels[i].channel == iiospec->args[0])
> +			return i;
> +
> +	return -EINVAL;
> +}

...

> +#define MT6375_ADC_CHAN(_idx, _type, _extra) {			\
> +	.type = _type,						\
> +	.channel = MT6375_ADC_##_idx,				\
> +	.datasheet_name = #_idx,				\
> +	.indexed = 1,						\

> +	.info_mask_separate = BIT(IIO_CHAN_INFO_RAW) |		\
> +			      BIT(IIO_CHAN_INFO_SCALE) | (_extra),	\

Better to format in this way:

	.info_mask_separate = (_extra) |			\
		BIT(IIO_CHAN_INFO_SCALE) |			\
		BIT(IIO_CHAN_INFO_RAW),				\

> +}

-- 
With Best Regards,
Andy Shevchenko



