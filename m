Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61713606A32C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eq//tNTH;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mALlSU6T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3QjokmJGYzBClkH/JPSF2ZWFPT4vhxwOR5rstZEIWk0=; b=eq//tNTH01vC3+frqrV4c1cNoD
	ctxt2ygbwhfq0U46jIaFwK72FLdR3sxMKU9A/NoJCPLve143wHfO3g6sP7QrKIeFK/lXqcVSJ73Hq
	+whxtWltYZ3l6+QAgXAAXIswGqzmPVDTB9dJUR5mrmSUawB+n+j+V9d1G6zSEfv7sAPpDt1CtKZOA
	v8dj5IiVG5Tl/vcgU3/INjm6JJzdz8//3CO13bbVR4igqBs8T20NMG8yVFsp8SWRMUg0gLVPGtTeE
	yVcjuWTTEoHuSVKQkWLqmjrDF2c9t4OGyGZFNAxeY/arU747X4ZrCAtHwTbBH3KyrgzqGiLP92LhA
	SYOuQ7cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckJn-000000054es-0Udc;
	Sun, 13 Dec 2026 14:12:51 +0000
Received: from mgamail.intel.com ([198.175.65.15])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckJk-000000054e5-3PER;
	Sun, 13 Dec 2026 14:12:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171169; x=1828707169;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=3QjokmJGYzBClkH/JPSF2ZWFPT4vhxwOR5rstZEIWk0=;
  b=mALlSU6TarNDnWxTqEiYGAAQtgwRG/m15oLrAO9HbmyNRzd+R+PUE9hT
   v5IPDdsLiYwj4hGXBxOhXMujPIvExk8CeRYAYkfRPMprSzzw7ksD49kNW
   GOTZUWDcP/VCI67pNi4bKamljhk4CYDfizXOpogmM++aMc+QlmtaMc0y7
   Zalm012PBv38qrKP/YwLJnn2muW1liSySjwGk6exWzo1f5KT67zjJEOZQ
   2LzRcymE45Ug/weTrSWSilyy1/2NIlE1aMvFDlkP/QAbQmNCD1AVXukeI
   XzsWBsSTUgKgCuD4CgfXFnUNeBpswJR/sQ+vvpeHpnCcIeQlzeneNcZJc
   w==;
X-CSE-ConnectionGUID: y9FZKqSYQIiVsaUHd21BrA==
X-CSE-MsgGUID: nHs1GpYoQquU+B9FVzGhhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6218612"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6218612"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:12:48 -0800
X-CSE-ConnectionGUID: 1XMdm4EuR3u4kOvSF8rHHg==
X-CSE-MsgGUID: WBebZDAzR++VFbkzoSjhHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16271649"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:12:41 -0800
Date: Sun, 13 Dec 2026 16:12:39 +0200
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
Subject: Re: [PATCH 05/11] mfd: Add MediaTek MT6375 SubPMIC
Message-ID: <ax6n1xr5QT8N3IYC@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v1-5-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_061248_921303_7E195C7A 
X-CRM114-Status: GOOD (  22.61  )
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

On Sun, Dec 13, 2026 at 02:04:28PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> The MediaTek MT6375 SubPMIC answers on six I2C addresses, one per
> register bank. Register addresses are 16 bit for its function drivers:
> the high byte selects the bank and the low byte the register in it, and
> bank 0xf2 is the second page of the Type-C controller registers, which
> take a 16 bit address on the Type-C client.
> 
> Add the core driver, which provides that regmap, and the interrupt
> controller for the charger, ADC and Type-C interrupts, and registers the
> ADC, charger, fuel gauge and Type-C functions.

...

> +config MFD_MT6375
> +	tristate "MediaTek MT6375 SubPMIC"
> +	select MFD_CORE
> +	select REGMAP
> +	select REGMAP_IRQ
> +	depends on I2C && OF

Is OF used anyhow? Then why not in conjunction with COMPILE_TEST?

> +	help
> +	  Say Y or M here to support the MediaTek MT6375 SubPMIC, an I2C power
> +	  management IC with a battery charger, a fuel gauge, a USB Type-C
> +	  port controller and an ADC. This driver provides the register
> +	  access and the interrupt controller shared by its function drivers.

...

> +#include <linux/bitfield.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/module.h>

> +#include <linux/of.h>

Not used?

> +#include <linux/regmap.h>

The above doesn't follow IWYU principle. The code uses bits.g

...

> +enum {
> +	MT6375_BANK_TCPC,
> +	MT6375_BANK_PMU,
> +	MT6375_BANK_BM,
> +	MT6375_BANK_HK1,
> +	MT6375_BANK_HK2,
> +	MT6375_BANK_TM,

> +	MT6375_NUM_BANKS,

No trailing comma for a terminator.

> +};

...

> +static int mt6375_regmap_read(void *context, const void *reg_buf,
> +			      size_t reg_size, void *val_buf, size_t val_size)

Wrap logically

static int mt6375_regmap_read(void *context, const void *reg_buf, size_t reg_size,
			      void *val_buf, size_t val_size)

> +{
> +	struct mt6375_info *info = context;
> +	const u8 *reg = reg_buf;
> +	struct i2c_client *client = mt6375_bank_client(info, reg[0]);

Split assignment. This type is hard to maintain. Always split assignments that
are validated later on.

> +	struct i2c_msg msgs[2];

Reversed xmas tree order?

> +	int ret;
> +
> +	if (!client)
> +		return -EINVAL;
> +
> +	if (reg[0] != MT6375_BANK_TCPC_RT2) {
> +		ret = i2c_smbus_read_i2c_block_data(client, reg[1], val_size,
> +						    val_buf);

Make it a single line, it's fine.

> +		if (ret < 0)
> +			return ret;
> +		return ret == val_size ? 0 : -EIO;

Unroll this ternary.

> +	}
> +
> +	/* The second Type-C page takes the full 16 bit address */
> +	msgs[0].addr = client->addr;
> +	msgs[0].flags = 0;
> +	msgs[0].len = 2;
> +	msgs[0].buf = (u8 *)reg;
> +	msgs[1].addr = client->addr;
> +	msgs[1].flags = I2C_M_RD;
> +	msgs[1].len = val_size;
> +	msgs[1].buf = val_buf;
> +
> +	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
> +	if (ret < 0)
> +		return ret;
> +	return ret == ARRAY_SIZE(msgs) ? 0 : -EIO;

Ditto.

> +}

...

> +static int mt6375_regmap_write(void *context, const void *data, size_t count)

Same comments as per above.

...

> +static const struct regmap_config mt6375_regmap_config = {
> +	.reg_bits = 16,
> +	.val_bits = 8,
> +	.reg_format_endian = REGMAP_ENDIAN_BIG,
> +	.max_register = MT6375_REG_MAX,

No cache? Why?

> +};

-- 
With Best Regards,
Andy Shevchenko



