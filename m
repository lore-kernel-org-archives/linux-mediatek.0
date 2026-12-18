Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00262606A331
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 08:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D8y6ECnk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EPgyr/Kh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OdXt+Ez0uFNxKvS/DOXfGQecrtAeELmZElJyMpNjZyM=; b=D8y6ECnkis/vv7dQde0CGKFF1V
	OuNX6xpiEnGPPmFYBwN3OVAWZ6VhoLG+8YClq5Lrsyx1krJRhsKsJj5Ul+/B7v+CatpDrNRWokezc
	OV+kRp3IycrsNbDj4iNvbZUrkYEFTYx6vyp3jEUSXBl2h3BBP2k1N/3qprSFVqNALalK/UcHch1tA
	jJSDs2iZ4TNbXFJhrzaFtAj3uXH9SvfxDvS4VARSa6qYIC+iTav+XydWREK0WcBKw6OatfSQd8BxB
	5V8ieWrkUqHTNa7oXsREWUJDkOg3uaCPMgm2qGc0IIZUMSV1zo7ywol0b8od+c7/XDwf7bZpYjgr6
	oITYwq1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZu-00000001fAo-30FC;
	Fri, 18 Dec 2026 08:44:38 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeTZF-00000001enK-2284;
	Fri, 18 Dec 2026 08:43:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65FE662280;
	Fri, 18 Dec 2026 08:43:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9F01F000DD;
	Fri, 18 Dec 2026 08:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797583436;
	bh=OdXt+Ez0uFNxKvS/DOXfGQecrtAeELmZElJyMpNjZyM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EPgyr/Kh8OxXimDLyQaAaG0aQfTvIJaPGIKCBGFTUYbchIkVHQnuMIyyGBi9NBoQ3
	 ZwJDRcmAvlK4UGHRVyZPs1GoQFqIECFavHsYe5sw0piP2Z8eVgT3hCZWN5l30HV/jQ
	 +hffRFnborGNE/TpbC3rlKyTyTcODEaxHNL2sXxTgSxgYAEhQvLvuK71B/l0mI5/YR
	 ysoAgrkaACRzH+eF1BiDSN7kZ33UFSLuRfYs5l8WztgnYtGl+s8nAdRnk5D0EtK6yS
	 wl5QERC04yPQ+7YQ9fk2pqwQcuDEs3OAnfgvRzMRlZOIBcUfWmdgh40vpB/ykTxZpt
	 T0Z+EaapmQPZA==
Date: Fri, 18 Dec 2026 09:43:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, Guenter Roeck <linux@roeck-us.net>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Add
 MT6983
Message-ID: <20261218-interesting-woodlouse-of-sunshine-bfdc7f@quoll>
References: <20261213-aries-wdt-v2-0-8c7bb9d40275@yahoo.com>
 <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213-aries-wdt-v2-1-8c7bb9d40275@yahoo.com>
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


On Sun, 13 Dec 2026 22:20:27 +0530, Venkat Yadlapati wrote:
> Add a compatible for the watchdog of the MT6983 (Dimensity 9000). Like
> the one of the MT6895, it is not declared compatible with the MT6589
> one, whose TOPRGU reset layout it is not known to share.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  Documentation/devicetree/bindings/watchdog/mediatek,mtk-wdt.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





