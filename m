Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10703606A699
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gw3ab3Gz;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpUCWbZ9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xa3yaVvccNtC0c2FLHpCCPHlYT57pwyXCVgugCOBlVo=; b=Gw3ab3GzC8RS3utao8402vaIi9
	YnDKwihC7Af3ySvkQKC4lqSJar/GJ3CaIQcm6K0BWRinG22NiVigFYr5Xl+DaYk8W1D7hVNVpxsCF
	vq2pVr87XUgdLC0NLg02D1z4ST8kwnLdi9viBXxonFyxh0RVeVZD4UsAhHvhKsImc9/kAqnA02net
	E+++ccnS8kheFEH4x1edMOfBE9yN4LtZ+rNSZ+vuqqEIPOaFL0zmz9Pamsk8Xgdzsd0evqXXk/v1f
	aDabbjrtd7dzOQYBBr4cFJ+hpi6uw8zRw4t6+WI1EDG7Czq0KtMqCM0F1jbT1HuU1htguTsNgK3Sa
	t/QcDUWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvP-00000002KNr-33fN;
	Sat, 02 Jan 2027 10:01:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvvN-00000002KKx-36as;
	Sat, 02 Jan 2027 10:01:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0C11660E71;
	Sat,  2 Jan 2027 10:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A85B1F000C4;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884080;
	bh=Xa3yaVvccNtC0c2FLHpCCPHlYT57pwyXCVgugCOBlVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hpUCWbZ9er3HSQdBlCUqPrYgnxhk8eqepJ3rZSLrTkXDpEL9i46tDngstLY5BEC61
	 LzVqlLRAUg8D9htZ1bzfsG2dBwUOZC1TFcvSKIxXJ/zlf7Cc/w0yyQcwdfzTe/V3Zn
	 tTxlz9/yX+UBDN0fBB5lFg7LEuo/FSfpsnK45fc+kDY6JNtyCJR1Q8Za6NvgQ1xJD7
	 wW+oW0bj7Yg7FbszCB9IOa/7nmWMvV7bSy8cUXDcDeBYzyO/lz92jwz3fMxOPr61iR
	 7e0UTMvK+tuxDiYReM/cM+YnhXiyLtbRkoTRzk2pkMRTyJbw58LX3n7o48UV71wPXO
	 4OJGsqr3laZ/w==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, Jiri Slaby <jirislaby@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Message-ID: <20270102-neon-adamant-boobook-19d39c@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 01 Jan 2027 01:45:57 +0200, Erik Inkinen wrote:
> Document the MT6763 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





