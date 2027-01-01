Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418B2606A684
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 14:47:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xi4IMPSb;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m5lx/Fjw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CNPpxdonDjpWOIgcP1mba7XF8d0y1+UqPaJSM1wSOvQ=; b=xi4IMPSbh4D4ol5WwJeP9uG8JE
	z+S7u5cKGL6HDG40UFVk9GsjuEWnhElTTbXQhSQthsQjqq3LnxzO6raz8YzUBRKfmRyuKy41J9rRC
	0tBnZuqSPfjqIFq1QyrgJQrrK9Jdmg4la43otHLbhzDxZDhkg+fFcs1Rv/NgEvwtoN9J5UQYCu5s/
	BuFDYxZGccnAodtxDODWt/OYH+QBdGNrVABYhoTRmFQwIfCjRygiMhyG5D/THiTxkLgymzbCde2TG
	CqE0DPSpI9pkshRtc48pAFgu91PY88T7gxATckkeIg0TO5JKT7E+dR6HnIbIIOh5a+6CPJ/y/n0zD
	5Qfz65Yg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjduv-00000001Zl7-41r3;
	Fri, 01 Jan 2027 14:47:41 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjduu-00000001Zkq-2G47;
	Fri, 01 Jan 2027 14:47:40 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 981E0609EB;
	Fri,  1 Jan 2027 14:47:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78BED1F000CA;
	Fri,  1 Jan 2027 14:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798814859;
	bh=CNPpxdonDjpWOIgcP1mba7XF8d0y1+UqPaJSM1wSOvQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m5lx/FjwWL6C/eipKDPCRH8aQ6+JOVT9lEnh44U42mv8W8ZQxYZ7LZQsjQgg4eu1k
	 MUiENT62+aZ3GrIH7p8IUuagzN0SNStNAaYWlBL3vrAEsTc89HtqmudHnH4GJTw2Cx
	 0Bt8d0K28QIDOBjIKKAIISbHni3UU3iP9HIYj5vF5fM/82YgewAL1Ak0VJNVZXTnAf
	 LKI6MdD7tM5dcp1VBXKHK7OV2s07nP8YEv9/iq4rtKcNu9NgYK1WfMrlDrYdcDhN1j
	 2SyFVcjYYmIyAJqUAU9p/CUBrfCVavQ/EHyfDLRO7/x2pekpWnvtjBPpdpSVaddUia
	 NwQaZFVHn0Gcw==
Date: Fri, 1 Jan 2027 15:47:35 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: dev@miliangchuan.cn
Cc: Felix Fietkau <nbd@nbd.name>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, bpf@vger.kernel.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: fix multi-frag XDP frame
 leak on full ring
Message-ID: <aze8h5apByAzZsyl@lore-qca>
References: <20270101-xdp-leak-v1-1-d9cfe4068cc8@miliangchuan.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="yRkD54+AiWglhHLT"
Content-Disposition: inline
In-Reply-To: <20270101-xdp-leak-v1-1-d9cfe4068cc8@miliangchuan.cn>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--yRkD54+AiWglhHLT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> From: Liangchuan Mi <dev@miliangchuan.cn>
>=20
> Unlike the regular transmit path, mtk_xdp_submit_frame() checks for free
> TX descriptors before it takes page_lock. Suppose CPU A and CPU B both
> pass the check when there is only room for one complete frame. CPU A
> takes the lock first and uses up most of the free descriptors. CPU B is
> waiting for the lock and does not check again once it gets it, so it
> starts filling descriptors although its frame no longer fits.
>=20
> While mapping the fragments, CPU B reaches last_free and jumps to the
> unmap label. err is still 0 at that point, because the earlier parts of
> the frame were mapped successfully and nothing sets err to an error when
> the descriptors run out.
>=20
> As a result, the frame is unmapped but reported as sent. The caller does
> not free it because the return value is 0, and the driver has no record
> of it because it was never fully queued, so its pages are leaked.
>=20
> Return -ENOMEM instead, as the check for the first descriptor already
> does.
>=20
> I was trying to use XDP to make traffic between USB and the Ethernet
> controller more efficient. This bug was found during that work. While
> searching for related information, I saw that the netdev review bot had
> also reported it, see the link below.
>=20
> The bug was reproduced in an arm64 QEMU guest with an emulated MT7988
> Ethernet controller. A loadable kernel module called ndo_xdp_xmit() from
> two and three CPUs, with two or three fragments per frame. It also slowed
> down the reclaim of completed frames to simulate high load and keep the
> ring nearly full. The driver itself was not modified to reproduce it.
>=20
> Before the fix, 433 of the 1.67 million frames reported as sent were
> leaked. With the fix, no leak was seen in 1.61 million frames. This was
> not tested on real hardware, and the kernel selftests were not run.
>=20
> An AI coding assistant found the bug and drafted the fix and the tests.
> I reviewed the fix line by line. I wrote this commit message in Chinese.
> An AI assistant translated it into English, and I checked every line of
> the translation.
>=20
> Fixes: 155738a4f319 ("net: ethernet: mtk_eth_soc: introduce xdp multi-fra=
g support")
> Link: https://lore.kernel.org/179825201933.179043.249855429178679129@kern=
el.org
> Signed-off-by: Liangchuan Mi <dev@miliangchuan.cn>

Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>

> ---
>  drivers/net/ethernet/mediatek/mtk_eth_soc.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/et=
hernet/mediatek/mtk_eth_soc.c
> index 2acadebb0..38746c184 100644
> --- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> +++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
> @@ -2057,8 +2057,10 @@ static int mtk_xdp_submit_frame(struct mtk_eth *et=
h, struct xdp_frame *xdpf,
> =20
>  		if (MTK_HAS_CAPS(soc->caps, MTK_QDMA) || (index & 0x1)) {
>  			txd =3D mtk_qdma_phys_to_virt(ring, txd->txd2);
> -			if (txd =3D=3D ring->last_free)
> +			if (txd =3D=3D ring->last_free) {
> +				err =3D -ENOMEM;
>  				goto unmap;
> +			}
> =20
>  			tx_buf =3D mtk_desc_to_tx_buf(ring, txd,
>  						    soc->tx.desc_size);
>=20
> ---
> base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
> change-id: 20270101-xdp-leak-8fb5d7e21c97
>=20
> Best regards,
> -- =20
> Liangchuan Mi <dev@miliangchuan.cn>
>=20
>=20

--yRkD54+AiWglhHLT
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaze8hwAKCRA6cBh0uS2t
rJv3AQCvHAy1h1wxZGUsftsr2ce2Lq4xWRU9C5oeLiPlG8sKkgD9E5sFf1XRPTB3
Hp9jrOZ1H/mnQhRFM7bR1HkfuLDuRAw=
=ON82
-----END PGP SIGNATURE-----

--yRkD54+AiWglhHLT--

