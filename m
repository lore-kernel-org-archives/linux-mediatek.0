Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C780606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 19:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AcKS25//;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k6FR+9k8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AlFdwA2//DxY5ACfaDuO3nGjH7f/LEcRphlUtgiGRa8=; b=AcKS25//sBGw09GPVEgPc7yGMm
	lbLmBGDJ2HG2AyYPL7E0QQFYGRGjp5tWRcxQU8iH3Y09CLYh5TfdLmtAvbHHcnNyKCy4om2luZmpR
	BbZGj9fGju4QOEosp0MyDwtORsDLzwdDgTt1hAorFGlc4eQbtDDUfi3m5ydapCxr8WQF8eBOC+jPI
	P+jDD2Ny+J+JUza+FWTiiCiy9dI4sFuzolWwWqtVjz0DzTqItJ+fAWlY5Te/TKwmYaSEyZYM3q+Kk
	ZrXHGOl4fdOr6EoeoXGc+LbUmyKG7eqlRzBFDD0PJaORDKc0hs7eBFDb4AYvufR86GsVcXBLeL7Df
	HZJ0OfSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeAI-000000072Lg-2xu1;
	Mon, 07 Dec 2026 19:14:22 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeA8-000000072A7-0nH8;
	Mon, 07 Dec 2026 19:14:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8060B60A4E;
	Mon,  7 Dec 2026 19:14:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C67391F00A22;
	Mon,  7 Dec 2026 19:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670851;
	bh=AlFdwA2//DxY5ACfaDuO3nGjH7f/LEcRphlUtgiGRa8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k6FR+9k8PwW5kvy3Uy17bdFl7ptaBokwHV6tO3kPoKWMp49dYzcEIooRvRpdM4t/Q
	 FH1/ROfi3RXELl0RzHzfoNqOsK/5BUMl5cf5/9jTU5Uao9+PA1b/8oz8Q3aJuIXVgJ
	 JKZQ5ZxCbgKM+EN6FTnHRGl7EHiZ4fREEHBlOshcOcPYLZIAuluC2NhH1UaB4NapiU
	 LrdlUZeRHVy2YzXWusVllxrP1VOM22Kq1kjvpCOXm10eg8Yk9ODI1ycgxp++dt9kPc
	 jVC3Q8KWGACcL1+pMeKYV6/ZxgSScQJY8S64k5iFfi21/QoOO+pFt42RBnloW0Z+S9
	 1m/7KHWlLoY0Q==
Date: Mon, 7 Dec 2026 19:14:05 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-pm@vger.kernel.org,
	Moudy Ho <moudy.ho@mediatek.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
Message-ID: <20261207-single-uncorrupt-bc3025ee6d8c@spud>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
 <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Y4WxZJgFPh29A6rI"
Content-Disposition: inline
In-Reply-To: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--Y4WxZJgFPh29A6rI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Y4WxZJgFPh29A6rI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcFfQAKCRB4tDGHoIJi
0kUYAP9nyuJep+VfOlT0a8+8K/gu/GgHpzKwgOJKgN6RIcPaEgEA8Ov214f+pdEa
3yjUZPNynQ6nB9IpA6oNM8UDjMMmMQU=
=Fztb
-----END PGP SIGNATURE-----

--Y4WxZJgFPh29A6rI--

