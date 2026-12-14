Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAFD606A33F
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 10:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xzOhctJc;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUk5Iox6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p4KPuI8xBKQkTGU8QOB1VHK5D96Kv5ffEoWXalptxVg=; b=xzOhctJcCkP/FmjKU9H9uFAbx2
	SukLb9sTk67ljnMsJbWi1Iw+tTg3Dlo32blxAbsqOYPkMFswrnqP0HlNNQH/42yKpN459qzfbfIuS
	2mYRzy1irZ5WT9feRCkr6HDZhMf610pvyhdcvxfvIWzHDnGdKJViXJLfggOGZ1XMX9J7yT9JVwh5+
	QDl3lNY0kcz1EXGEtIc5SjXS27zvfV5YkaV1tbJEtloPd2RVGrNQ77nO0yU0E0heNA+6EP+nvoQx3
	rkDcXvOhpgEYaEZr/OPJpjXhGa/1cLntZhysvL2PZDVMayxknz2bAkU8yEmeHwQxdTHDHNlt9cRRm
	reGpGj1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Xg-000000079Kc-3mft;
	Mon, 14 Dec 2026 10:44:28 +0000
Received: from mgamail.intel.com ([198.175.65.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd3Xe-000000079JU-0lMp;
	Mon, 14 Dec 2026 10:44:27 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245066; x=1828781066;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=p4KPuI8xBKQkTGU8QOB1VHK5D96Kv5ffEoWXalptxVg=;
  b=FUk5Iox61RU4kMaq/eqUSymKt3A7hgOVIuFTyR4+k0Xe363Jxksp9r/6
   ZEANOApCvsTS+9/s/v2obKBNPu3UQpYuvnI2M6CRdcdtn1zFU+qH4o8N7
   AiqnY641MTYBUsCXrBjEOFuijedswIsWkdA14QGjIHq+LP92cp/H9b/CR
   vYZvOX61C3aq/Cx3cQUeVSl7cdNF6G6sr2E+289931tu2buX1UuZZVmo9
   y+USFOJYlCLgQhXKEEVlIbhGGQjvMjFPjoonbMoBwSflJPkp7KxdAPdjh
   vQeagzO3iSsZ9EoODBo8MrDTR6TCvpS8fF7UMMk8PoL/K2LBpRmGEkCSj
   w==;
X-CSE-ConnectionGUID: KShaTfcMSJOzFpxBMwYv+Q==
X-CSE-MsgGUID: CpNltOnsTzypilx1V45W6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6179091"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6179091"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:44:25 -0800
X-CSE-ConnectionGUID: a8CQSxroQveT7nScxI9RVA==
X-CSE-MsgGUID: x+p1yGdJTI+lbEKojV+6dQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17060386"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:44:22 -0800
Date: Mon, 14 Dec 2026 12:44:19 +0200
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
Subject: Re: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN
 pull-up on errors
Message-ID: <ax_Ig2Hp0V7mCj9b@ashevche-desk.local>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
 <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_024426_265519_53BD47C3 
X-CRM114-Status: GOOD (  15.49  )
X-Spam-Score: -6.0 (------)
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

On Sun, Dec 13, 2026 at 10:20:47PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

...

> -	/* If any sampling error occurred, the retrieved value is invalid */

So, this comment is still valid even if you move the code down, right?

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
> +		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						MT6363_EXT_PURES_MASK, ext_sel);
>  	}
>  
> +	if (ret)
> +		return ret;

Now the below piece needs a comment as well. In particular, how, if ever, the
caller can distinguish error codes from above failure and pull-up restoration
failure? And how is it supposed to recover (if ever) from the ambiguous states?

> +	if (pullup_err)
> +		return pullup_err;

-- 
With Best Regards,
Andy Shevchenko



