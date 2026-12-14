Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9AA606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ScibwAc5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=InnaxQNc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dsIpqg8ZcfX+s+6hS3tK1C9N7pOLe3leYTMa8KIqhLo=; b=ScibwAc5dEZ3Tx
	zckYkQlzaOIzgBxq/l1u7NZWKiXXVyAEpoKNkK2CTV9B4OesMgK7ARz8BrOh1THRmVB1GSLS13e/+
	A6a17SxSk/QLD1QT7DsfLoYkY3w0rmKkismd6gCY/PYDXTxMVlXvP6m59ZJwFYwthfAiJ/MPnACmw
	UvlvNYneEktGzDM6YOHBkpgZIv9/J6oI6SAtIdYvZnG/maXywzG9vLz3zLWC7eImUWTF7lTsDH6Ml
	sf061ENIFLpWEH+4bNbwL2kklWxXhgTS90QQI0GcTVuJPNRnxC/C7bnP4bcv9cUro2xwmjehNYzRW
	coE9dyfkIklQI18E69qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctha-00000005tWC-0yWJ;
	Mon, 14 Dec 2026 00:14:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcthY-00000005tVp-26kq;
	Mon, 14 Dec 2026 00:14:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8DC6D60D12;
	Mon, 14 Dec 2026 00:13:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474F61F00936;
	Mon, 14 Dec 2026 00:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797207239;
	bh=dsIpqg8ZcfX+s+6hS3tK1C9N7pOLe3leYTMa8KIqhLo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=InnaxQNccoKWVf++kgQbsW47p+Bd0qUkZmZZv3G64ujrLb4rO+KL6WI3GMrOJ2NpM
	 g7Nwe7Q2+lEeBtD35KXfmMHftVVBSPgKE3fWNFrGKzTdhQcPa574BUDauUOJhwt3ND
	 ep6VMqDKoxNEh31CAF/o1Z65/GW1nK4jETgDd55DwILxxktnQj2psVmr9c+zE5Rrq6
	 JL1E6TymUVJgYW5gbYeLzeMLbzog6+WzqVAgh5i5EOoFXD/hqvsihCjW+bmnNFsY/e
	 pHG68+Nv7rJsrP5SJ3jSROqT5DiwEg5Nf5QqmqURn5B87B6boorxQ0z9uxdslanYbC
	 VyuNQrdAYQZpA==
Date: Mon, 14 Dec 2026 00:13:48 +0000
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
Subject: Re: [PATCH v2 3/5] iio: adc: mt6359-auxadc: Fix the MT6363 and
 MT6373 VIN result register
Message-ID: <20261214001348.7b8e2af7@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-3-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
	<20261213-aries-auxadc-fixes-v2-3-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:45 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The result of the VIN channels is in ADC12, at 0x10d2, that is 37
> registers past ADC0, not 45.
> 
> Fixes: d6f49313272b ("iio: adc: mt6359: Add support for MediaTek MT6363 PMIC AUXADC")
> Fixes: 1a4deda6c68f ("iio: adc: mt6359: Add support for MediaTek MT6373 PMIC AUXADC")
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/iio/adc/mt6359-auxadc.c | 25 +++++++++++++------------
>  1 file changed, 13 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/iio/adc/mt6359-auxadc.c b/drivers/iio/adc/mt6359-auxadc.c
> index d15f78d7645f..d384615b6077 100644
> --- a/drivers/iio/adc/mt6359-auxadc.c
> +++ b/drivers/iio/adc/mt6359-auxadc.c
> @@ -51,6 +51,7 @@
>    #define MT6363_PULLUP_RES_100K	0
>    #define MT6363_PULLUP_RES_30K		1
>    #define MT6363_PULLUP_RES_OPEN	3
> +#define MT6363_VIN_ADC_OFFSET		37	/* ADC12 low byte at 0x10d2 */

Can we add defines for the registers in question then compute this from
the difference of the two register values?

>  
>  enum mtk_pmic_auxadc_regs {
>  	PMIC_AUXADC_ADC0,
> @@ -360,13 +361,13 @@ static const struct iio_chan_spec mt6363_auxadc_channels[] = {
>  	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_VOLTAGE),
>  
>  	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
> -	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, 45, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in6_v, VIN6, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in7_v, VIN7, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
>  };
>  
>  static const struct mtk_pmic_auxadc_chan mt6363_auxadc_ch_desc[] = {
> @@ -420,11 +421,11 @@ static const struct iio_chan_spec mt6373_auxadc_channels[] = {
>  	MTK_PMIC_IIO_CHAN(MT6363, vgpu_temp, VGPU_TEMP, 40, 12, IIO_TEMP),
>  
>  	/* For VIN, ADC12 holds the result depending on which GPIO was activated */
> -	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, 45, 15, IIO_VOLTAGE),
> -	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, 45, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in1_v, VIN1, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in2_v, VIN2, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in3_v, VIN3, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in4_v, VIN4, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
> +	MTK_PMIC_IIO_CHAN(MT6363, in5_v, VIN5, MT6363_VIN_ADC_OFFSET, 15, IIO_VOLTAGE),
>  };
>  
>  static const struct mtk_pmic_auxadc_chan mt6373_auxadc_ch_desc[] = {
> 


