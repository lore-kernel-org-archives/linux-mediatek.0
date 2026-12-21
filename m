Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1566B606A31A
	for <linux-mediatek@archiver.kernel.org>; Mon, 21 Dec 2026 20:18:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YoFsHzkx;
	dkim=pass (2048-bit key, unprotected) header.d=squebb.ca header.i=@squebb.ca header.a=rsa-sha256 header.s=fm2 header.b=EcyJgOi2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FLtvNcxx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=; b=YoFsHzkxibXXCB
	RloDwg3KTFa2HjC3gtXUWbs1dVXVNDLNZuAFgvzboD8nAW4l3PEWna3ZCX0zcUl61I0TzK50oEDks
	aFUaJ1YmY8/khLTv6lHduGO2jbRA4TIPxPNwYtZXrZTFcPkXejs4UEur8pO1rHcIh3bExk4YCNXMO
	6gNxFWbSI/Vg48SyTZI/bhP3xywfMxJFcwBR4fWsfxIhvAVUahKFejxrJNZJmUZo6kQcSqn1xXKT/
	c5pI5/fb0UfYU1gzEwh9RNbo9lliEIQVG/9Nd9rJ4G+dJGTFQdky4qrI/AOC692b2kF8Ze5kAoeh6
	H2IrhAPs80TUJMj6aPBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjq4-00000009Auv-2GEg;
	Mon, 21 Dec 2026 20:18:32 +0000
Received: from fout-b4-smtp.messagingengine.com ([202.12.124.147])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjq1-00000009Atw-2za9
	for linux-mediatek@lists.infradead.org;
	Mon, 21 Dec 2026 20:18:31 +0000
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfout.stl.internal (Postfix) with ESMTP id 34A431D001A8
	for <linux-mediatek@lists.infradead.org>; Mon, 21 Dec 2026 15:18:26 -0500 (EST)
Received: from stl-imap-02 ([10.204.2.93])
  by stl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 15:18:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squebb.ca; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797884306;
	 x=1797970706; bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=; b=
	EcyJgOi2XRt5zY+jIkDkrNxR6+zHdmAZifj7QbOVISz1BQjRKUVnVMqKebqbtUDK
	C8T1Mpbzg4spZZtsD6tDiEWcvOrIM9WW8S17EYN0h+JQLXyeh6C5sQ3Cdg98d/Hi
	Qn8pMCa/oeSL+vtdTVM5zes7AL7YpW876Pubh1gDSkWA2rrEdRKNRU94YZI4hW5b
	4QEHcWRNmXHarVNvWDphQ1Rub3HT9xiPF96p2ba9Ld4T9AehInnx96CazFbjDbjz
	4CtFRLjskJDBofG2fmYHA6zkNq7xP9F1Ft4jVGoZEY8c3DFDQ5aqEDSx9EyOmgii
	U7pOLPxFz0hWR6VTuGlHXQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797884306; x=
	1797970706; bh=u0xyRByOTlrUJCHKZ1g9Wb6r8zwFgLgkkjnA6qU98Bo=; b=F
	LtvNcxxI9G3EMjtSqx2/PpSzntum6GoxWvCVNLXEtV5XM3tv+mKhGF0Kvdm2jquS
	+LCnfNGWwn1HCCBldgSELHFsGWx/o2+POgjc+QqQ8XHgjyOSGQN4eAwO4PBNTnfu
	kFZzb4A4wcV97rmeFeAbc2Wbr7f3Kxpuoz0RE6bOWo822fo5Wu6PgWa++SL5SbUC
	4XL73XwZNd2fNdVlfcRsDfRQIACrjT4q/ULCU9tCnkABwYFLK5OpiE7QlYFzfbmE
	jtnrPgvhqvH20wIKgQl2eUYoKE22ocTQ0myQsaoTJtAA/CP9b15jDVcTBKdF57gJ
	t/oVdc/oyDpiraGDIQU1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=squebb.ca a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797884306; d=squebb.ca;
	mf=PG1wZWFyc29uQHNxdWViYi5jYT4=;
	rt=PGxpbnV4LW1lZGlhdGVrQGxpc3RzLmluZnJhZGVhZC5vcmc+;
	s=fm2:rsa-sha256:DEbKQWC1fISWflJIawO291xRwVw9q++kdCdgZjM/hnY5i0B
	VIs844R8eXkZjpwrFhWrcgRUGj+hfXzvmoRiF3xH+N7ePhQhj4QPt/9kQfA3fT/1
	n4hCmpV/bQ5xmMIYjG28hXCeDvIoWcpBYIs3HKZB+lwNBNF0zIj2MNBqc64tm+tK
	wijUmKgRs+Pyxf1w6UMSaxLqj75XglE1Uz6Ge+bpnQ77w7/xBuTp7X3m9byx4JcN
	PXi6Rrbhmkeb/VvkF3xsGpjP1cEiYY68rQlY6r41T6ZMDnKAPUTFl/KkzJLCXnNb
	5u18KLxuGf1JIZ30S82Aq30fKcqZA5z1BBDP31A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8gTZNPeW0k/UFBXHOEiLzcs67BCkXB/BUVd3cU7IngI=:ZO8/ECZ1OU80p/idUoWRobz6GJg5hJEvY5y8DdxGfOQ=;
X-ME-Sender: <xms:kYkpa6EW1VdnClO2OrhgHYMRlCkwDtWbUJ2163Xz0g0IAKoYm3ajGg>
    <xme:kYkpa2IcCi4dF88M2LcDwBOQmvnDb2zpaZPheNkivcj2fHlClOA5D6WW1CnTLAJnB
    456uDjsTw23WC3B2FTsEzXed6gkKPU_DTupvHawNlrr8z1O_TbUMKRk>
X-ME-Proxy-Cause: dmFkZTGJkOY1WQof6AgC3lPWKWCG/hZdcQADWR/cX9d9LAj61qBsN86fGEDBhDK1IGi1r1
    J1qZSlNPgJuMN1ZITtZov1OuxWdZZWTgpX45IsBZ5tg6TFqTfxDBLa3G/4cEBgw4l7cZpx
    U/bMVWeTDcCFRfV0SbaZ5VQzOQgKGo4vgN/6kQ2JzHOdHPkw/qBPdoo0fIh6Va7rj13WlE
    7myQXvDYMXFNos8jHPkLwoom+vRxTPwrfwNwcpZOf8nGcJcyJK88Ocv4uJ4Th+hbMB5kA4
    K4ShzA9We9ucYbI164NyIjdIXk3Q/VxfSmR8UAFH7tX6fVOlZ5rPr9r2TF/AyWGqPrANRw
    WHrrvOcgPQmtNSOxm4BiLhF8Tn3NKAe8O0b9IUvnYpgR0aYd4cF7FsY3TORpc4M2NiS7/j
    97NqJeIKTIGACdbM8HACJGY1mdDny8tTHAhmGbhUyCD02UMM5yAL61L3Z+2AM8KQcjw/j0
    yCoKJJZZmXIebxYODgLkl3qBzymI3wHynHBjJ68JiFRWmpNqZD2jjDUJ10c2G0Wdplq0Mj
    27RR0o77ZhDwYy450Fow8hxC0jVnRQwaKO/LPLjjOF3w6gHIp+7njqJUhJtvBGp1b425Sr
    8lTz8h3hlfvPG9XdXSDvhrVbWgkGSBZOhMZU7Yvfz9rILpBiL+DXkxRWbnsg
X-ME-Proxy: <xmx:kYkpa2R6d5xAjWmsZZuQ9cOyIMSGtK6edkJZZsUbDOeskDN3p-QdOQ>
    <xmx:kYkpaxxsB1x-RJpeDgKLTnCd44SrlKQuDURTKbrgBJxGBJhgsz5Fzw>
    <xmx:kYkpa-qY2l8vb2AUbCM832A739vO8dggKaasA8fkZyUrWVkQ630vVg>
    <xmx:kYkpa01on9uyt0qr6Gm34DGRwxZGsB3ofkeSPQQ7RnGejor1pQp1lw>
    <xmx:kokpa1LWrkhtpspWn1Pb6dEdJmi8GZpIjgQSSIDWk9hXL8PLuQLzI1lT>
Feedback-ID: ic2b14614:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6B17A2C0008C; Mon, 21 Dec 2026 15:18:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: A_352I6r8Nso
Date: Mon, 21 Dec 2026 15:18:05 -0500
From: "Mark Pearson" <mpearson@squebb.ca>
To: "JB Tsai" <jb.tsai@mediatek.com>, nbd@nbd.name, lorenzo@kernel.org
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org,
 Sean.Wang@mediatek.com, Quan.Zhou@mediatek.com, Ryder.Lee@mediatek.com,
 litien.chang@mediatek.com, Charlie-cy.Wu@mediatek.com
Message-Id: <0a2a4caa-78dd-4fcd-9f61-d3fb0929445d@app.fastmail.com>
In-Reply-To: <20260724085124.3156143-1-jb.tsai@mediatek.com>
References: <20260724085124.3156143-1-jb.tsai@mediatek.com>
Subject: Re: [PATCH] wifi: mt76: connac3: refactor CLC header type validation logic
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_121830_161794_A7F8B6E3 
X-CRM114-Status: GOOD (  16.83  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Jul 24, 2026, at 4:51 AM, JB Tsai wrote:
> From: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
>
> Separate the hardware encapsulation type validation into two distinct
> checks based on CLC index type. For BE_CTRL and REGD indices, validate
> against the t2 header type, while other indices should validate against
> the t0 header type. This ensures proper CLC filtering for different
> calibration data structures.
>
> Fixes: 4ce639ea518f ("wifi: mt76: mt7925: add regulatory wiphy self 
> manager support")
> Signed-off-by: Charlie-cy Wu <Charlie-cy.Wu@mediatek.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7925/mcu.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c 
> b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> index a12b939b6123..37502d8a0e7d 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7925/mcu.c
> @@ -899,8 +899,11 @@ static int mt7925_load_clc(struct mt792x_dev *dev, 
> const char *fw_name)
>  			continue;
> 
>  		/* header content sanity */
> -		if ((clc->idx == MT792x_CLC_BE_CTRL &&
> -		     u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap) ||
> +		if ((clc->idx == MT792x_CLC_BE_CTRL || clc->idx == MT792x_CLC_REGD) &&
> +		    u8_get_bits(clc->t2.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
> +			continue;
> +
> +		if (clc->idx != MT792x_CLC_BE_CTRL && clc->idx != MT792x_CLC_REGD &&
>  		    u8_get_bits(clc->t0.type, MT_EE_HW_TYPE_ENCAP) != hw_encap)
>  			continue;

Thanks for working on this.

Confirmed that this (along with 4 other patches) allows the MT9728 Wifi device on my Lenovo Thinkpad T14 AMD G8 to work correctly.
I tested using the 7.4-rc release from Linus's tree so did have to manually merge the patch (very minor). I assume it works on the wifi maintainer tree but didn't test that.

Maintainer: As this impacts users on real HW my understanding, from recent discussion with Greg KH on the USB list, is that we can tag these kind of fixes for stable and prioritise them getting included. Is that OK on this subtree? https://lore.kernel.org/linux-usb/2026112856-throwing-strongbox-478e@gregkh/

I'll send in my tested-by tag for the other commits needed, but for reference they are:

https://patchwork.kernel.org/project/linux-wireless/patch/20260724085124.3156143-1-jb.tsai@mediatek.com/ (this patch)
https://patchwork.kernel.org/project/linux-wireless/patch/20260909055750.929102-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062507.643024-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062403.642593-1-jb.tsai@mediatek.com/
https://patchwork.kernel.org/project/linux-wireless/patch/20260804062403.642593-2-jb.tsai@mediatek.com/

Tested-by: Mark Pearson <mpearson-lenovo@squebb.ca>

Mark

