Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B22606A31A
	for <linux-mediatek@archiver.kernel.org>; Sat, 26 Dec 2026 10:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u8YRlFcZ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YEMOAFvj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ncGk7OqH0TokN5EomyWA5S1NE4yiGThaA9ST4GH0CX0=; b=u8YRlFcZIGj0xy+mgmUS9npFnl
	Htwzcq5Ez2w5JZOY5XJDD8pdLjiZ/fDnXFxHTvDKYxSDTVOPZUqxihrujGLe3NFVQdFsqCZYZ0O7B
	DqER1WNkDGixXSAuFeNcV3sB+wMMWPfQoDDXWmHuFjqz10pVyMm+BrJB8+Sd5ZgETYgnIrkcm4ccC
	pe0LaOl0ACeMTPgP9NSxIWMK7YoY3YkvBYVBIzAa5+aFfOQX7RwMAoRCh8Ek5PkYv9n+4swxaqIXv
	VC4Xwcb877+C21z+Lqw275xM6jo3YOOyLDwxi7jh2js1Emkm5lQwWxH1w4kqwHYjoiNVA/SXrqMRw
	K+C/ue2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhP2M-0000000HK8b-21Uc;
	Sat, 26 Dec 2026 10:30:06 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhP2J-0000000HK7s-3wRl;
	Sat, 26 Dec 2026 10:30:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 514914163C;
	Sat, 26 Dec 2026 10:30:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68CCF1F000DA;
	Sat, 26 Dec 2026 10:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798281002;
	bh=ncGk7OqH0TokN5EomyWA5S1NE4yiGThaA9ST4GH0CX0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YEMOAFvjXE2jKWE7DhmVGoZ8H3Sc1N35CbUNf1qTi7Z0RbFzG+lDlGVwYEgM7aFny
	 VKXfHNCM3t8OMvVGpc/T4p5rqCkHCNsvICcmjWwGasUyDcgR8JrEjFNQfVE1QW44s+
	 kofIHhn+YYSRGuZF+6xwj7pjvSzn7Lqx5WSz+lDkZLFR84gN+6cCa1qfQzBGok252s
	 oQDvAaHZk4aJMoh7iNyz0gecT7fLkqIyYN9fzluMrF1ygHazQ0NBXaBovz8y8jyhU3
	 t228y7mrR9H+/inTPdi75Iy0tfHSfSxD2Ubr3LGvbnRwxy84n7a2iIbT7/6Tnaf/h8
	 vCTrbOL9qDp0A==
Date: Sat, 26 Dec 2026 11:29:58 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: airoha: ppe: filter shared GDM port MTU by PPE
Message-ID: <ay-XJTb4RemM6ZyM@lore-qca>
References: <20261225025717.103336-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="GZjdeNj6CUxgZFVX"
Content-Disposition: inline
In-Reply-To: <20261225025717.103336-1-yyh94306@gmail.com>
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

--GZjdeNj6CUxgZFVX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> airoha_ppe_set_xmit_frame_size() aggregates the maximum MTU across all
> running net_devices attached to a GDM port and writes the result only
> to the calling device's REG_PPE_MTU(ppe_id, index). When a single GDM
> port hosts both LAN and WAN net_devices and PPE1 is enabled, LAN
> devices use PPE0 while WAN devices use PPE1, so aggregating across all
> port->devs[] leaks a WAN interface's MTU into PPE0 (or vice versa), and
> a WAN/LAN role swap (via airoha_enable_qos_for_gdm34() /
> airoha_disable_qos_for_gdm34()) leaves the vacated PPE instance stale.
>=20
> Snapshot airoha_ppe_is_enabled(eth, 1) once, track the maximum running
> MTU per mapped PPE instance across port->devs[], and update every
> enabled PPE instance's MTU register for that port. When PPE1 is
> disabled, all running devices still map to and update PPE0 together.
>=20
> Spotted by code inspection while auditing Airoha AN7581 PPE offload;
> compile-tested against net with aarch64 GCC 15.3.0 -Werror and
> hardware-verified on an Airoha AN7581 board (Gemtek XR1710G, Linux
> 6.18.68) by reading REG_PPE_MTU(0/1, index) across GDM1/GDM2/GDM4 MTU
> updates, confirming both PPE0 and PPE1 registers stay initialized and
> isolated.
>=20
> Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>

I think the fundamental issue here is FP_EGRESS_MTU_MASK() subfield is used=
 to
configure egress maximum transmission size while airoha_is_lan_gdm_dev() re=
fers
to ingress configuration. What about the following patch instead? Please no=
te I
have not tested it ;)

Regards,
Lorenzo

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/etherne=
t/airoha/airoha_ppe.c
index e1f7a90ec560..8b53d72da772 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -104,7 +104,7 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_d=
ev *dev)
 {
 	struct airoha_gdm_port *port =3D dev->port;
 	struct airoha_eth *eth =3D dev->eth;
-	int i, ppe_id, index;
+	int i, index;
 	u32 len =3D 0;
=20
 	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
@@ -120,11 +120,15 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gdm=
_dev *dev)
 	}
 	len +=3D VLAN_ETH_HLEN;
=20
-	ppe_id =3D !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
+	/* The PPE egress MTU is configured per destination port and the PPE
+	 * instance processing the flow depends on the ingress port, so
+	 * configure the same value on all the available PPE instances.
+	 */
 	index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
-	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
-		      FP_EGRESS_MTU_MASK(index),
-		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
+	for (i =3D 0; i < eth->soc->num_ppe; i++)
+		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
+			      FP_EGRESS_MTU_MASK(index),
+			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
 }
=20
 static void airoha_ppe_hw_init(struct airoha_ppe *ppe)

> ---
>  drivers/net/ethernet/airoha/airoha_ppe.c | 24 ++++++++++++++----------
>  1 file changed, 14 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index e1f7a90..f055df7 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -104,8 +104,10 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gd=
m_dev *dev)
>  {
>  	struct airoha_gdm_port *port =3D dev->port;
>  	struct airoha_eth *eth =3D dev->eth;
> -	int i, ppe_id, index;
> -	u32 len =3D 0;
> +	bool ppe1_en =3D airoha_ppe_is_enabled(eth, 1);
> +	int index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
> +	u32 len[2] =3D {};
> +	int i, ppe_id;
> =20
>  	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
>  		struct airoha_gdm_dev *d =3D port->devs[i];
> @@ -115,16 +117,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_g=
dm_dev *dev)
>  			continue;
> =20
>  		netdev =3D netdev_from_priv(d);
> -		if (netif_running(netdev))
> -			len =3D max_t(u32, len, netdev->mtu);
> +		if (!netif_running(netdev))
> +			continue;
> +
> +		ppe_id =3D !airoha_is_lan_gdm_dev(d) && ppe1_en;
> +		len[ppe_id] =3D max_t(u32, len[ppe_id], netdev->mtu);
>  	}
> -	len +=3D VLAN_ETH_HLEN;
> =20
> -	ppe_id =3D !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
> -	index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
> -	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> -		      FP_EGRESS_MTU_MASK(index),
> -		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +	for (ppe_id =3D 0; ppe_id <=3D ppe1_en; ppe_id++)
> +		airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> +			      FP_EGRESS_MTU_MASK(index),
> +			      __field_prep(FP_EGRESS_MTU_MASK(index),
> +					   len[ppe_id] + VLAN_ETH_HLEN));
>  }
> =20
>  static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
> --=20
> 2.43.0
>=20

--GZjdeNj6CUxgZFVX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+XJQAKCRA6cBh0uS2t
rOpsAQCqudICBhNyMP2Cb1MXG65Wrwcxc5P6PhM6piTC9eeDlwEA1VkTLQEXYKSb
3Ww6sxHlFoNGuL7RY/8Y3YZt0DlLpww=
=+Z/Q
-----END PGP SIGNATURE-----

--GZjdeNj6CUxgZFVX--

