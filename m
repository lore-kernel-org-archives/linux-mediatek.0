Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23BE606A333
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 11:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V/+0GYpi;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7QtqtVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ga+VlM06mfK2bBRwQo8g/nLxc2vcqgxtt8uz5YgyNIw=; b=V/+0GYpi8LjOz3asqx8zoolO08
	d9PtctvOlFijZ/rM2lQgyqGVdUNUokaocXnC0jklwaqupf0FdwL2VmDT6gz8kLfyFzAVu3PD7pUzo
	UavC+fczCubyWsLEbJc49oQ1iklZfJwhkwHPIRxGs7xLRKM3H89Rm5TkDTwSCghrBU3BIxamksCme
	VhZp89IRiLkZFNOA0PRSTYJ5liJqLHr1D+5qteYdv3ETe5VbCdM/komVXRQkcotfoXuWngB07dQfH
	HYjAZhcE3vptJ1AO7MoKcihf4XVG8PTgPzEoHlvT2jLeGzdju69wis1vz2W7XapaunGUJLKJhO1rV
	RpFCetWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xet3A-00000004krB-0Ldg;
	Sat, 19 Dec 2026 11:56:32 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xet37-00000004kqq-13xC;
	Sat, 19 Dec 2026 11:56:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B1D9C43232;
	Sat, 19 Dec 2026 11:56:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 166021F000D9;
	Sat, 19 Dec 2026 11:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681388;
	bh=ga+VlM06mfK2bBRwQo8g/nLxc2vcqgxtt8uz5YgyNIw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i7QtqtVHWTuzrm1nsEURwpLm8YMvrzmtfD8fAhexcKAsg1DubSumJUduHm6AOmfyA
	 vrqmETYrhTJlCnoyoTrcrRCdez4iSSmcC390pu9FCi3Bf23Di96iLUSLBMijywn7OY
	 XD90dBs+rY+o+W1bU1FDwe1IbfJGCgkHX7CbdQzCS7DpTdPbH5rDQAF7n4kXDv6DJu
	 Dw8jG+AdM8ZsIci9pU3q7DPzTj6t9NAkfCbOfxGWZYEIkANCQ22JE5QHlGRVKtMZSg
	 UuCxR/Wtp8E976i3XcuSbZzpHXhqWHwz7qU8X7CWvLoqEDTiEB5Q8wXslgjhROX+yV
	 OiaU7GjGz9BAg==
Date: Sat, 19 Dec 2026 12:56:26 +0100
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
Subject: Re: [PATCH 1/4] wifi: mt76: sdio: initialize the wait queue for all
 SDIO drivers
Message-ID: <ayZw6l4eeYvkXiaH@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pnr9RmP2SbQyf3Re"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-1-096e614051a9@gmail.com>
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

--pnr9RmP2SbQyf3Re
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> mt76s_txrx_worker() wakes up sdio->wait while the chip is suspended, but
> only mt7921 initializes that wait queue, so a WoWLAN suspend crashes
> mt7663s in __wake_up(). Initialize it in mt76s_init() instead.
>=20
> Fixes: ca74b9b907f9 ("mt76: mt7921s: add reset support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7921/init.c | 2 --
>  drivers/net/wireless/mediatek/mt76/sdio.c        | 2 ++
>  2 files changed, 2 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/init.c b/drivers/n=
et/wireless/mediatek/mt76/mt7921/init.c
> index 2a33c8f2a156..0c3d2f13df7f 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/init.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/init.c
> @@ -219,8 +219,6 @@ int mt7921_register_device(struct mt792x_dev *dev)
>  	mutex_init(&dev->pm.mutex);
>  	init_waitqueue_head(&dev->pm.wait);
>  	init_waitqueue_head(&dev->wait);
> -	if (mt76_is_sdio(&dev->mt76))
> -		init_waitqueue_head(&dev->mt76.sdio.wait);
>  	spin_lock_init(&dev->pm.txq_lock);
>  	INIT_DELAYED_WORK(&dev->mphy.mac_work, mt792x_mac_work);
>  	INIT_DELAYED_WORK(&dev->phy.scan_work, mt7921_scan_work);
> diff --git a/drivers/net/wireless/mediatek/mt76/sdio.c b/drivers/net/wire=
less/mediatek/mt76/sdio.c
> index 3aab588eb87f..e37f1531ced0 100644
> --- a/drivers/net/wireless/mediatek/mt76/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/sdio.c
> @@ -656,6 +656,8 @@ int mt76s_init(struct mt76_dev *dev, struct sdio_func=
 *func,
>  	u32 host_max_cap;
>  	int err;
> =20
> +	init_waitqueue_head(&sdio->wait);
> +
>  	err =3D mt76_worker_setup(dev->hw, &sdio->status_worker,
>  				mt76s_status_worker, "sdio-status");
>  	if (err)
>=20
> --=20
> 2.56.1
>=20

--pnr9RmP2SbQyf3Re
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZw6gAKCRA6cBh0uS2t
rL65AP4wrW/mCxfYRxXsvUdkEMYhvW1vZdo9m7UrY+bl21oSUwD+I/TAuns8Ro3N
VfuczpuUNTCkP5yjLW0B62A0YmkYjgA=
=I3fQ
-----END PGP SIGNATURE-----

--pnr9RmP2SbQyf3Re--

