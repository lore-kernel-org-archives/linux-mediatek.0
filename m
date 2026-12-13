Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FAB606A329
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 14:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CV9y7/yg;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCrgJs12
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pNE+zJ02dQCi3AuPqK0JwtWPs1dsjUzwHV55Ta/0Em4=; b=CV9y7/yg8MTeDp0A7jJCLf1yHY
	fPgbARcbu7J+D0cQF4QA3KC7pOZEmMNHR8vSsEn+/klgCmfTewiiV/Xl6bpn1/AYz0uwiigw3PDcf
	kS+DI9bPZeFhDI8ClM7Ye4rTPpswE1A28VKgBCAGOYaZLcQkRG/VLfL/+AfH8LBZ7mbyqLtMSsttg
	77ffOaga3HSf/Sx9x0ewJljwX9zB3aNCuYIKcjTpzLAHxdTD4ALggs2h/mDAStJ3MUOc2Yzc0FaIR
	Yez4kHUJavzk/iaZ8uTAdzD8ZSxp4GJgCIpZ/cieA3LfkA+1THfOCVTtQX46R9x1WZznOKmPpXeX9
	+9IT6UNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckUT-000000056Fp-14hT;
	Sun, 13 Dec 2026 14:23:53 +0000
Received: from mgamail.intel.com ([192.198.163.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xckUP-000000056Ey-18yg;
	Sun, 13 Dec 2026 14:23:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171829; x=1828707829;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=eeZs9KcGu/aaRxSm/HQXiC1qe6aP+r0cDbt4lZcS/8I=;
  b=ZCrgJs125QuN/t9y7NSMiZid2NLRdh75ewQcingnqCFD/FHcTy9QRFUd
   kc7b/KYTquyhbpPfY95JziFzJy4Uds9F8am+XuJBFjaFSYofpYxt3OWe/
   2YMjEWl5y/JnGEqXsnoNbvjrVsDVKdfNReVnWQHvnFYRaMXyk8PpcpfQq
   cDgHpfyOp8WKXjLANJBSP1HaHBu1il8G25l5IDPP00TGDRmWCkLp6sqCw
   zjmVABOxW3tZbZYD4aVoYUtokyiuC51VFYwt+YJvOM1g+kqpRGNDRn2vD
   pC+VVE6unnsOveVR/+r+Tp4cQxry39W/O0jLqGRCq88tqyI+bO3xOdEjT
   Q==;
X-CSE-ConnectionGUID: 0EBlzv1SQbm8MDEiewZZgA==
X-CSE-MsgGUID: H2ffLj4vTuWQRo98D4wX9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="957544"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="957544"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:23:49 -0800
X-CSE-ConnectionGUID: lnszJY4NQFix2AtZM7NT3g==
X-CSE-MsgGUID: zxYM8+fvQV6aIBhrw2nXjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16156963"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:23:45 -0800
Date: Sun, 13 Dec 2026 16:23:43 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 4/4] iio: adc: mt6359-auxadc: Disconnect the VIN pull-up
 on errors
Message-ID: <ax6qb45f0mSLkqOq@ashevche-desk.local>
References: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
 <20261213-aries-auxadc-fixes-v1-4-36cddec191d3@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-auxadc-fixes-v1-4-36cddec191d3@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_062349_331028_DE480EEF 
X-CRM114-Status: GOOD (  13.97  )
X-Spam-Score: -3.4 (---)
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

On Sun, Dec 13, 2026 at 02:03:00PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

...

> -	/* If any sampling error occurred, the retrieved value is invalid */
> -	if (ret)
> -		return ret;
> -
> -	/* ...and deactivate the ADC GPIO if previously done */
> +	/* Disconnect the pull-up even if the ADC did not complete. */
>  	if (desc->ext_sel_idx >= 0) {
>  		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
>  
> -		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> -					 MT6363_EXT_PURES_MASK, ext_sel);
> -		if (ret)
> -			return ret;
> +		adc_stop_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						  MT6363_EXT_PURES_MASK, ext_sel);
> +		if (adc_stop_err)

> +			return ret ?: adc_stop_err;

You don't need ternary, right?

>  	}
>  
> +	if (ret)
> +		return ret;

-- 
With Best Regards,
Andy Shevchenko



