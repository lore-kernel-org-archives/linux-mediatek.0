Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DB8606A687
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 12:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DA49Tzaj;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FajCA4dH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yVPnI5nDyOtZzGqwUXLuJUzDqAVS6fmva2KrtL8VL6c=; b=DA49TzajsK2V2RWvW04lVtylTR
	a8zLkVfUb/lJdzmTwSPHGJnxTdRPq+BvZBd+GK084Z+kznOdNS7pfhfOSS3VDozmK1bvpGwvaWk1e
	TAw52s/5jK4RV3d+wAPcFIwAEWhnxdiygHVzrUZ5Nblxuv+0+KH/Ogf8uRLTXLjWtdRbt2f7n871j
	9kbO6OY23xV0pwssu3Eyqludln522GtORKKQkEViNgLGNNg39B5H3AHxN1VuW7pas1fwcyde0Sti+
	YQetwETe5tdXsBcm0j+rKdPxDNctGco5Lrz4qfqirNw4CLYD1xqyteqvR9OU0i6mHn1PA7s28GyML
	gF62Lt0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBa-00000004lQa-2jv0;
	Sat, 19 Dec 2026 12:05:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetBY-00000004lQK-2DR7;
	Sat, 19 Dec 2026 12:05:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A470060214;
	Sat, 19 Dec 2026 12:05:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02A91F000D9;
	Sat, 19 Dec 2026 12:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681911;
	bh=yVPnI5nDyOtZzGqwUXLuJUzDqAVS6fmva2KrtL8VL6c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FajCA4dHegnihxIt9UsV2J3ck8e1M5dqn0UkmkLSpZ5Tll/3LPP6MLYXGrLm6NfGm
	 C5WfIUVk6FVniFO6sQBXSbgh3/IiEQ6Hg8HJgIJUFKGzhNirvoMG++6hMvwGfrcxQX
	 sTNPISdXZ8c+mXo52MUFFrNWuVGNEHp8KQGH4miS627kUbc1HczkX6y1b3nNkQY7Yc
	 b+KvagcqOcVlj1Zrz8qclz5LL6o0G+R7OeAFBkX+H/FFzD7+0nDEXKlwMtXMbPm2Bh
	 uxREdn8WGEsjAcKsFB57NfMUadmj+QaQq4CCfbHvHbE/qTKt7xEuqM3SIhnIBEMesM
	 bpa6n7kt6qMqA==
Date: Sat, 19 Dec 2026 13:05:09 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Wang Zhao <wang.zhao@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
Message-ID: <ayZy9Tu-5w2Cd1CY@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="LtkpPEIptphO9hW/"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-4-096e614051a9@gmail.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--LtkpPEIptphO9hW/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
> unparks it. After a resume TX status data is no longer processed, and the
> next suspend warns in kthread_park(). Unpark it, as mt7921s does.
>=20
> Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes S=
TA association fail")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by:  Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 3b40c4be089b..1423d00b1fdb 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> @@ -243,6 +243,7 @@ static int mt7663s_resume(struct device *dev)
>  	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
> +	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
> =20
>  	err =3D mt7615_mcu_set_drv_ctrl(mdev);
>  	mt76_worker_enable(&mdev->mt76.tx_worker);
>=20
> --=20
> 2.56.1
>=20

--LtkpPEIptphO9hW/
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZy9QAKCRA6cBh0uS2t
rMNoAQDhTIAXvhqe041vVz3gE0f5L4smkAlMnAyBqPUJvIeI1AD/Ud1BELR9EtRF
GUxq0mNLDLf37ZOlc0R7OD13npw2KgU=
=+APx
-----END PGP SIGNATURE-----

--LtkpPEIptphO9hW/--

