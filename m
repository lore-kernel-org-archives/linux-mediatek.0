Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53296606A31F
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DmGSRmVB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gzh8VUI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jiXuY3ay8XIw8kl5cZGdJuc/VpL5nnOvqvTDYYuDYoU=; b=DmGSRmVBoKo5MQ+rlYEb3gsemf
	tR8zMSvG3JBFNUX75RWbUY/83StOGSGWCwJtiQXo4wGmzCSlTTizuO1yZad0TryvBeK2dosYE6em4
	lp5Mmuh277WPoe4DrhighV9EkSVQdMFQ8A7msl5pG09+G4lVU8P4ffyrdOkUE/Yuwc+BE4TX3R2+u
	NooBPaqL6KroGdLvx0tN8BYDMKdj6KkhmEuNo/bshmxaJQ3hT9G2CNtWUULibr0KO3rG+fAGt9Vfm
	1+QBfczK4pDaENznIlkIphkX5sbSL3Ig9wcvV0LYsIYmXdbxppkxrpWkouPc9WPPg2mjbjUl//DRD
	i7qcLeMQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggSo-0000000EwCc-3zCi;
	Thu, 24 Dec 2026 10:54:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggSn-0000000EwCO-3LSr;
	Thu, 24 Dec 2026 10:54:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2463344244;
	Thu, 24 Dec 2026 10:54:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2760F1F000D9;
	Thu, 24 Dec 2026 10:54:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109665;
	bh=jiXuY3ay8XIw8kl5cZGdJuc/VpL5nnOvqvTDYYuDYoU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Gzh8VUI0nOQK16lPe2f+XOFP7r8oqyag7Ito0wMcxnz69/HlHri8fNy9u/Jp3RiUf
	 QvSLONzuncKGfB/kg4CMlN0DHF+KxrVDoiuG2y4eWnTdLwAVcwZAJVpOu2XP+MkAcU
	 omdFktV/oYQlNvu6Qvj5xxzDc/IQTzpvHAiOEum8KDnBGvEaEex2oSjYZ8jrwRyy+H
	 syGDPjgLPthdneKzmu0WEHAp99N7+n5gemcwHxJegeIbvpuxIORC/JAkjQfhmVxebF
	 oHvx6nlBda76+oFGU+0A5VMzhPW6kJaGxwFrwDVHec9WkXzrvaX0wANCuC5QL5n2jC
	 Xq+wPhol30Z/A==
Date: Thu, 24 Dec 2026 11:54:21 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Akari Tsuyukusa <akkun11.open@gmail.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>, 
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Ryder Lee <ryder.lee@mediatek.com>, 
	Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: mediatek,mtk-wdt: Fix MT7629
 compatible
Message-ID: <20261224-striped-futuristic-ocelot-cfb620@quoll>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
 <20261223095529.953352-2-akkun11.open@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261223095529.953352-2-akkun11.open@gmail.com>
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
X-Spam-Status: No, score=-7.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 06:55:28PM +0900, Akari Tsuyukusa wrote:
> Since MT7629's TOPRGU reset layout is not compatible with that of
> MT6589, so commit f20038554558 ("watchdog: mediatek: add MT7629 reset
> controller support") added dedicated reset support for MT7629.
> As a result, `mediatek,mt7629-wdt` is no longer compatible with
> `mediatek,mt6589-wdt`.

This is so not true... at least according to above commit, which clearly
states they are compatible.

Best regards,
Krzysztof


