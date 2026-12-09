Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15170606A338
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 18:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qaOWfpvr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5f16T7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zrnXK0x2BYscSHSCbriGbG+xFuXxDsl7BsfxX4Uo21I=; b=qaOWfpvrcfR0OAjDvR0TOyiWhz
	wYcCR4cF10rg34ijQYl+FKTM6EMgclFeGhUOTOUc9ufxqQktv54lpGunduP9RCDT9V5whewbpT0Hw
	rBDG0ZbFAxBpWKxy+xVa0oBkxXO5vKmRu7RnGOezolGh4DGOtnEXkPfl//QRL/fB99mf+ykReU/1O
	s8F2arzakqv4vhdDxgD9FG4Odlq2rxu1J94Md7Xiwnpj5y03JBhMIBFoFOXu5yM24x+WzAVgW8eOs
	XjpIfQxvI4gA+95mHGCslaOrjBRCIN+aLBsJFAgwmfTtey6wWFDNb2VIks1922fF76SGkeGksvVfH
	P+I0R5Hw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMGn-0000000CxFG-3NXw;
	Wed, 09 Dec 2026 18:20:01 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbMGm-0000000CxEa-3Rwo;
	Wed, 09 Dec 2026 18:20:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3BC2C43347;
	Wed,  9 Dec 2026 18:19:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BBE1F00A04;
	Wed,  9 Dec 2026 18:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840399;
	bh=zrnXK0x2BYscSHSCbriGbG+xFuXxDsl7BsfxX4Uo21I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f5f16T7pwGpjc0uQ4ExF025GWQRTjzfaiQbsUnG9djV2xq3vXLiUc113jko9U/5Vk
	 ZY5OKvGndET2j8S59DxiBJWbNdwxxbmWOVh4FSfTCKNXMbnh4eOyP+beaMioqjDJGe
	 pRoF7OuLS+L8YRi7ctSWlR9XyreMVUTtoKkIVDESgSkEYpLsmMzY9ck1XZ8JLL4Cwx
	 liQ3kNXH+qjNLxn0cr1gNtk1b91f3s9I1NNJHam8lvt8hG0TuV5Hzr74ilpHD/BPXt
	 hFM3oIvk9EsIEPmOsryMV1a+8yTEG8aRnjSw/0pwxnsbnXRTaDl9pgc9QSsfT9hxOR
	 EorjNVHzfq69Q==
Date: Wed, 9 Dec 2026 18:19:54 +0000
From: Conor Dooley <conor@kernel.org>
To: Justin Yeh <justin.yeh@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-media@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: media: mediatek: Add MT8188 AIE
Message-ID: <20261209-monogram-lemon-9ff81ab32930@spud>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-2-justin.yeh@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="0mZ5CsQNj+oFaN51"
Content-Disposition: inline
In-Reply-To: <20261209130227.1089985-2-justin.yeh@mediatek.com>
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

--0mZ5CsQNj+oFaN51
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--0mZ5CsQNj+oFaN51
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmbygAKCRB4tDGHoIJi
0uIqAP9GcLIiHl/SNKskik6c7KFCThpiQS1FI4N2AbU7C7CjSgD+MQ0kUwueK7HM
oMnbSyDX8OP9MNMjUuLDUjQivITOCQs=
=dAVN
-----END PGP SIGNATURE-----

--0mZ5CsQNj+oFaN51--

