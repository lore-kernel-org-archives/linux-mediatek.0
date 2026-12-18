Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01026606A33E
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5A2kCLLD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PW5Sk+jm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yaXQvRwJ1vDhrcaj51b0v7XYDt59EI2m3vR8/a/VxhQ=; b=5A2kCLLD132b5YrNk8rxd+SXMW
	r4anaVZ1R9EADhWv3CnxBlRoj0YGrsz0GSh8a1MfZNorwdhJDek8PfwNIhVdttYOhnBRnWwH0p/Ie
	gy89G3WFoP2d9f7UPbp2yhJjPRu1O1h3WvLr9CBZDZKDTzP7ndt08vZPv2xxByfO/5h8gy8Iy/dFT
	zOObX1xBlrcqhp+jnV2Tupsqu5+SWN+UkVHL/hearUcRjoc+HbDFhqJ89X+HT+B44OJ2QP2ZNnoZY
	B6sNGkD+TxksuZZgG3CUn6vo0ULhW86uwCEEY8NIgQZ9DkK9crHM/YLCzr80HlgyBozV7HMoqaC78
	DFgfQEaQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTHu-00000001b9P-2Dg9;
	Fri, 18 Dec 2026 08:26:02 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTHr-00000001b8P-3kZJ;
	Fri, 18 Dec 2026 08:26:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8F99C40FE2;
	Fri, 18 Dec 2026 08:25:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FDB1F000D9;
	Fri, 18 Dec 2026 08:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582359;
	bh=yaXQvRwJ1vDhrcaj51b0v7XYDt59EI2m3vR8/a/VxhQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PW5Sk+jmptgs1wqnmBJ6AW6NAtF+8ybjmLjfQLdHqJV6L+Jh0a4WlSpQG4j47SbNk
	 R3lCWgBhvZuwqcuzFnsgnRG78kLmWb3fJjQClXdvaa4oOLFVYxl/kGAh/UtT9jMTlq
	 vDLvyQCtA0COwmHw8L4Jf1tm6lfwfNxy7OIAdOlhC75a2WccE9pZpQLArPoXpqFrjZ
	 37WVDXdxNrcwIAeiq9n2XBBNB4Lt6g4TS5SBsUvomNk1SVILyVe1X3jGm2k4dkEO4i
	 L8UGCXzU1iBen86TlnQ6Xu5yKhTozjO6Vb0U/S9mPSIO0dXgHR0HQG3Rs5t7SmZxxS
	 +kObzlmzoUxSg==
Date: Fri, 18 Dec 2026 09:25:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 01/12] dt-bindings: power: supply: Add MediaTek MT6375
 charger
Message-ID: <20261218-neon-chihuahua-of-freedom-e71b7d@quoll>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-1-622da5156ad6@yahoo.com>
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 10:20:52PM +0530, Venkat Yadlapati wrote:
> +allOf:
> +  - $ref: power-supply.yaml#
> +
> +properties:
> +  compatible:
> +    const: mediatek,mt6375-charger
> +
> +  interrupts:
> +    items:
> +      - description: charger input power good
> +      - description: charger input detached
> +
> +  interrupt-names:
> +    items:
> +      - const: pwr-rdy
> +      - const: detach

Which pins are these? Look like internal registers...

Best regards,
Krzysztof


