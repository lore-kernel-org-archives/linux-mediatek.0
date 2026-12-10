Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D069606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 08:44:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IJ1/121p;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RB1PDaHK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4LV2GBZu70zTbc1jiMCWbhNVln7nhY4PsMEQZi3HCwE=; b=IJ1/121pjF27P1OF2QglNKH4W9
	+vDNSsfu+mVi/9SPWJ52k7kWnOGyqx146NM0hy7Ob24cyK8Sge+50Rw5yGGjl4BTmuexq3jwfXsTC
	5FsKyPci4M0rfbSewJYpvPqvIQO9Awq6liR56NY7x8T4lnKNN+ypUYip8g1E0ntJOa5IvASwXUs8S
	Jy9T5raoz373LcvDDM1qa0/GVZO2QG8fVKIOlH3KGbqzMGgrIi/lQxoKCoaf+fuA1H2LnIQAv+GMG
	3sp/6it+pVmzNbnT+R3xEpiEywbxCpvHetJ/9ReR6ZmughqJjp7jBLnJhh33ja8L/QKBaJN0EzVrV
	Ab7OF6xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZl0-0000000ED1F-47ug;
	Thu, 10 Dec 2026 08:44:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZl0-0000000ED0V-0Wce
	for linux-mediatek@lists.infradead.org;
	Thu, 10 Dec 2026 08:44:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7C6E5441A7;
	Thu, 10 Dec 2026 08:44:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 972E61F0092B;
	Thu, 10 Dec 2026 08:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892245;
	bh=4LV2GBZu70zTbc1jiMCWbhNVln7nhY4PsMEQZi3HCwE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RB1PDaHKncPxxB5Y/Ene4+tLHxgbGxUWtj6k7+dzFXk9+13apBlEREv8qBo/TJrRr
	 4pBoNUtF4wKHmXUl5NVGDy/5Ebldwbjmn1EvMEGd3JRjjmOhglyj58WFj63X4mGjro
	 THTvwfLbilz17tYk70fHTqNzqViaq0ns+KTLCPsr6TrDTKl/c5ESIttbUhwM7JKXG+
	 awSxxMyRYGolnefs/PGR3c9SkyCeFQLk5SmFhaaiYCN1Kcqi6q9WuclQ5zWYPIsyxM
	 1N8+sWq39MSPvqsO1UT3r2rRz54ml0DU9e787Jckr1zQYI2i6Bg/yKVRQYf+rWsvdm
	 DZMGf+Hv0wEVA==
Date: Thu, 10 Dec 2026 09:44:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
	Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, lei.dong@airoha.com, 
	Linqi.zhang@airoha.com, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-pwm@vger.kernel.org, mfd@lists.linux.dev, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Subject: Re: [PATCH v2 1/3] dt-bindings: mfd: airoha: add #pwm-cells to
 AN7589 gpio-sysctl
Message-ID: <20261210-artificial-hyrax-of-merriment-cfaae6@quoll>
References: <20261204193857.3801624-1-john@phrozen.org>
 <20261204193857.3801624-2-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204193857.3801624-2-john@phrozen.org>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 08:38:55PM +0100, John Crispin wrote:
> The AN7589 PWM controller sits in the GPIO system controller. It has
> no resources of its own, so it gets no child node. The system
> controller node is the PWM provider.
> 
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
> Changes in v2:
> - None.
> 
>  .../devicetree/bindings/mfd/airoha,an7589-gpio-sysctl.yaml  | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


