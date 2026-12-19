Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CE5606A333
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 11:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zeFJjXdH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ARXrxour
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EQmc648uidwXDRo3v7pQEE3AYcJrkvKGz2uxuE+05b4=; b=zeFJjXdHUxIZveUFjSX1U9Nx79
	uI/66EiyHs6o7Eyv/uGJkS/Uex1xIzmPVRvZr1dRZutrrFz8gzMpFut/2uGSErFoSc8Y7jA4VdW1G
	LPkqc5cXXoZUhn8w/+g5GYO2lddzmGsxnvRMRtPaj7RY4B8i/zG+mLptJy2abOxGqniEtHn3GSOWp
	/QMtJu14d6qE88+zMcKW4MSkpgomcKDOrule0XNcTk14cTmBeZmPTfkbD7K1xcYxXRfTgqTlw2dCA
	UVpJ047qP5Ibn3k9mrpmRk8lk0zeh4aqWRacjcMki1UfPXpB4Fd22P/oUucKe7me/ibbZ4A6z1GTH
	ko8HtPIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xet4h-00000004l07-23e7;
	Sat, 19 Dec 2026 11:58:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xet4c-00000004kzg-2qqv;
	Sat, 19 Dec 2026 11:58:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B69DE60214;
	Sat, 19 Dec 2026 11:58:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5F901F000D9;
	Sat, 19 Dec 2026 11:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797681481;
	bh=EQmc648uidwXDRo3v7pQEE3AYcJrkvKGz2uxuE+05b4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ARXrxournlgbVVAFtjrHq/GAuhKy3+Y3ILOUmIPst7PAV88abiUNN91KyTUmz6gF5
	 2ji1trbygC8LueZj+YtmfT/N4q8LK886dM0JxhjhVucPnridYGjoy/7cx7Xl95c8EK
	 csW/B/l7BMr+GjoQVK7u+fo34FU0awEq/EhfCuCo6ximd935gtqEBc/6uPXWEXlbBt
	 UR97rCVlW5iFF5eLLztSB+mRaooasI9pqB2GoKERCtv6e3QsYVGVspH3dhmNOlhCj0
	 HRC5ssCSklY1Z9QhkH464DQh8PlTZRAEnFe1iuqimM3IEWZ1T1bxLSHyhaZdIX0Dzb
	 Yc9RA1w+8njcA==
Date: Sat, 19 Dec 2026 12:57:59 +0100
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
Subject: Re: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across
 suspend
Message-ID: <ayZxR_p67epCvZUO@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="JfyikwhWqINxrKqM"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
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

--JfyikwhWqINxrKqM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Dec 18, Ryan Brue wrote:
> During a WoWLAN suspend the TX worker keeps running and takes the chip
> back from the firmware. Every MCU command in mt7615_resume() then times
> out after 20 s, and the resume hangs. Park the worker across suspend, as
> the mt7615 PCIe driver does.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
>  1 file changed, 11 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/sdio.c
> index 51cfd5951cc5..3b40c4be089b 100644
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
> @@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
>  	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
> =20
>  	err =3D mt7615_mcu_set_drv_ctrl(mdev);
> +	mt76_worker_enable(&mdev->mt76.tx_worker);

why not before mt7615_mcu_set_drv_ctrl()?

Regards,
Lorenzo

>  	if (err)
>  		return err;
> =20
>=20
> --=20
> 2.56.1
>=20

--JfyikwhWqINxrKqM
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZxRwAKCRA6cBh0uS2t
rNniAQCZVRQVBmBLWuRDwsfII3rhl0E2Lx77ZF09dY8UJfi9zwEAzqGTeYfjXjuY
hdOKglRY+WLxSeP0T7YVBRYDMpCjigk=
=hSjI
-----END PGP SIGNATURE-----

--JfyikwhWqINxrKqM--

