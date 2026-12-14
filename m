Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D344606A331
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 13:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0M6p1Nuh;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YBI1vfZl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WCtF7+QIKMX/OEfjJ/EI9t1yJ9/PUIRL963QkuSgMtE=; b=0M6p1NuhWwdF6bSGzZDBESSE6z
	FLVInpQZ8ZpcvnErAFWjWqZPzlhIVviLVN51QqbZENqjOhaoj/gGblRgLAW01gIIUXvIQyyeLO1uK
	zhDGtlMKB354UCHkbgHF2NMWJFJjNnOFhfk1YazOWk5aueMo9oRKCAkLLCds8bfqh46+XLXdK4LT+
	zH6NZZq1B0Mb9AfEUQxiXfogDnrCfNXd9+f8DQPg32LqgqO9Wbag1T4atQngGLc2pMNCShVhmxtZB
	MUJi91HUcYlylBsZaKUPL7t6b2WfRM/N4A1PJ1F7WFUrGsASLSvq1TTtTz7L0179M9u1wvaBMqcym
	O0/yHiSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5fh-00000007ZmZ-36IQ;
	Mon, 14 Dec 2026 13:00:53 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd5fg-00000007ZmB-2uG7;
	Mon, 14 Dec 2026 13:00:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 155FA6190A;
	Mon, 14 Dec 2026 13:00:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60D2E1F00936;
	Mon, 14 Dec 2026 13:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253251;
	bh=WCtF7+QIKMX/OEfjJ/EI9t1yJ9/PUIRL963QkuSgMtE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YBI1vfZli9VoXKCAo95zv8eovAukA9Kf6Tf1OcR5EQCsVy5Ov5+H3Yd1sXLZPwVrT
	 mzWaiXRcXPnhFmagfSMyRgSxiMierOMxCp481BmdpZmMKtnyQF6CzZTnDTRf4bq9qk
	 WGSUMM/OFO/sqZjkgHg1ecm9hgcQKXlbqZ+NyG7CKCTKHJrWGNwOzE//XQbyf3hRbf
	 nGe/fmc0IsbrxByLgG/5TWT6l1IzZRXMe/f64EeeH432NrwpAc1Dm4sre04aH/k7S2
	 iHenpPyz1eAI5yMk/qSK2zjaArNiJ/A2zylWeRRNV6AT4rsy035muD3PEklt5vuUsT
	 2Iz9s18whvZOQ==
Date: Mon, 14 Dec 2026 13:00:45 +0000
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
Subject: Re: [PATCH 00/11] ASoC: mediatek: Add MT6983 audio
Message-ID: <140eab7e-5d69-468e-9216-a0c86bcd671e@sirena.org.uk>
References: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="VwPeQZtk5Wal3/fn"
Content-Disposition: inline
In-Reply-To: <20261213-aries-audio-v1-0-686258d9d0d8@yahoo.com>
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


--VwPeQZtk5Wal3/fn
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Dec 13, 2026 at 02:04:44PM +0530, Venkat Yadlapati via B4 Relay wrote:
> Audio for the MediaTek MT6983 (Dimensity 9000), on the OnePlus Pad: four
> TFA9874 speaker amplifiers on the enhanced TDM output, and the analog
> microphone through the MT6338 codec over MTKAIF.

This doesn't apply against current code, please check and resend.

--VwPeQZtk5Wal3/fn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsf6HwACgkQJNaLcl1U
h9DbyQf+MnuP6JnvU1aUkFnDTAEQlstEc5eZEM83DvIdvoZNzB9q6rACPKJXebGj
NfEX9JWpb71Csetcm16isiDLovjth1ycDWv3CutTyHvkkXwh6PI5m7Llih071Mun
/lNb81zd0M9YljondvCiiTlU+7MEZ6+IskR0c5zHzL9B+TB6rsYl+bQnMkvIIHin
J1fRGXbu1tqwp8pUOGBwaEK7FJT6mhctPzRRRrh1p0eBrGzcoKoMqH0v8SkVR1V8
NtTGepex2ybuslwgZSPXc4mp+2mGxuNgp/0JbcVjpY/ARKN9IBPtDpL5lSBNB6Cn
LJnO2z8YZUFf16Z8n1kWA/llonnZUA==
=Cqc+
-----END PGP SIGNATURE-----

--VwPeQZtk5Wal3/fn--

