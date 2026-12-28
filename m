Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9D4606A682
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 06:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HcoU5/DU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oK2cgdzZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yvIhvBwfVn2jVihUGcpqrxdB/hADZ9gZsApQo3V3IXw=; b=HcoU5/DU6VOisQsePFbzfJBmyK
	I1nfjJJ12kz/CqE5Fi1g+ZfUB9I+kjRdjEqhMokeDcIA8LD5+q+slYnhujtcvmYwTWaqhGuR3f0eh
	xuzNwAG4bl93UabXajQ9ZsfWEbZMwrpFZIygGpDp+eatMeJaGHnhNxLnHr/2BMjUEYSieBk9zVz98
	HDeWWGBQrqToEpZq6WwZPuykgP4Zo6SSV+4xNcM4QcdAwy27nvNXRgfUxuszl/4O6qOK+TpI0Nh+3
	wkgKxfgfBl+0VacUotxoJI8Kcgbg9w5FQWkTQyg+6QLWRVnVkWMchV74pIxWicjLMnN1ZUxjvkxKf
	U9m70T0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4HX-00000001hPl-0Vda;
	Mon, 28 Dec 2026 06:32:31 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi4HW-00000001hPR-0vlc;
	Mon, 28 Dec 2026 06:32:30 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D67661179;
	Mon, 28 Dec 2026 06:32:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5658F1F000D9;
	Mon, 28 Dec 2026 06:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798439549;
	bh=yvIhvBwfVn2jVihUGcpqrxdB/hADZ9gZsApQo3V3IXw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oK2cgdzZKRLQR6IzLCB6D6ZLY1SJBUAOClGRydceuVYQBnOJOf2lU5zKFoVSh6Gnr
	 SVmHgWO03/j4blDkRmFaduwlRS1jivnFfZeZLiWWg+N7D7ReOFcRFzAPBK50I+GED5
	 bo9iHRlonS55SCWTVSFbVZcyeGvVL9mSlR79t58kqFQxV02bdSqxilhQWBgyW5ReJC
	 NV9AKFdAE0rlKzDOxYu10VALzoGGl3N3KtYUyRAYZszOYJY3l7WagXj1fIqaAFCBeM
	 3nCPOFGwf+Gm1ICsBSTDlern0+pHv8Cn0Cgkq1vSRtxqmQxcW4B8WZ/IBbN6+xNCa6
	 TlDJK/OxZfQaA==
Date: Mon, 28 Dec 2026 07:32:25 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, netdev@vger.kernel.org
Subject: Re: [PATCH net v2] net: airoha: ppe: program egress MTU across all
 PPE instances
Message-ID: <azICeZeH_jbYQERN@lore-qca>
References: <20261227180136.75068-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="QsihJ39VqEk4EmRF"
Content-Disposition: inline
In-Reply-To: <20261227180136.75068-1-yyh94306@gmail.com>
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

--QsihJ39VqEk4EmRF
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Each PPE checks the length of forwarded packets against the MTU
> configured for the egress port in that PPE.
>=20
> Commit a7c6debfec17 ("net: airoha: fix max receive size configuration")
> replaced the initialization of all egress MTU slots on all PPEs in
> airoha_ppe_hw_init() with per-port MTU updates. However,
> airoha_ppe_set_xmit_frame_size() only programs the PPE selected
> according to the calling netdevice's LAN/WAN role.
>=20
> On EN7581 with PPE1 enabled, packets received on WAN enter PPE1,
> whereas a LAN netdevice only programs its egress MTU in PPE0. On a
> Gemtek XR1710G (EN7581) with GDM2 as WAN and GDM4 as 10G LAN, the
> MTU for GDM4 (slot 7) remained zero in PPE1 after NPU PPE
> initialization, causing WAN-to-GDM4 traffic to fail hardware
> forwarding with EXCEED_MTU.
>=20
> Program the egress port MTU on all physical PPE instances. Read
> sibling MTUs with READ_ONCE() to pair with WRITE_ONCE() in
> airoha_dev_change_mtu(), and serialize the scan and packed
> REG_PPE_MTU read-modify-writes with a dedicated spinlock since
> airoha_ppe_hw_init() runs under flow_offload_mutex while netdevice
> MTU/state updates run under RTNL.

I think you are fixing two different problems here. Can you please split the
patches? Moreover, I think we do not need to add a brand new spinlock here,=
 we
just need to grab flow_offload_mutex. Something like:

diff --git a/drivers/net/ethernet/airoha/airoha_eth.c b/drivers/net/etherne=
t/airoha/airoha_eth.c
index 044ad0302ef3..4f33d88e2f85 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.c
+++ b/drivers/net/ethernet/airoha/airoha_eth.c
@@ -2160,17 +2160,24 @@ static void airoha_update_netdev_features(struct ai=
roha_gdm_dev *dev)
 	}
 }
=20
-static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+static void __airoha_dev_set_xmit_frame_size(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev =3D netdev_priv(netdev);
=20
-	airoha_ppe_set_xmit_frame_size(dev);
+	__airoha_ppe_set_xmit_frame_size(dev);
 	if (!airoha_is_lan_gdm_dev(dev))
 		airoha_fe_rmw(dev->eth, REG_WAN_MTU0, WAN_MTU0_MASK,
 			      FIELD_PREP(WAN_MTU0_MASK,
 					 VLAN_ETH_HLEN + netdev->mtu));
 }
=20
+static void airoha_dev_set_xmit_frame_size(struct net_device *netdev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_dev_set_xmit_frame_size(netdev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 static int airoha_dev_open(struct net_device *netdev)
 {
 	struct airoha_gdm_dev *dev =3D netdev_priv(netdev);
@@ -3525,7 +3532,7 @@ static void airoha_disable_qos_for_gdm34(struct net_d=
evice *netdev)
 	airoha_dev_set_qdma(dev);
=20
 	airoha_set_macaddr(dev, netdev->dev_addr);
-	airoha_ppe_set_xmit_frame_size(dev);
+	__airoha_ppe_set_xmit_frame_size(dev);
=20
 	if (netif_running(netdev))
 		airoha_set_gdm_port_fwd_cfg(dev->eth,
@@ -3574,7 +3581,7 @@ static int airoha_enable_qos_for_gdm34(struct net_dev=
ice *netdev,
 	if (err)
 		goto error_disable_loopback;
=20
-	airoha_dev_set_xmit_frame_size(netdev);
+	__airoha_dev_set_xmit_frame_size(netdev);
 	if (netif_running(netdev)) {
 		u32 pse_port;
=20
diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/etherne=
t/airoha/airoha_eth.h
index d270729e22ff..b40c12238954 100644
--- a/drivers/net/ethernet/airoha/airoha_eth.h
+++ b/drivers/net/ethernet/airoha/airoha_eth.h
@@ -757,7 +757,14 @@ airoha_qdma_deref(struct airoha_gdm_dev *dev)
 					 lockdep_is_held(&flow_offload_mutex));
 }
=20
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev);
+static inline void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *d=
ev)
+{
+	mutex_lock(&flow_offload_mutex);
+	__airoha_ppe_set_xmit_frame_size(dev);
+	mutex_unlock(&flow_offload_mutex);
+}
+
 void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *dev, u8 ppe_id, u8 fpo=
rt);
 bool airoha_ppe_is_enabled(struct airoha_eth *eth, int index);
 void airoha_ppe_check_skb(struct airoha_ppe_dev *dev, struct sk_buff *skb,
diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/etherne=
t/airoha/airoha_ppe.c
index e1f7a90ec560..13430c03fa3e 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -100,13 +100,15 @@ void airoha_ppe_set_cpu_port(struct airoha_gdm_dev *d=
ev, u8 ppe_id, u8 fport)
 		      __field_prep(DFT_CPORT_MASK(fport), fe_cpu_port));
 }
=20
-void airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
+void __airoha_ppe_set_xmit_frame_size(struct airoha_gdm_dev *dev)
 {
 	struct airoha_gdm_port *port =3D dev->port;
 	struct airoha_eth *eth =3D dev->eth;
 	int i, ppe_id, index;
 	u32 len =3D 0;
=20
+	lockdep_assert_held(&flow_offload_mutex);
+
 	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
 		struct airoha_gdm_dev *d =3D port->devs[i];
 		struct net_device *netdev;
@@ -215,7 +217,7 @@ static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
 				 airoha_ppe_is_enabled(eth, 1);
 			fport =3D airoha_get_fe_port(dev);
 			airoha_ppe_set_cpu_port(dev, ppe_id, fport);
-			airoha_ppe_set_xmit_frame_size(dev);
+			__airoha_ppe_set_xmit_frame_size(dev);
 		}
 	}
 }


Regards,
Lorenzo

>=20
> Fixes: a7c6debfec17 ("net: airoha: fix max receive size configuration")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
> Changes in v2:
> - Program the port's egress MTU across all physical PPE instances
>   instead of aggregating MTUs per PPE. Hardware testing on EN7581
>   showed that the ingress PPE checks the egress port's MTU; with GDM4
>   used only as LAN, v1 programmed PPE1 slot 7 to VLAN_ETH_HLEN
>   (18 bytes), which still triggered EXCEED_MTU on WAN-to-GDM4 traffic.
> - Read sibling MTUs with READ_ONCE() and serialize the scan and
>   packed REG_PPE_MTU updates across RTNL and flow_offload_mutex paths
>   with ppe_mtu_lock.
>=20
> v1: https://lore.kernel.org/netdev/20261225025717.103336-1-yyh94306@gmail=
=2Ecom/
>=20
>  drivers/net/ethernet/airoha/airoha_ppe.c | 19 +++++++++++++------
>  1 file changed, 13 insertions(+), 6 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index e1f7a90ec..b50f16083 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -20,6 +20,8 @@
>   */
>  DEFINE_MUTEX(flow_offload_mutex);
>  static DEFINE_SPINLOCK(ppe_lock);
> +/* Serialize REG_PPE_MTU updates across RTNL and flow_offload_mutex path=
s. */
> +static DEFINE_SPINLOCK(ppe_mtu_lock);
> =20
>  static const struct rhashtable_params airoha_flow_table_params =3D {
>  	.head_offset =3D offsetof(struct airoha_flow_table_entry, node),
> @@ -104,9 +106,11 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_gd=
m_dev *dev)
>  {
>  	struct airoha_gdm_port *port =3D dev->port;
>  	struct airoha_eth *eth =3D dev->eth;
> -	int i, ppe_id, index;
> +	int i, index;
>  	u32 len =3D 0;
> =20
> +	spin_lock(&ppe_mtu_lock);
> +
>  	for (i =3D 0; i < ARRAY_SIZE(port->devs); i++) {
>  		struct airoha_gdm_dev *d =3D port->devs[i];
>  		struct net_device *netdev;
> @@ -116,15 +120,18 @@ void airoha_ppe_set_xmit_frame_size(struct airoha_g=
dm_dev *dev)
> =20
>  		netdev =3D netdev_from_priv(d);
>  		if (netif_running(netdev))
> -			len =3D max_t(u32, len, netdev->mtu);
> +			len =3D max_t(u32, len, READ_ONCE(netdev->mtu));
>  	}
>  	len +=3D VLAN_ETH_HLEN;
> =20
> -	ppe_id =3D !airoha_is_lan_gdm_dev(dev) && airoha_ppe_is_enabled(eth, 1);
> +	/* Each ingress PPE checks the MTU of the egress port. */
>  	index =3D port->id =3D=3D AIROHA_GDM4_IDX ? 7 : port->id;
> -	airoha_fe_rmw(eth, REG_PPE_MTU(ppe_id, index),
> -		      FP_EGRESS_MTU_MASK(index),
> -		      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +	for (i =3D 0; i < eth->soc->num_ppe; i++)
> +		airoha_fe_rmw(eth, REG_PPE_MTU(i, index),
> +			      FP_EGRESS_MTU_MASK(index),
> +			      __field_prep(FP_EGRESS_MTU_MASK(index), len));
> +
> +	spin_unlock(&ppe_mtu_lock);
>  }
> =20
>  static void airoha_ppe_hw_init(struct airoha_ppe *ppe)
> --=20
> 2.43.0
>=20

--QsihJ39VqEk4EmRF
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCazICeQAKCRA6cBh0uS2t
rNG4AQCdrK/D338GdZ1ZHhPT7e6uxQ/1Ll4YqT6kgDFYdr/p+gEA4Llcc5S5qLAz
LkC8ahZwDIjXnsWsRNQ+2+XcOo4FlAk=
=nMfZ
-----END PGP SIGNATURE-----

--QsihJ39VqEk4EmRF--

