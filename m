Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EBF606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UnZ2dW2O;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVZ0If3h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HZI6cI7YJczVvq6744zoa0xXd2CHQa7I1IlcV03LwIw=; b=UnZ2dW2OjWHJO9yk3ME5Zvx8WM
	sbc7tlBPuhMPvSbqFPzal5YEQ9orC9xEaQYUoT0jAevoX5qIoCbkGiEw9jnZQhOODLwHAOgczFuMx
	nZAL2fuJ/Gv31KgXeWCEwSjBVyjqt/k+YODvyzLzOZDb4RaITfRLAe8SsN/p4s2sukCKogC1Ve0HT
	f93Ls8NNDQZkVHLp6R7bo+3FBsVlRVs6SVgQUV56fTARqehtJGpDeYhUdsaZi5/81LbtXGysZEU0a
	5Hsmly71nEISX4+V22t8bNzWou/I6aS5TNWGk4hNmaWs32bGYqVvB1S6oQvZTmmRbuTco/IE9F9KK
	xPN/v9Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pn-00000007NtN-2AOC;
	Mon, 14 Dec 2026 11:40:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pk-00000007Nqi-3FV5;
	Mon, 14 Dec 2026 11:40:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3BDFE620F4;
	Mon, 14 Dec 2026 11:40:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8180F1F00936;
	Mon, 14 Dec 2026 11:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248419;
	bh=HZI6cI7YJczVvq6744zoa0xXd2CHQa7I1IlcV03LwIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NVZ0If3hycUT9rqLBvgOLHaHfVLloh1uFjlqBe7lPSRQ2mmsWO9xcILM3Jx+ECEHU
	 Rk+AAerGyRbA2Cp8Ydyif4zV6yuuwkkvgREi1dMh4b5Epsaw3hWqBsIIgOds7J0iHi
	 amfQPa4Zk8XIhHIajckpoF3z5Of2hGTkVazPFdZmeSPiCmc530AWHvMv9McjHM7COv
	 +SwvHbu4mNWcPJkqxCNul5NBhazFZZAH1fTAE9fXFg0JhVFzBRNbp3pa0R4Lo1zAn3
	 WJzp3c+s0+y0E4Y2QsBOhVFlmMgEKEMSKQw4sImrPf3kz2XVtacTRFmhobdjE8LMzV
	 jyUKB6E/vC58g==
Date: Mon, 14 Dec 2026 11:40:13 +0000
From: Mark Brown <broonie@kernel.org>
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 01/11] dt-bindings: sound: mt8192-afe-pcm: Add MT6983
Message-ID: <bcbf23f7-3da2-43f6-b0fc-535441217ceb@sirena.org.uk>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
 <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="3gi+vFJO46MIjYal"
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-1-686258d9d0d8@yahoo.com>
X-Cookie: You buttered your bread, now lie in it.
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--3gi+vFJO46MIjYal
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:04:45PM +0530, Venkat Yadlapati via B4 Relay wro=
te:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>=20
> The AFE of the MT6983 (Dimensity 9000) is close to the MT8192 one. It
> has no audiosys reset, its bus DCM isn't controlled in infracfg, and it
> has no infracfg audio clocks.

Please submit patches using subject lines reflecting the style for the
subsystem, this makes it easier for people to identify relevant patches.
Look at what existing commits in the area you're changing are doing and
make sure your subject lines visually resemble what they're doing.
There's no need to resubmit to fix this alone.

--3gi+vFJO46MIjYal
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf1ZwACgkQJNaLcl1U
h9Bbwgf/Yx7fX5vVxY9lzJ7W6ML+jkDIAE3Nb52vNpxN5nivmBdKXr6iGf7hyh51
kUgbtpDnCswtKJrQ0nOihlh2IUUtkGLWNxH32n6V0eznXYNaqu8ratNkGQkE/grW
oi4U8I0mZAFCcUGQ2tQ8HTRqPIfulMtDuTwVXO396L/eQ28ptdtYo6GE3CmzX5nb
KZ0/gfmojxNa8pv81C+f0qmONU6zPywcRynY1+rvVUrcUUc63HrWLsi8zHI/iMHp
Cbq2wQRr2cEyIf3kIRv5K6UHVckF++72l9h3vFTonLsj0d+mLadt68+7lmGofzBE
bly2rs5wVOhq0zXW02jfk8bZp1TVDQ==
=VVN8
-----END PGP SIGNATURE-----

--3gi+vFJO46MIjYal--

