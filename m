Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F3F606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 20:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AGwSf/RT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qr/DVbRn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yDh4olEzM5sOPzIMd108N+LXwjViheOU3oFBJIWJaHU=; b=AGwSf/RT6bcknl7BIS8mAvODCK
	BSR0jpX0ieWtrhInpXOrnrtaI0LFlEYJB9kQ3nKRl4NqfNnxRYr5GgBNKV8tOMDMt0MntVDejcWSw
	unF7WYpzpMgH+vAnG4qDwvN1iUhwm0V3XXkr5+tHBk0RRjAcHmuzkPD9yxjJSdwkkgziz9KIWM/6C
	ErJnCfmp4CSQQeGryQvsCYdPL3IAdgvXBVExxZCXLAxPHJ229lJD9HlYLpmZ4fCPgbSKbfOA0OtR0
	KCosRBPvyB43JVJ8P1FyXNI11oOMkJdP3Ku0OVMm6JBdNsXUHO6CMMrbDcOF5xWuAB1XgPf1hxrtt
	PSyH+Ywg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeI4H-00000000MPA-0KWS;
	Thu, 17 Dec 2026 20:27:13 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeI4D-00000000MOe-3UOC;
	Thu, 17 Dec 2026 20:27:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2266460E9E;
	Thu, 17 Dec 2026 20:27:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 377611F000D9;
	Thu, 17 Dec 2026 20:27:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797539228;
	bh=yDh4olEzM5sOPzIMd108N+LXwjViheOU3oFBJIWJaHU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Qr/DVbRnm5Y8R6T+rmoDIOG6WbiDQj71/kTNRO1U6geheqP+ScwAURZYXWCbHUq7W
	 xPm1pFnkAKvvh4on//i3HfeTcA+1cH2jmrMNZdZvuvdO9H40QqY+eTybSkDLx+zSGB
	 qf8P50P0Q2FK8PBiyEFQ0lvbaTABuC5OPOONB6Cl1qnBEyLsSQJtNXxqfvVkab6cX2
	 BXLUGHEiFfXCpTBbsOFNDyn/oGxFJ0epTUs8BTuQLY98Dp1x2PifO0/5GY9sJnICr0
	 ELrBmnFNpG09uzeJJGgj1jWlmHcvt21bqj0kFeNJACXeGLYH8/pDfvkWJU/MRnGgjQ
	 TInHxq7P39uwg==
Date: Thu, 17 Dec 2026 20:27:04 +0000
From: Conor Dooley <conor@kernel.org>
To: Minase Ray <nemu1.2500.o.o@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Sean Wang <sean.wang@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
Message-ID: <20261217-condense-sculpture-69608b8790df@spud>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
 <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="6Jzaht0PS3gomdBN"
Content-Disposition: inline
In-Reply-To: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--6Jzaht0PS3gomdBN
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--6Jzaht0PS3gomdBN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRFmAAKCRB4tDGHoIJi
0g1AAP9wItWy05qOvRmgGjRcbGRPUHJ8fiyCc9GrM5YHHFQPwQEAxy5U4jifh+Cj
2Rl1w527l2pNbFx5tnDzS0aQLrn12g0=
=tZri
-----END PGP SIGNATURE-----

--6Jzaht0PS3gomdBN--

