Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81ECE606A321
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 09:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dc2WTyfA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JPpK70rL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CqRxQCMa3YMMN9F8weaoflVdwFZRL2hyuoRltax+O9A=; b=dc2WTyfAUof+KZHRGBLSvKDOWI
	Wf7Pm9qliD/r8IuUXTL2OSYDpCzXToF10eMMhuGBOqjJOHcl/rbv2SDmkDJqLD+7QEIjHYBefDNjU
	6HQ0Y78bAPLxMCWg3yhq8B2mZ+wP3zhlKIpEFlSkLif+DzYMdyZKK13tOacPgsl++ysxz64lNuo0J
	ZN3xJSTEty+9WyVd5g39qKN9VkxYocpqtwydm/EO5FToAlGXt3s61mfjYD+MPut/yqPp+BBZ5SVj5
	Pl0fYY43ChvletyPl2Qj2kGV1Cue5YXJ6EUCniYbKGHON7V995NbTkRm91nS8uzjIRZqXTnSKiuCL
	hqawKc0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNrg-0000000HFoI-2Wcx;
	Sat, 26 Dec 2026 09:15:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhNrc-0000000HFo0-1yJ7;
	Sat, 26 Dec 2026 09:14:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E924F43433;
	Sat, 26 Dec 2026 09:14:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6CC1F000D9;
	Sat, 26 Dec 2026 09:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798276495;
	bh=CqRxQCMa3YMMN9F8weaoflVdwFZRL2hyuoRltax+O9A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JPpK70rLCqJ0a0Wh+ot3RzvrBkTYXiZW0BZeYEa3ldWgEG7MSRqny5I7xEGF1C1Ta
	 fdDkmUHGAhBxSezlgArmYU8fBOeU41QqDh1U01DmM73zlf37fOp1olRDSBZVKI5yrp
	 EykfDeZcHpBFFnIzPSFHq+h1iNoQiA/+wzUYtkS0lDy2pMgfUGTyVx2wlECj4HDoVe
	 rp9cnCJYAGka8mt5nHSdN0U9Z3mlTv4/EViAd0bZtUgfgY6Jw4RxZ2F2npSsjeeRxe
	 aE4LR0qe6XihXq2O8k3tM6W7vIqOUvo94LrSz0F+nCVw8wyiAJNUI5ISumtU41EPxD
	 5XJLXFXEhJpdg==
Date: Sat, 26 Dec 2026 10:14:52 +0100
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
Subject: Re: [PATCH v2 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Message-ID: <ay-FjKKCMPSlu-5G@lore-qca>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
 <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="fR42qCXUSlmaNlRB"
Content-Disposition: inline
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-2-1ee107d895d8@gmail.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--fR42qCXUSlmaNlRB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> During a WoWLAN suspend the TX worker keeps running and takes the chip
> back from the firmware. Every MCU command in mt7615_resume() then times
> out after 20 s, and the resume hangs. Park the worker across suspend, as
> the mt7615 PCIe driver does.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 51cfd5951cc5..c4806723892f 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
> @@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
>  	struct mt7615_dev *mdev =3D sdio_get_drvdata(func);
>  	int err;
> =20
> +	/* The TX worker would take the chip back from the firmware. */
> +	mt76_worker_disable(&mdev->mt76.tx_worker);
> +
>  	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
>  	    mt7615_firmware_offload(mdev)) {
> -		int err;
> -
>  		err =3D mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
>  		if (err < 0)
> -			return err;
> +			goto restore_tx_worker;
>  	}
> =20
>  	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
> =20
>  	err =3D mt7615_mcu_set_fw_ctrl(mdev);
>  	if (err)
> -		return err;
> +		goto restore_tx_worker;
> =20
>  	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
> @@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
>  	mt76_tx_status_check(&mdev->mt76, true);
> =20
>  	return 0;
> +
> +restore_tx_worker:
> +	mt76_worker_enable(&mdev->mt76.tx_worker);
> +
> +	return err;
>  }
> =20
>  static int mt7663s_resume(struct device *dev)
> @@ -234,6 +240,7 @@ static int mt7663s_resume(struct device *dev)
>  	struct mt7615_dev *mdev =3D sdio_get_drvdata(func);
>  	int err;
> =20
> +	mt76_worker_enable(&mdev->mt76.tx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
>=20
> --=20
> 2.56.1
>=20

--fR42qCXUSlmaNlRB
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+FjAAKCRA6cBh0uS2t
rCJGAQCcB++JzhGPpuTmH2i4DZkM7i5oMxIdanBOkFOZpHX0HQD/dHn1h09f0wK6
niSs2pdwzo0Dj9JpZWe/+5vV5pM18Qo=
=HtiU
-----END PGP SIGNATURE-----

--fR42qCXUSlmaNlRB--

