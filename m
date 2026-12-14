Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117A3606A330
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XcXmumYV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKk3k/ER
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JddzJahZsdbODNchQ2c0IOZKgG3BlUVqu2pWHoU9Pno=; b=XcXmumYVDSu0kl
	MdtNdNT/kTEyVRSCrNK7DQA+peiHO0hgOAGqO2WIkNOZaqtgEYSMAUGIVKxGUP4na9kYOdNC82GM+
	WYVo4gZi0pmTLKHYBAbjOlg/HCd9CFpQlbWdlaixq2YYPJBp0HJqQ21CAmyrkZx6CVSB6FRk1HzNX
	bumbis0uEOemaCNy7I/seXizbAO5gK9I3nuBo5sfXmDfa/DILr24bpasqThh9GXCKdxTjLU0BX+ZU
	Kls4qIPPXdKlpIAw8GQaUq1p67jNb9+rho0gEpHLUHNfsMavMv1DSeKih27Ar4iS2GYu0mk928oiN
	sannvnwfWhr2NH1S+8Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctlh-00000005tik-3Jpj;
	Mon, 14 Dec 2026 00:18:17 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctlg-00000005tiV-2n3A;
	Mon, 14 Dec 2026 00:18:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E26E43D0F;
	Mon, 14 Dec 2026 00:18:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42EEE1F00936;
	Mon, 14 Dec 2026 00:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207496;
	bh=JddzJahZsdbODNchQ2c0IOZKgG3BlUVqu2pWHoU9Pno=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=eKk3k/ERqpc1zORmPBthG/yqMGeGy0teFc1W+1lb8OEDnRqA9MLmFKl7T73C1C771
	 UdsnONwtgtWlnzXdnI6UQncGtHsNxxIPkf0XA0FwLJcDwavrNJHCkFnVHlxFbqqGft
	 GSoREPktXBxo3KxJ4MIV8B44Rrbr2BCBinCmj+VNeLNx1xiBjgrFuek5g29o3SBxaB
	 qFnXlskP52sfS8LlAczJ50xnGRn/7OcGdMckvbi/6rX6CGfhP1km7QPcWr0GTjM3E5
	 v+At+MtK+xZc70zIwKLh1nprK+5zPBLiBPSCahLDTuiF+FOstJvo7Iu2Kh2vzSYXNJ
	 b4vBbLXbNjPuQ==
Date: Mon, 14 Dec 2026 00:18:07 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Cc: venkat.yadlapati@yahoo.com, David Lechner <dlechner@baylibre.com>, Nuno
 =?UTF-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, "=?UTF-8?B?TsOtY29sYXM=?= F. R.
 A. Prado" <nfraprado@collabora.com>, linux-iio@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN
 pull-up on errors
Message-ID: <20261214001807.1fa42feb@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:47 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

Is this expected to occur remotely often? I.e. does it happen in practice or
is this a theoretical fix only?

> 
> Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 19 +++++++++----------
>  1 file changed, 9 insertions(+), 10 deletions(-)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index a0f02a1acf8e..2a86b91121bd 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -702,7 +702,7 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
>  	const struct mtk_pmic_auxadc_info *cinfo = adc_dev->chip_info;
>  	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
>  	struct regmap *regmap = adc_dev->regmap;
> -	int ret, adc_stop_err;
> +	int ret, adc_stop_err, pullup_err = 0;

Trivial style thing: Mixing declarations with assignments with ones that don't
assign all on one line is not that easy to read. I'd either use a new line
with just the pullup_err one or just set it below instead.

>  	u8 ext_sel;
>  	u32 val;
>  
> @@ -736,20 +736,19 @@ static int mt6359_auxadc_read_adc(struct mt6359_auxadc *adc_dev,
>  		adc_dev->timed_out = true;
>  	}
>  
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
> +		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						MT6363_EXT_PURES_MASK, ext_sel);
>  	}

>  
> +	if (ret)
> +		return ret;
> +	if (pullup_err)
> +		return pullup_err;
> +
>  	/* Everything went fine, give back the ADC reading */
>  	*out = val & GENMASK(chan->scan_type.realbits - 1, 0);
>  	return 0;
> 


