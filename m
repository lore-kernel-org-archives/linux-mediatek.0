Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85879606A68A
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 10:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gCunC7hW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GMLbUt2s;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bT1jZMa9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=29Ziq0TfQ28iPaWJizRU3ZxUl9oJUZ3uwhMmg/yev4U=; b=gCunC7hWUbXiY7MdZLc9HycNMr
	2OMdQfeI5+ZGnfS+GjR2zJ1X0Q9goLWNDOzcJ4YkHQ07qJAxsUctulYPNmyCsHfr4dp+OixdvH3gB
	UtlUHOXgXVsRo01iOBwpY1X2LqqR1ZwduXvry92WuRkaRj0OWj+ggmDXubkhBg6tfom9G4HBw3Eo2
	EvB+0XdSeznh2WJPJsYT56ZrZ1lWd+uHGgN8POdfsSO9RkxmtnJ9re//k8fVET7avZDho8yZpq0Fx
	4EMo7EIwlI2knIjRWoFVOlO9N7PYBPEDSRibub8UFTEZ2QXn1bOJaskGpeJmxSMf5YkrqQ8FSwwfV
	hrl824zQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3bA-00000007Adi-00Y0;
	Mon, 14 Dec 2026 10:48:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3b7-00000007Acj-30hO;
	Mon, 14 Dec 2026 10:48:01 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=29Ziq0TfQ28iPaWJizRU3ZxUl9oJUZ3uwhMmg/yev4U=; b=GMLbUt2syDP6oOB6QPgUvKGnxK
	Gsozf8o4rLyjOZbFjX40Jx5f8VFXJwKlaQKSnGN1sr6M2Syyn34y9oK9mfJ03Z2Xnfiuq0YF0a6pl
	xAm5xUrDIGKVSXqaeAkWPbRuQOoc9GLk9szuqcJSoM/TB8Z7Pde24zSvPpRca3zQVF58gLgyB8IB7
	4rDvRVqGes0aaj3S7f4v2x/BAy6R5GET3ZGsz0k6yeFJOGlRQyyJR9I7R0KgJdYX7yI4t1vGQubiT
	Mgzo+D9n/S5J6LuNODMf0Q9Tnv8FgB8QZLi3fCwSucuQCyxncZgbmUwFvdLiyBpriqTPaCRQ4D8z3
	I6/t4H8Q==;
Received: from mgamail.intel.com ([198.175.65.15])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3b4-00000004Ye4-1j4I;
	Mon, 14 Dec 2026 10:48:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245278; x=1828781278;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=29Ziq0TfQ28iPaWJizRU3ZxUl9oJUZ3uwhMmg/yev4U=;
  b=bT1jZMa9/FsAy0R6OvNWIMWmEumTtX2qrjczYqJKvDGlHVBR7p9hTHd1
   e5qUkdjwEMPvAde3DEnxCIZF/dTuM7ERiVeENB82s92HZq085GfjJC9Lt
   pu7ZYGsju5QUlBjuRXT2UY3+uZDNhAeziaBqk+XZxcrvkMXQvWPfTnzdZ
   BVIVHyAIgZxS3AVLa3WaSiwXXEkTcZEw0jHqsTuOpIO2zoL3oD8KNoFkU
   jJ7s75ZV9lr/0ZXNvg5AVZlOKcPsJWTJ95TWtv6knogPoMlu4uVXBz36f
   /fqEEnNnKvRB2Ls0Tn/ZnbFekre7oHYs+K02dtr/PSUoMNAT1SIBVHHYn
   Q==;
X-CSE-ConnectionGUID: +AedQ15aSa+4eE1NJcvX1g==
X-CSE-MsgGUID: 1GSUAkIiTd2+tR6wMvxYDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6275651"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6275651"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:47:53 -0800
X-CSE-ConnectionGUID: WYhQkYvcR1Ch4SV6cephkA==
X-CSE-MsgGUID: 2eE02kCBQAOIYngzSgh1mQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16519812"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:47:47 -0800
Date: Mon, 14 Dec 2026 12:47:44 +0200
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
Subject: Re: [PATCH v2 00/12] Add the MediaTek MT6375 subPMIC
Message-ID: <ax_JUGQk1zLVn8lR@ashevche-desk.local>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_104758_635912_019073AC 
X-CRM114-Status: GOOD (  26.00  )
X-Spam-Score: -3.8 (---)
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:20:51PM +0530, Venkat Yadlapati via B4 Relay wrote:
> The MT6375 is the charger and USB Type-C companion PMIC of MediaTek
> MT6983 boards such as the OnePlus Pad: buck charger, fuel gauge, ADC and
> TCPC with BC1.2 detection. Add bindings and drivers for them, the BC1.2
> detection submode of the MediaTek XS-PHY that the TCPC uses, and let
> TCPM run BC1.2 detection through the port controller.
> 
> On the OnePlus Pad the TCPC sits on an I2C bus whose controller has a
> vbus-supply child property for the connector. It needs Roman's patch
> "i2c: mediatek: fix probe when vbus supply exists in subnode":
> https://lore.kernel.org/r/20261121-6768-i2c-v1-1-98d51691fd8d@protonmail.com
> 
> Tested on the OnePlus Pad: charging from a PC (SDP, 500 mA) and from a
> wall charger (DCP, 1.5 A), the battery level and status, OTG host and
> gadget mode.
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.

> ---
> Changes in v2:
> - mfd: drop the OF dependency, only the of_device_id table is needed;
>   mod_devicetable.h instead of of.h, and include what is used (Andy).

No, this is wrong. You are not supposed to include mod_devicetable.h.
The respective bus header should bring it to you.

> - mfd: terminator, wrapping and error message fixes in the read and
>   write paths, irq_base 0, interrupts acked before they are unmasked
>   (Andy, Sashiko).
> - mfd: no regmap cache, with a comment why: most registers the function
>   drivers use are volatile (Type-C alert and status, ADC results, gauge
>   counters, interrupt status), and the few control registers are rarely
>   written, so a cache would mostly be a long volatile list over the six
>   banks (Andy). I can switch to a maple cache with a volatile table if
>   that is preferred.

This is up to you and others, I'm fine with the comment.

> - adc: includes fixed (array_size.h, device.h, dev_printk.h, errno.h,
>   mod_devicetable.h, types.h; fwnode.h instead of the unused

See about mod_devicetable.h above.

>   property.h), MILLI, Kconfig text (Andy).
> - adc: the VBAT monitor is read through its own enable bit and report
>   register instead of a one-shot conversion, and timeouts are returned
>   for all other channels. The ignored timeout came from the downstream
>   driver, where it returned stale results after a real timeout (Andy).
> - charger: OTG boost and online state under a lock, limits from the
>   monitored battery at registration, AICR updates from TCPM (Sashiko).
> - gauge: battery data set before registration, optional shunt resistor
>   with a 1.0 default, thermistor properties renamed
>   mediatek,thermistor-*-ohms, status refreshed when the charger input
>   changes (Sashiko, testing).
> - tcpci: VBUS from the connector vbus-supply; the workaround for the I2C
>   controller taking that regulator is dropped in favour of Roman's I2C
>   fix (see the dependency above) (Roman).
> - tcpci: ALERT_MASK cleared until the interrupt is requested and on
>   remove (Sashiko).
> - tcpm: BC1.2 result applied once PD is done or found absent.
> - New 9/12: "phy: mediatek: xsphy: Add a BC1.2 detection submode",
>   moved here from the MT6983 USB series (Sashiko).

-- 
With Best Regards,
Andy Shevchenko



