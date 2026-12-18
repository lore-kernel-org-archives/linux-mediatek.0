Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FEB3606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FpaKkSdJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+TROMdX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GAlyV/Teh3TLyCI49l3Jy0KGwNwcs294ExmfYga9Igo=; b=FpaKkSdJazpVCr9lC2/+My5Vhl
	cNTHgfDoNm32MtI+zbW4raSuWA+IrEHCKagAWqNbjxucZ3oxOwet1deoIy4q/so2h3uTDV8RoeHuW
	03zsHuQPlrNp7pSUD+hR1conlE3JY/djGfWsfHJjAeWPOnLlIkJ5gOEuYpgqovwdsuN16auhA9068
	RN9ux6FpKUUAsLB19fplQnRebCHI9O8Pkco7y9jj6sjcbbsLSr2Qgs3mQbCZ+TPgtJd43pRkojXKc
	tSPlXTjIn+SndGBSrZ11fvUIZXJ0Cu/JVxj0l/s8J4ibWrcsvPDiv5F2uY1oictOexv/3w7C4uu8I
	kd4K5iUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMe-00000001cFb-0IFi;
	Fri, 18 Dec 2026 08:30:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTMb-00000001cEf-3KPI;
	Fri, 18 Dec 2026 08:30:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4313B43564;
	Fri, 18 Dec 2026 08:30:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CC51F000DA;
	Fri, 18 Dec 2026 08:30:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582653;
	bh=GAlyV/Teh3TLyCI49l3Jy0KGwNwcs294ExmfYga9Igo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C+TROMdXR9EfC2mWucfe4DraoBfQ8AjSjVYlpqYsPGAx3V8KgdEaXLn0I3bgoKiB3
	 iYizzZGuZDKVO/IWopYJ67ZHmVd1CQD8DfaR4XVZh8Bur0V1Mm0SO5c7tUtRbHuOsQ
	 XLAy89PkOWQSXudY2sAAOk91J1VQMgQHU9OibdHo2owbM8hkCn6D3Y1yTsW95ZKICO
	 ggLkVS54LWOIKD6OZuLbJOZkacVz9thOJ8se4jDux/w7hU7n05BoVAyuhyuSYlYjqc
	 fvKCcYVRLOlmPenQ1rHwZSKZG0Vicrt0xlScLsJ/ZTk9feXcyTlXMozsJXjzzuY7B0
	 bY8f8DKHAtLIA==
Date: Fri, 18 Dec 2026 09:30:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, linux-usb@vger.kernel.org, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-phy@lists.infradead.org, Matthias Brugger <matthias.bgg@gmail.com>, 
	phone-devel@vger.kernel.org, Neill Kapron <nkapron@google.com>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-mediatek@lists.infradead.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH v2 1/5] dt-bindings: usb: mediatek: Add MT6983 xHCI and
 MTU3
Message-ID: <20261218-elated-watchful-seahorse-412cdd@quoll>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
 <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-usb-v2-1-0ed499698d2f@yahoo.com>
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sun, 13 Dec 2026 22:20:47 +0530, Venkat Yadlapati wrote:
> Add the compatibles of the MT6983 (Dimensity 9000) USB controller, which
> uses the generic MediaTek xHCI and MTU3 fallbacks.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml | 1 +
>  Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml     | 1 +
>  2 files changed, 2 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





