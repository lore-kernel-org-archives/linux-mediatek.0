Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A9C606A330
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 00:02:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RxQjqhOS;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YU7spOrG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LZGcgMzsmq4zpvJyIuNiBFqxuDK/U5H0T61Oc/Lb3mk=; b=RxQjqhOS6gXDfR
	dTRCq/VOJqs3LeQeQ6fqo897G9T2y+TXDdzQ7n/0vd15hvenIeo7xxxEPCh5FD2StoygQo4bRnhfy
	Lpmdh3jcCnMujE0x0ZrqMgVuBLIMasVmWM3RhPvRSXsO3+27mdz6tEVshm7V9CpZUdSXdccFpedTD
	lFAHUAe6MU9+r8DuUnbpY4ZQHzk5cr7c7/MVzcGyTKnm9t4MYHUF5Or7rdh5GeSG1QSKwHb7j/kd7
	OIeSEjRSdlxLfwOAq3KLn9SOeABz7EtUvSVj0ywENtyA7JZIZP8VsQ5maJh16OvJdbgUxexHUcP8j
	BqMKCPYON2zX8iZ3zmqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctWn-00000005t3i-3vVq;
	Mon, 14 Dec 2026 00:02:53 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xctWm-00000005t3V-186c;
	Mon, 14 Dec 2026 00:02:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BAB784224C;
	Mon, 14 Dec 2026 00:02:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 196271F00936;
	Mon, 14 Dec 2026 00:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206571;
	bh=LZGcgMzsmq4zpvJyIuNiBFqxuDK/U5H0T61Oc/Lb3mk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YU7spOrG/2es19AbgRIWBmP403PDfSjPSA/872IlsxBLl3LpNEBUzERZctnUHGh/P
	 I1IaYoCXzEsT/Vn11SQuvkyfO9Kx1EJpC1AJs51t0Q1tEyygWEQ/lrXyb0zf2vE4CC
	 eLFUwEVcUhGe9mPWUZL+jzPh8i/CgpydRALMSr6cd6xliYnOoWUnpj+Jt5LRfbhKBT
	 O5XCws4pPK4o9JU2eSHO2BpBDQQmR+xKrs6qUP/Vek8/+KmQWFzPU3odR5BZaA6d4V
	 2uQR4A0kXYqaUl3mVteL65IwzfV8U/T0F6qv0Wi+xDMvazeuTAPJuq1WxAUxE495sW
	 2Sb9hlG/YUJEg==
Date: Mon, 14 Dec 2026 00:02:44 +0000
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
Subject: Re: [PATCH v2 0/5] iio: adc: mt6359-auxadc: VIN, temperature and
 descriptor fixes
Message-ID: <20261214000244.6d92a802@jic23-hlaptop>
In-Reply-To: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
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

On Sun, 13 Dec 2026 22:20:42 +0530
Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:

> Fixes for the MT6357, MT6363 and MT6373 AUXADC support, found while
> reading the board NTCs of the OnePlus Pad (MediaTek MT6983):
> - the MT6357 dcxo_v channel has no descriptor, so reading it writes to
>   register index 0 and a scale read divides by zero;
> - the VIN input select register is missing from the MT6363 and MT6373
>   register tables, so reading a VIN channel indexes past them;
> - the VIN result is read from the wrong register;
> - the MT6373 buck temperatures are read at the MT6363 offsets;
> - the VIN pull-up stays connected when a conversion fails.
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
Hi Venkat,

Enthusiasm is good but please slow down.  Depending on complexity
of the set, convention is to only post a second version after at
least 48 hours for simple stuff, and a week for more complex.

That lets you gather multiple reviews and handle them all at once
(along with sashiko feedback).

Jonathan

> Changes in v2:
> - New patch 1/5: reject channels without a descriptor (Sashiko).
> - 2/5: the commit message describes the out of bounds read (Sashiko).
> - 5/5: keep the pull-up result in its own variable instead of reusing
>   adc_stop_err, and check the conversion error first, then the pull-up
>   one, after the block (Andy). Add a Fixes tag.
> - Link to v1: https://patch.msgid.link/20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com
> 
> ---
> Venkat Yadlapati (5):
>       iio: adc: mt6359-auxadc: Reject channels without a descriptor
>       iio: adc: mt6359-auxadc: Fix the MT6363 VIN input select register
>       iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN result register
>       iio: adc: mt6359-auxadc: Fix the MT6373 buck temperature registers
>       iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on errors
> 
>  drivers/iio/adc/mt6359-auxadc.c | 55 ++++++++++++++++++++++-------------------
>  1 file changed, 30 insertions(+), 25 deletions(-)
> ---
> base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
> change-id: 20261213-aries-auxadc-fixes-dfeacd5486d3
> 
> Best regards,
> --  
> Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> 


