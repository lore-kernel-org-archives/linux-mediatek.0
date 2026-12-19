Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E002606A33F
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 12:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CxZ6zVq/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJw9aaEk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qcYVLNvmNmzpU7lArnFczuT8j8h1pVRzRUbSSFCUC1w=; b=CxZ6zVq/uw3bKk9Dn+3DQ+AEBO
	AOASeQSaKwtQJg5tiIekEd3/YZGzickQkPLaTqTfBazpTgast7sgL39fVsrke7QeSe3ojEpAGIVlE
	Dxuv7fp44LAuR9SuAA2f+BX3+9K66FRJwIjSJoaf1EGrt7g7FA0ewiwYh8uNRYCf90o4Akys9LWhg
	5Pm5KDxaSzcPhCoichTLqzEDZxOmRbxTs7AjCE1hIUBQ7/xQxgTvo9CPboBd4Ss+wM/mlDUauHLYx
	N7MCfgLuAoxZjDuCSS8r/huZ5PFW0lD3qX206pUqys7ffQrwYwcFmMIILT1iLlzQMqHQdV5AVVvD3
	2mvWz9mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetFh-00000004mqH-109G;
	Sat, 19 Dec 2026 12:09:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xetFg-00000004mpy-2A0a;
	Sat, 19 Dec 2026 12:09:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 362D54164A;
	Sat, 19 Dec 2026 12:09:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9033C1F000D9;
	Sat, 19 Dec 2026 12:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682168;
	bh=qcYVLNvmNmzpU7lArnFczuT8j8h1pVRzRUbSSFCUC1w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YJw9aaEkEExF94WeLISHIZmaF7NPNcqVoBvPv/9Ec0HDknJZoOlpkz8GqNrphuGhe
	 l8FA12bSe91wuLXm1AKOepFcJKX0qa+BRIfTZeA6aEMP6Onr0ndqV7/wz8fuUVR7PZ
	 n1pkbOSmfaK7MYUG4+Ysb9D0T0m8IvnA2Bdd4dhqu8dItXF++6dOFkSBLg5u4U7oGM
	 AfMRkmMuwL0Gmcw/HTTZx007/5Mg9+vokBtFSGj7vHZ+osNJZg/PASV6lgZE1sfuro
	 /ZWqppZ28AwwnC5Bouw9eF1jMdTZrJrM0lpU7VOuXxuLgSxptBvCTV4W/ydIuTwGDL
	 sb4yzIO0xUacw==
Date: Sat, 19 Dec 2026 13:09:25 +0100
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
Subject: Re: [PATCH 3/4] wifi: mt76: mt7615: keep the rate and stats works
 off a suspended chip
Message-ID: <ayZz9bgASf9vcxqi@lore-desk>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
 <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="pEJc3H0NL1q2syYd"
Content-Disposition: inline
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-3-096e614051a9@gmail.com>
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

--pEJc3H0NL1q2syYd
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> The firmware doesn't answer MCU commands during a WoWLAN suspend, but the
> rate work and the SDIO stat worker can still send some. Each waits 20 s
> with the driver mutex held, which blocks the resume. Skip both while
> suspended, and clear the flag if the suspend or the resume fails, so that
> they don't stay off.
>=20
> Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
> Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
> ---
>  drivers/net/wireless/mediatek/mt76/mt7615/main.c    |  4 ++++
>  .../net/wireless/mediatek/mt76/mt7615/usb_sdio.c    | 21 +++++++++++++++=
++----
>  2 files changed, 21 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/main.c b/drivers/n=
et/wireless/mediatek/mt76/mt7615/main.c
> index f526e86021b2..f6b92022937c 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/main.c
> @@ -1288,6 +1288,9 @@ static int mt7615_suspend(struct ieee80211_hw *hw,
>  	if (!mt7615_dev_running(dev))
>  		err =3D mt76_connac_mcu_set_hif_suspend(&dev->mt76, true, true);
> =20
> +	if (err < 0)
> +		clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);

this can occur just if (!mt7615_dev_running()), right? Please add it in that
block

> +
>  	mt7615_mutex_release(dev);
> =20
>  	return err;
> @@ -1319,6 +1322,7 @@ static int mt7615_resume(struct ieee80211_hw *hw)
> =20
>  		err =3D mt76_connac_mcu_set_hif_suspend(&dev->mt76, false, true);
>  		if (err < 0) {
> +			clear_bit(MT76_STATE_SUSPEND, &phy->mt76->state);
>  			mt7615_mutex_release(dev);
>  			return err;
>  		}
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c b/drive=
rs/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> index 9525d8062b44..2a838eb30dcb 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c
> @@ -128,6 +128,11 @@ static int mt7663_usb_sdio_set_rates(struct mt7615_d=
ev *dev,
>  	return 0;
>  }
> =20
> +static bool mt7663_usb_sdio_suspended(struct mt7615_dev *dev)
> +{
> +	return test_bit(MT76_STATE_SUSPEND, &dev->mphy.state);
> +}
> +
>  static void mt7663_usb_sdio_rate_work(struct work_struct *work)
>  {
>  	struct mt7615_wtbl_rate_desc *wrd, *wrd_next;
> @@ -145,9 +150,13 @@ static void mt7663_usb_sdio_rate_work(struct work_st=
ruct *work)
>  	list_for_each_entry_safe(wrd, wrd_next, &wrd_list, node) {
>  		list_del(&wrd->node);
> =20
> -		mt7615_mutex_acquire(dev);
> -		mt7663_usb_sdio_set_rates(dev, wrd);
> -		mt7615_mutex_release(dev);
> +		/* MT76_STATE_SUSPEND changes under the mutex: check it again. */
> +		if (!mt7663_usb_sdio_suspended(dev)) {

I guess it is enough to check it inside mt7615_mutex_acquire() critical sec=
tion
since MT76_STATE_SUSPEND is set holding the mutex.

> +			mt7615_mutex_acquire(dev);
> +			if (!mt7663_usb_sdio_suspended(dev))
> +				mt7663_usb_sdio_set_rates(dev, wrd);
> +			mt7615_mutex_release(dev);
> +		}
> =20
>  		kfree(wrd);
>  	}
> @@ -157,8 +166,12 @@ bool mt7663_usb_sdio_tx_status_data(struct mt76_dev =
*mdev, u8 *update)
>  {
>  	struct mt7615_dev *dev =3D container_of(mdev, struct mt7615_dev, mt76);
> =20
> +	if (mt7663_usb_sdio_suspended(dev))
> +		return false;

same here.

Regards,
Lorenzo

> +
>  	mt7615_mutex_acquire(dev);
> -	mt7615_mac_sta_poll(dev);
> +	if (!mt7663_usb_sdio_suspended(dev))
> +		mt7615_mac_sta_poll(dev);
>  	mt7615_mutex_release(dev);
> =20
>  	return false;
>=20
> --=20
> 2.56.1
>=20

--pEJc3H0NL1q2syYd
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCayZz9QAKCRA6cBh0uS2t
rBLaAQCaC1SnAzDXdIkjGf8HNB2QW836qL3wwLz2E6YEeH9VKgEA9BuNqsMhEgoD
PS65DOwsrYZNM0EP6uQFsIctpMLo6ww=
=k0q5
-----END PGP SIGNATURE-----

--pEJc3H0NL1q2syYd--

