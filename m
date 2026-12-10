Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74073606A331
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 08:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2Jr8Fpah;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzJa5M1h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dZGEPuyakvWDe7wMZ938t9DbcI9w8MMSYRQeQ04hjks=; b=2Jr8FpahntG14oIXuG0I1pwgq9
	JLWSs6EgY305pvCkZmjBEljasfzaJlci30InEin+SulFf7IQIdSqnPc0/GRWMVu94SmeTlNwB4Cfv
	lZSUfbnsdTv6BwmrUzjLVBD92Qrp7i4ai8fKMRw/SVZR444DexBSbU5r2CsGqljM84Nzq0r46WC9g
	Ei3S8CopQM0emSK2N+Y/DSqXM/YtqtU64EfArtHWTwNLF56oUcBjPWnmA6rF9G3XXdTMX5s8L3x7U
	gcGgZzqeCABLG1SkWt6iXtfC9cCW7eYwk+YHgVMDpfZI8NN8wPOhVbWCxXin9GFI3BswLWVmOfSHz
	SuY/VkNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZJL-0000000E6nr-0oNB;
	Thu, 10 Dec 2026 08:15:31 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbZJJ-0000000E6nA-0Pe8;
	Thu, 10 Dec 2026 08:15:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C235F43254;
	Thu, 10 Dec 2026 08:15:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260411F0092B;
	Thu, 10 Dec 2026 08:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890528;
	bh=dZGEPuyakvWDe7wMZ938t9DbcI9w8MMSYRQeQ04hjks=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XzJa5M1hvbCOqUeKNKYw07XHtyXZKf5JOHLMcBqFEnSY0IWTQDOj0wxnhOmBRIGQR
	 Qq+7PXZBJ7Dd2Fm2WNzvriIwfFUScp6xgeyaNiVrOBoGTi/tV+SCv0Y2Ml+EoXM2S/
	 N+0d8Lv0/j40tieoqGJA/NjEjWNimmjT1j43Ctcz+7lL0/loy2n3msTUlUg4IQR5cb
	 zekyEIqHj+C01+WKbkk/lDerSzO2DYkfzpOpfxWGeQf4OA3FhedwtKiAI6et40K2B/
	 lHJA58kK8UazZiFucq+pP6NSAWQKfVV19DkFhbZSS0zEv7dFor3r5HwBLclY4ImSxZ
	 h/4MHFpgIzyCg==
Date: Thu, 10 Dec 2026 09:15:26 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Rosen Penev <rosenp@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>, linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with
 a bad FCS away from the station
Message-ID: <axpfntEUnHoayqIA@lore-desk>
References: <20261210001619.110708-1-rosenp@gmail.com>
 <20261210001619.110708-2-rosenp@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="keKqiefmRF5hxnrL"
Content-Disposition: inline
In-Reply-To: <20261210001619.110708-2-rosenp@gmail.com>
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

--keKqiefmRF5hxnrL
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Frames with a bad FCS are only received while a monitor interface asks
> for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
> RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
> their WCID and marks them for block ack reordering. mt76 reorders them
> before mac80211 sees the flag, so a sequence number from a corrupted
> frame moves the reorder window and makes the good frames after it look
> old.
>=20
> Don't look up the station for frames with a bad FCS, and don't mark
> frames without a station for reordering.
>=20
> On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
> interface with "flags fcsfail" made the AP lose 3.3% of the pings from
> the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
> are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
> 3.3% of the UDP packets were lost, and none with this, while the monitor
> still received about 3000 frames with the bad-FCS flag in every run.
>=20
> Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
> Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
>  1 file changed, 13 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/n=
et/wireless/mediatek/mt76/mt76x02_mac.c
> index 158aa356b710..2a9b51c8e251 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
> @@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, =
struct sk_buff *skb,
>  		status->flag |=3D RX_FLAG_IV_STRIPPED;
>  	}
> =20
> -	wcid =3D FIELD_GET(MT_RXWI_CTL_WCID, ctl);
> -	sta =3D mt76x02_rx_get_sta(&dev->mt76, wcid);
> -	status->wcid =3D mt76x02_rx_get_sta_wcid(sta, unicast);
> +	/*
> +	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
> +	 * interfaces. Keep them away from the station and its block ack
> +	 * reordering: a sequence number from a corrupted frame moves the
> +	 * reorder window and makes the good frames after it look old.
> +	 */
> +	if (!(rxinfo & MT_RXINFO_CRCERR)) {
> +		wcid =3D FIELD_GET(MT_RXWI_CTL_WCID, ctl);
> +		sta =3D mt76x02_rx_get_sta(&dev->mt76, wcid);
> +		status->wcid =3D mt76x02_rx_get_sta_wcid(sta, unicast);
> +	}
> =20
>  	len =3D FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
>  	pn_len =3D FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
> @@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, s=
truct sk_buff *skb,
> =20
>  	mt76x02_remove_hdr_pad(skb, pad_len);
> =20
> -	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
> +	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
> +	    status->wcid)
>  		status->aggr =3D true;
> =20
>  	if (rxinfo & MT_RXINFO_AMPDU) {
> --=20
> 2.56.1
>=20

--keKqiefmRF5hxnrL
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxpfngAKCRA6cBh0uS2t
rOj7AQCeXc01LbzIuCUcQUsQ7syRISpIrQ8m7BEJMTqFnzPpWAD9Fru4WAZKVk7H
nBQ1x+jEdgj5NfW4dLQn6awVXuu7Fgk=
=2pgD
-----END PGP SIGNATURE-----

--keKqiefmRF5hxnrL--

