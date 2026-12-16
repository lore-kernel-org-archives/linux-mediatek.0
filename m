Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6501E606A322
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 17:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXo5EUMX;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KV3EhK9Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=MwCCH3Ml54SiXm8u/VQK6FwYDT9i/Upn64JNP5FtEIw=; b=qXo5EUMXP0e4on
	JSc0Ff9PncOxWder2PJRoTnL4HDIpW7F0C8DjNx2T1cPZCxhQfy2kBzepdTV9hKgkLSZQ4wWJeX0I
	cNYcTM2R2lpgCKlW8ngX5xuz22zm0X2e046JLNbiipyKqjFmw0FTUtKhgpw4RQhY5IewY6LYHSdpE
	crz1d/pgUnWCSzAMV6FrN0nmrBKQNazLbgAD2sskvjMr4hvtPa8lob1pjKDap94pCQ4s0PmH16mbk
	Lh5/Q0Ou4nyI+PzRBOW7ESVhL+bgeKZ+CnhCDmQ3lcgOw63a3Z4U7ffMTieLF1IbVQJ7Rd7m/sSB9
	eo3To/M+bGGnJsy7li6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsWo-0000000EagI-2TFI;
	Wed, 16 Dec 2026 17:10:58 +0000
Received: from sonic305-20.consmr.mail.sg3.yahoo.com ([106.10.241.83])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsWl-0000000Eae3-1oy8
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 17:10:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797441050; bh=MwCCH3Ml54SiXm8u/VQK6FwYDT9i/Upn64JNP5FtEIw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=KV3EhK9Za1kOhaqscJuwsB8rgvOuXEyij5nz68jNTto1ezo1k3/rMdaGd2PwaZMA/xzslJxrebt
 1mMpDEXG3TvMIflhX57RbvQWGRA1xmNV2cj7t5CUR7Y36z5+eDFBfz6npsrZKL27l3OSsT2Cypg/q
 IGt8EbzSZvQC6ichxznjVDHb05Elk7o4CuIX6jtMwFipiHMKjJjdALkwUz388pSYXUnEERGC0hRds
 nhbpNIo1vCVEwUGVAfRaqqxXdEAcKr+nA/L6wGH9rMnC25b6RsQMObekVH651bEhIWCHpfnWxWO5f
 uSx3O9dnpUeUKdIzOfDRytqIIXfXx9dFj0zw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797441050; bh=faRV96mo9GsAYaQnSpEQGo9Eg7VLnVzyacC6GDoHec+=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=L8aWmlSU6Gx16PhCaCX0wP84MSB
 nAi9bS2iRjQo2+YXsjU+8r0VyGoVh2iU82WXTZvvZVs/wNqb8fN15HHpgF0i/5KnJOIkloz0qlEfM
 5Yo0nt7/BOmQB5xcbaxWnY8GWYEK+KAZqiVeGQ6yB3OXsdG0hEf2l73eH7F7rOBe/RraWs31HNwzs
 DavjkqlhGt7iOERdv2n3w4domyWoOOipeKepEjOhE4hM6XIKwPO4qxVkgjconkLMLbVoe8kaR15ud
 UhViQkGwFkz0eeQhKV4fSAuBDGgYoX9zy8xoyNZWE5JL9YEX+fT8EB4Mazdn4Wf780px9XB7Qowlr
 69G/0hg==
X-YMail-OSG: 99hjM5AVM1lTbAC6ZRSfqnAwY1SB2hAxCmOEqHUavNSFAMmilzHmbWKiq.RRUNi
 RtsszR19JhsUENYupj.ixLsjsyprkxOMGgnIVl6zbvwBfqGvyzLRFnbmq3opqqG3jSWcFZnTVNkB
 WGXMaWESnMJ7ADJuiCU9QxxQu5HFakVyp4iHKAsRM6gDgaYEsIo5ginFixyqAmQ1DHKXfWNS0p8h
 7d2Tq.Z4SNUX_xY8ZkOlXcxnouUFRf6hviBJ0oASMmKuwJ.rFzlTiIntSneazAMhYc5.1sr6BjQF
 h53mmfqccvF.LyhAGS.ypvguo8YVTOSzq7dnBr965zXXRK8AOEIPTF7RF1DDLW0yMZhLt82c_JUY
 7JNN3EPWpuqRq6Y61xfcAEJGJzqjmwyKnZ.fULQ8Q82iNwcSMEV0BspeSm8jYyrDzYMNf_O588.U
 QlA2BlRzMqkvjnrjIYguyaiAcVEh3hmT3LI_HveLLE1C4NBMu7kk.TfI6oJ1uZS6p0z4McENeMHm
 TBJUB7.srM0WIe9wUL6X9dYuxWpVS_cVyNy8VHeUa2jgpy0YevKyJotK4wlSvfkv_KZjRgSnaYiP
 zAVzpvlJ9HZMlEEwyWR1Qgg5.sKpkf3ljMNFI7y3Jt7GWTZEoq966UB_jAdg3HmNxx06m5yNAaAj
 oJd8W_7XBIKqK0zF7JeXG6.yz3QjiKwHaBqNrGpl27M4ax1JwoYppfE.lnZVlEVmF4XBFk30RGGU
 Nej3uRFBNnPygn0vKyD6bXBAe3UIS5lMkRlQ05qixIqi8ShYGAp.9IlrwJ8v27kO81qbNvLDXfXn
 dBSEWCYS8PUbnqtRhpg246gJ2TorPHRoou230NRaaxxCblCtpkdKVFENOBgKZGP7mPH1LmEgR2EY
 DwmkHasaGyuYjRRh.fYlCJOTMXYkzvYhrtSgtCilCavI66OmOy0lCwfH4iET_yxEwormufJYlSBJ
 dXdp5H3uObYBqLdB6EPbbAVV4XAtYA4nYj._irfiJFZ8CXJD2aiKfmGofRcXb0Hs7U5DcVIni_JD
 9AFEK69feNM2hiD4uMxo3BpsBPd5f5MrhvU6t_jaxD8sumZ3s9sNmUh03lmCxqno5u2.M0XGddzf
 Tr1Cp05ygjfiLwiVxawV8Ehqas.MYOTMezYOpDREaBmuhdHdoJOc_er.sIeWQTJApUMyELGolHdG
 3buU32C_9Nukfd3w2tsjeqDDe8YUVyYKcOF6sj6bAAmhME2Kmdvzd_o6Fma5mS.RAfKBSGSIDNMZ
 AvtETbEbLer0W93b4NqzPmC90rVmm5Plpi.W9L3H1FVf7WA8_1xew4ZWB4KNrHxw22HP3at.OBOS
 1tsm1gCHKwP81PBJzG64xpCBlwYdTVs4rlc1hWmZ3WZ1kKMdmSZ4VPBFOIjjm6HKSETKXtnNILWD
 8OgcJUahr4D3pmYXMPU0RfQ.eJFiccy3umkOMr9K0k8uvwl9xu16O.4gOFPkAFuKQgXWNRyCZaQi
 aIO6pal00NO4qKeIjFu0iWadctuCZwfqHgE4CrUGBzS2R8H3gFelaQtUzVoD1B2Wnp_F_9znjmL_
 uF5E4BUtYgUBo5f4tMN9_y5CIl0tYN5kqUbX5Wn_WK1pk5QkTlsrUJtV9SCLHn7bhdyHG6PCbSY9
 NUennnVMQsWHD1F8AUcGz4dMalXmhWBhpzCaRDI8.mdK3yv8QNkjxBN0rhYN8H0kMCx2liCtpnjc
 ohOJuYhaX3TIIO_MSaDivGtg_qv6V5wnTrzwG9Sks94bjYk7cS1nPUrxAwmaT1sm9dLPBVm1V5le
 cyiQ3xlYDEVW_2140FMhj9blhQD7ooFX1ew5YZlyLiUh7I4YhloNMFfwFyp3cPrC4dn868JMStPn
 FwQpThQurzYiMB2SL6yd4cRgWwl5lb4V_gHniJJKlLQnO8zABw0Vhcx2sFLbxs45QtYMeK6qxS0R
 gh9oY3e4SQ8yOrG95dMA0vjxcKqdfPLOqbKfj1kT9woNiShecL3.P5YJeGDZ2ci7A9h97PB63IMD
 fvIYJ8Kd.OR2jGx1_QGyaEqMNJ3eVFD8kp_tpwL1khgy5r.b8s3InvXn_4IauXNaFopBkoBTSxc9
 uOWtYncUnKf6cZWkLFBzQObX5.eU09aU9y85Gm_wakTbqAbSKf80ft3fOxXZiX9FR1bjigxuYfaJ
 IWv1hbeQFO67HF4m4cV8jXhPkKQjABp4.KqS295IfL9QtwtM0VzsGqXAXhpsIT8Bls8LBKeEVeg6
 jv2osxgRKBDJbMLGsYWBELJY-
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: 8586d0de-a8e4-44b3-ad1f-ebde32dc816b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.sg3.yahoo.com with HTTP; Wed, 16 Dec 2026 17:10:50 +0000
Received: by hermes--production-bf1-8768df57c-qx9wx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5545aea31fe5f24d82a9042cfa936d13;
          Wed, 16 Dec 2026 17:10:46 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: David Heidelberg <david@ixit.cz>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Jiaxin Yu <jiaxin.yu@mediatek.com>,
	Shane Chien <shane.chien@mediatek.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	bui duc phuc <phucduc.bui@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	phone-devel@vger.kernel.org,
	Stephan Gerhold <stephan@gerhold.net>
Subject: Re: [PATCH v2 13/14] ASoC: codecs: tfa9865: Add TFA9873 and TFA9874
Date: Wed, 16 Dec 2026 22:40:34 +0530
Message-ID: <20261216171035.337836-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-13-1bfa21fab238@yahoo.com> <bde7e207-469d-4bbd-8c5f-dbfe88fb253c@ixit.cz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_091055_784416_E6A265FA 
X-CRM114-Status: GOOD (  12.01  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Wed, Dec 16, 2026 at 05:22:39PM +0100, David Heidelberg wrote:
> Do not list names here. Just say TFA1 here (or group of the codecs), if you
> don't everyone who adds additiona TFA98xx something will update it.

Agreed. v3 says "NXP TFA98xx mono class-D speaker amplifiers without a
DSP" in the header and the module description. These chips aren't TFA1
(that's tfa989x), so I named them by what the driver covers.

> use C99 where suitable please

Done in v3.

> Two inherited for cycles, would it make sense to call it a function here?

Yes, the profile lookup is its own function in v3.

> Looking more and more at it, the tfa9865 could be renamed to tfa98xx or
> something like that. IMHO unpleasant to read, but maybe it's just my OCD...

I'd rather keep tfa9865: the driver, its Kconfig symbol and module are
already applied under that name, and tfa98xx is the name of your RFC
driver, so the two would collide if it goes in.

> case 0xa, no need for extra zeroes I guess.

Done.

Thanks for the review!

Venkat

