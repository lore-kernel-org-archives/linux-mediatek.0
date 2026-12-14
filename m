Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14101606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y0cQQMiM;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QqTzCE62
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qZjiG91qRyYftcxQxZKKvDgBSzC1s3cOGaLET8Cqhg4=; b=Y0cQQMiM5FBXTM
	AEIgOGh7b6Rhf2nBeaZoSBg3Y7mzkVoCPS9iGlSL++mBVUotDsj91EMVOo9Az2NG6AnrQa2h2Zi5h
	vcMXbZABZMTzATiELjTlXD0nP5tujqsTl0vtNc0uuGD6zZD+UD1Igd9vR2XiQ94ZPMzJlvxARmN/b
	VnmujCjdm7JTAuzKMiREp3Sv6D8dcruoQTl4rg4x7e1YBl1Pgm4IddMah3X1FrsCRx+MRbY3LXLnw
	B+YJsm89u+tJUDL0sVRf+M7IXM/h6nPmdTI1RFzuSUEsWUQisY8EJvKKP50B3GBTYUIMO8fEYdv4R
	rjhYK5JxDTrjX3kx2P4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctcK-00000005tOs-2Vil;
	Mon, 14 Dec 2026 00:08:36 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctcJ-00000005tOZ-0Xjm;
	Mon, 14 Dec 2026 00:08:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A355A60AB0;
	Mon, 14 Dec 2026 00:08:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C9821F00936;
	Mon, 14 Dec 2026 00:08:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206913;
	bh=qZjiG91qRyYftcxQxZKKvDgBSzC1s3cOGaLET8Cqhg4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QqTzCE62AS7ydYv3Pwzm4ebSaMg5+zroG8vwd4PDpoqRP9xPrjerLiBdMJXtCInhT
	 gbtSvrWg82mH837N8Uu+nUAyzdksJruRZt/NN6pSP/Wq2MZH4W8RffyJzAU4MHZ8G9
	 v0ATinJib95VrEYNdoq/IE3phC5Dm9ZKbvqoWIgCHBsZEofkDPiW5WjAfGNYLwO9L3
	 2TYE7REH+NPWe3Bzoli+N2gTb9aPfkut1ulTFIY67X5YzRLbNwEYe0bsh5F833Xo1V
	 5tGwUiLfD8qiXLhy4KlEeBEZz8k2s9vPCupVF1rdj/NtLm/+y1muyHrcvWWOCtm2O+
	 y+nJKkyi2I4rg==
Date: Mon, 14 Dec 2026 00:08:26 +0000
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
Subject: Re: [PATCH v2 1/5] iio: adc: mt6359-auxadc: Reject channels without
 a descriptor
Message-ID: <20261214000826.56a7b780@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-1-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-1-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:43 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The MT6357 channel table has a dcxo_v channel, but the descriptor table
> has no VDCXO entry; the MT6357 has no such ADC channel. The zeroed
> descriptor makes a raw read write the request bit to register index 0,
> which resets the AUXADC, and a scale read divide by zero.

ok. So issue is it's in the chan_spec array but not the match desc one.

> 
> The channel numbers are the DT ABI, so the channel can't be removed from
> the table. Reject reads of channels without a descriptor instead.

If the channel doesn't exist, add a quirk to stop it ever being registered.
Userspace and in kernel consumers should never be given the impression this
exists.

What goes wrong if you just remove the iio_chan_spec entry for it?
phandle lookup?  If you need to add a fwnode_xlate to fix that.


> 
> Fixes: 3587914bf61d ("iio: adc: Add support for MediaTek MT6357/8/9 Auxiliary ADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index 433af32a9381..180159f3ce52 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -768,6 +768,10 @@ static int mt6359_auxadc_read_raw(struct iio_dev *indio_dev,
>  	const struct mtk_pmic_auxadc_chan *desc = &cinfo->desc[chan->scan_index];
>  	int ret;
>  
> +	/* A channel the PMIC does not have */
> +	if (!desc->r_ratio.denominator)
> +		return -EOPNOTSUPP;
> +
>  	if (mask == IIO_CHAN_INFO_SCALE) {
>  		*val = desc->r_ratio.numerator * cinfo->vref_mV;
>  		*val2 = desc->r_ratio.denominator << chan->scan_type.realbits;
> 


