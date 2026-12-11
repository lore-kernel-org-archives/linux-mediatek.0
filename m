Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B44B606A335
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 23:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GRbSeJZR;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n7nA+XAt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=; b=GRbSeJZRosse22TgCiih5kEDcX
	RDiMQJORyEw4YbXoMNELVj8XZkDiika3xBue5M2KwYZtgFyd0CWKo3F6ddpJUG6DTX1s4qOSLYxV4
	QgEgzuy1sw/1xqz6BM8YQrgCLSWpAF3sGyd1tvFmaCzC42JrwdEPMPll+nXxCGfLqu8RhjXKOla0e
	PgS2+I0bEOHIx/Yc+yE5QuSEyLGylPxu1A9wnBY+sGYOD20f+A3DmgWxDX7aKMf37U6KHc9uLoO1b
	G2BLzY+D2QArs5Rxip1eq/h3r8MXFQxfmbdBHVQtlSNqvX18bJr0aLskdq3Thu53p/XdjdCPskGrZ
	BCtiVzWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9lB-00000002A45-1G1a;
	Fri, 11 Dec 2026 23:10:41 +0000
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc9l8-00000002A3O-3miF
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 23:10:40 +0000
Received: by mail-yx1-xb135.google.com with SMTP id 956f58d0204a3-67dc7eb1442so1335625d50.0
        for <linux-mediatek@lists.infradead.org>; Fri, 11 Dec 2026 15:10:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797030637; cv=none;
        d=google.com; s=arc-20260327;
        b=RBThXcQI+fbBMDsdKIbOoi5/XIh6rTCG5HxOLvm8w2lHuazszUaD5MgM3F/Dmmlal9
         9thoY+RDSbrNoCiblieLFYvSv1yjFHEEwoKd91j+bVAMBj9hwGp2rm21qOPsFQM+ToT0
         Id44L9TcVKzkwQT7RprYmwwfi/ckXnvZIpu//MbEhjMOccywXEcQQAMXjiFcqM7us3Ps
         XTLQO9l+yhWhARwSsbNLgcDCR1Y8zHyY7mkmOo6ZDsDTKI3OKQP861O1d/ppQbdleT0C
         W7gDtt/vq3QLf6Vv9JdVhZsF9xRmfRSPv28uUteitBesDdpylzQheAtb+GAtdJ/TSp+Q
         UslA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        fh=FRldNnMnaGEYIunKC2VN8XECwWFspeVCZrJtSYcSLfM=;
        b=FX5h3eXA29grgPIuoEkGfjKxHQT2CE4r/U04/2RO8VQ8b98tDJ5TnPx2VQrkK+1BF0
         GCzra4La+s9afX8DC7Td4t5HiKxaTlIGu6MrkksaE1R9tLFp8Fub4kKh+L6YZ4yYZ9kn
         q2+toHbRxLrw7674Rjj9AtB9NVgWnFeeiqGhV71TOdOfIeBnHBze/ojz+pE0O/IVO9Nx
         jnMAK/LvtkVuCTYjuSKS4pUvmVQSdBiSbd+9vFaxHVhWEN69wgIz++LpFU+6A+UpO/wW
         rwLkfZoY6QlJ6scpF8e+e+Z9jq06WhqlBv/5MiouzEk/NJajUCNO/7QyXk2bKeDyN52I
         i/pQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797030637; x=1797635437; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=n7nA+XAtbcIkSOp5+8RobIWQ6o4ofaEx/XBVf9zEboiZ3E1TvL8ES2EDHKhd2Mmptw
         ds4QsTCT1m1nCUSlUk9+Gq6YYvtjp+AnMNmA8BFZbViRfqOEq5lvWgPgsls+P2EnzmxN
         +13U4aWLiBd98EEnK/F/7z1WEjqjq1IR+3VzDLdDLGQnbswNBQKSHJea6KZJ4pGfPsAu
         2OTkx58cyL/ZALxK/bYCWdhxJJvvEWNDGIcJJSJt/qtPJ6vbkpvKv4y3Tfi0V3oSN6js
         IoBEcLX2MG1w0/AO9jK5P8ZTbzHirKMkGgA/wvfh+c9RM5P3qNPKfhO2mnXIyzI3w7IF
         x0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797030637; x=1797635437;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9QAjEQg3rhcphXSm0Wkycb8C40EJO2mbVM4dYhnR3Bc=;
        b=onOEgPxg4HMpTgc3xxMP6Fsgv+OkKYyQPx1N2fwO57NCIn2xccwBTC2Hc4gssngdwO
         uMRm5sl8ZGBTBvS58yLGwdVTDkhKOmFgJXtkZIqFjyJAkAUmeSj22fhkwXrZSghr0a4s
         h9OZrJwJhMVdPGgBODonz+0c/AcGJ+4ENFq7uQsDwtPcYPayvUI3PrIuM0JIOk6zuS9f
         oVPnnNrNdLoZpIyBUeEwPmWEke4A5RqwuNNTU1eafkp6l6v1qIUz45a3pGfYVrXyWUyo
         QzDWuFGgVQQDxLVb5tsT4xJFhY+/OdW65flCYrXwzrH/ECdAFR7SiDJZnWQm5x8/iy+k
         H3ng==
X-Forwarded-Encrypted: i=1; AL+hErHnI31AstkZ/F28AdYkt/sV4ABd3cuvnOluO0mw7QDWaM9UY1dmh3M0ZEtYUg6ATAfpYBPdFKO79L+aUjAzrA==@lists.infradead.org
X-Gm-Message-State: AB4q+uERxneAEVQXhl9zwyK7cIRlVozmPYqwgHJUXSCP6LeYcHNmj0gJ
	izc8kGAPSk8wQGPm0vCf4mPprY7SlzNrBENnBA6CJI5yTp4qDoYPbDzchNgcgwQEazyW2WmvB6+
	KjnxfMXmclG3uJQ0k9u92MP3ob9XkODA=
X-Gm-Gg: AZFdTZcZcxmDTxBxESw7Epn1C3Ipq+ViuJuOD2eKWMJL2cU5nqYfqpFgxh7X7wosiXh
	olPrA9YucRR0ZX5WR0JVDENRAcAVyf7huZAWXUIXRfTxXnmEPEa7eRt7+Be9uYggzxyO05/3oxL
	FZ9/JUUU+OU0olGBXeTudk8YKxgVfI7pfE03gqGjHvy6WfnNQx44ffBHAcvcglPiwD/3nAy5nBU
	re3VHHOYxo1+/9UNh4Q+MCSMsh1gl4wfn/gq8kGOOJU4o8G2jjhcooOLaa1vGwsjJK8/CKNipAd
	WpIeg/YX5dD9/9dr8RVNo/c4DiR02r57E7SUTW60Itf6vp9A+7YRLWnBlAMeagkDV0dd9DeoZ+Y
	l/mkCatUOVZhjDGO988JhIgoG5oA+vcrgYfpybt37G+rP60Sd0ynr1dUHJjHyZvk6/gD4DeuFty
	Jl470NxRKK17AbQilApIlytoPREUqbot65yIXteplTlziD6xFt4LTbMSgkveuLP3IivOAtvf4y8
	iRcnzxoro68cHdock+y5wnu561pDHoWiSCG4TfFIg==
X-Received: by 2002:a05:690e:400a:b0:67d:c05f:a36e with SMTP id
 956f58d0204a3-680500aa136mr2625149d50.17.1797030637424; Fri, 11 Dec 2026
 15:10:37 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 17:10:36 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
 <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 11 Dec 2026 17:10:36 -0600
X-Gm-Features: Aa3M54r0-Sw7STmkjoXlr5AxW56DKvlqGyRfltH7GrKQXGC3fWITOjnbmwFlQKc
Message-ID: <CAKb52URSN8YK=PV0v=sDg3=v0JKYqCusiRqo--1SKgkeoD+quA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v3 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
To: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	daniel@makrotopia.org, dqfext@gmail.com, SkyLake.Huang@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	olteanv@gmail.com, willemb@google.com, horms@kernel.org, 
	chester.a.unal@arinc9.com, nbd@nbd.name, lorenzo@kernel.org, 
	andrew+netdev@lunn.ch, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, arinc.unal@arinc9.com, Landen.Chao@mediatek.com, 
	sean.wang@mediatek.com, p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_151038_990104_8D03AB84 
X-CRM114-Status: GOOD (  33.13  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please skip this revision. I checked the series against the older
prerequisite branch and missed commit 96a7c38bfe06, which assigned
tag protocol ID 38 to Renesas RZ/T2H ETHSW. Patch 2 therefore fails
to apply to current net-next.

I'll keep ID 38 for Renesas and use the next free ID for mtk-oob
in the reroll, rebased on the Ethernet v4 series.

Sorry for the trouble.

Gleb


On Fri, 11 Dec 2026 21:37:02 +0000, Gleb Pesin via B4 Relay
<devnull+dormancygrace.gmail.com@kernel.org> wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
>
> The MT7620 frame engine does not carry the switch port in the frame.
> The destination port map is written to the TX DMA descriptor and the
> source port is reported in the RX descriptor.
>
> Represent this as a tag protocol without an in-band header and without
> frame size overhead. On transmit the tagger attaches a per-port
> METADATA_HW_PORT_MUX destination, which the conduit driver translates
> into the descriptor field. On receive the conduit attaches the same
> kind of metadata and the DSA core dispatches on it before the tagger
> is consulted, so the tagger's receive hook only sees frames that
> arrived without metadata and drops them.
>
> Only the user port number crosses this interface. The DSA receive path
> resolves it on switch 0. Another conduit can translate different DMA
> descriptors to the same metadata if it uses the same port numbering and
> needs no additional tag information.
>
> The per-port destinations are allocated when the tagger is connected
> to a switch and released when it is disconnected. Each transmitted skb
> holds a reference, because netpoll can keep an skb beyond the RCU
> section it was tagged in.
>
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
> ---
>  MAINTAINERS           |  1 +
>  include/net/dsa.h     |  2 ++
>  net/dsa/Kconfig       | 11 ++++++
>  net/dsa/Makefile      |  1 +
>  net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  5 files changed, 111 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index c139a1100dee..7f5e1033f336 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17244,6 +17244,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
>  F:	drivers/net/dsa/mt7530-mmio.c
>  F:	drivers/net/dsa/mt7530.*
>  F:	net/dsa/tag_mtk.c
> +F:	net/dsa/tag_mtk_oob.c
>
>  MEDIATEK T7XX 5G WWAN MODEM DRIVER
>  M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> diff --git a/include/net/dsa.h b/include/net/dsa.h
> index 09f3043d57f0..edf44a6b73a6 100644
> --- a/include/net/dsa.h
> +++ b/include/net/dsa.h
> @@ -63,6 +63,7 @@ struct tc_action;
>  #define DSA_TAG_PROTO_MT7628_VALUE		35
>  #define DSA_TAG_PROTO_KS8995_VALUE		36
>  #define DSA_TAG_PROTO_LAN9645X_VALUE		37
> +#define DSA_TAG_PROTO_MTK_OOB_VALUE		38
>
>  enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
> @@ -103,6 +104,7 @@ enum dsa_tag_protocol {
>  	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
>  	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
>  	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
> +	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
>  };
>
>  struct dsa_switch;
> diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
> index bdeb60af764b..fd5108dddf23 100644
> --- a/net/dsa/Kconfig
> +++ b/net/dsa/Kconfig
> @@ -185,6 +185,17 @@ config NET_DSA_TAG_QCA
>  	  Say Y or M if you want to enable support for tagging frames for
>  	  the Qualcomm Atheros QCA8K switches.
>
> +config NET_DSA_TAG_MTK_OOB
> +	tristate "Tag driver for MediaTek descriptor metadata"
> +	help
> +	  Say Y or M if you want to enable support for MediaTek switches
> +	  whose frame engine selects the destination port in the transmit
> +	  descriptor and reports the source port in the receive descriptor.
> +
> +	  The Ethernet conduit driver must exchange DSA hardware-port
> +	  metadata with the DMA descriptors in both directions. The metadata
> +	  identifies a user port on switch 0 and carries no switch index.
> +
>  config NET_DSA_TAG_RTL4_A
>  	tristate "Tag driver for Realtek 4 byte protocol A tags"
>  	help
> diff --git a/net/dsa/Makefile b/net/dsa/Makefile
> index 3cd53124448d..2ffd41adc937 100644
> --- a/net/dsa/Makefile
> +++ b/net/dsa/Makefile
> @@ -31,6 +31,7 @@ obj-$(CONFIG_NET_DSA_TAG_LAN9303) += tag_lan9303.o
>  obj-$(CONFIG_NET_DSA_TAG_LAN9645X) += tag_lan9645x.o
>  obj-$(CONFIG_NET_DSA_TAG_MT7628) += tag_mt7628.o
>  obj-$(CONFIG_NET_DSA_TAG_MTK) += tag_mtk.o
> +obj-$(CONFIG_NET_DSA_TAG_MTK_OOB) += tag_mtk_oob.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_862XX) += tag_mxl862xx.o
>  obj-$(CONFIG_NET_DSA_TAG_MXL_GSW1XX) += tag_mxl-gsw1xx.o
>  obj-$(CONFIG_NET_DSA_TAG_NETC) += tag_netc.o
> diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
> new file mode 100644
> index 000000000000..93d8f3ad3a01
> --- /dev/null
> +++ b/net/dsa/tag_mtk_oob.c
> @@ -0,0 +1,96 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +/* MediaTek DMA descriptor metadata DSA tag support */
> +
> +#include <net/dst_metadata.h>
> +
> +#include "tag.h"
> +
> +#define MTK_OOB_NAME	"mtk-oob"
> +
> +struct mtk_oob_tagger_data {
> +	unsigned int num_ports;
> +	struct metadata_dst *meta[];
> +};
> +
> +static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
> +				    struct net_device *dev)
> +{
> +	struct dsa_port *dp = dsa_user_to_port(dev);
> +	struct mtk_oob_tagger_data *data = dp->ds->tagger_data;
> +
> +	skb_dst_drop(skb);
> +	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
> +	dst_hold(&data->meta[dp->index]->dst);
> +	skb_dst_set(skb, &data->meta[dp->index]->dst);
> +
> +	return skb;
> +}
> +
> +static struct sk_buff *mtk_oob_rcv(struct sk_buff *skb,
> +				   struct net_device *dev)
> +{
> +	dev_err_ratelimited(&dev->dev,
> +			    "RX frame arrived without hardware-port metadata\n");
> +	kfree_skb(skb);
> +	return NULL;
> +}
> +
> +static int mtk_oob_connect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data;
> +	struct metadata_dst *md_dst;
> +	int port;
> +
> +	data = kzalloc(struct_size(data, meta, ds->num_ports), GFP_KERNEL);
> +	if (!data)
> +		return -ENOMEM;
> +
> +	data->num_ports = ds->num_ports;
> +	for (port = 0; port < ds->num_ports; port++) {
> +		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
> +					    GFP_KERNEL);
> +		if (!md_dst)
> +			goto err_free;
> +
> +		md_dst->u.port_info.port_id = port;
> +		data->meta[port] = md_dst;
> +	}
> +
> +	ds->tagger_data = data;
> +
> +	return 0;
> +
> +err_free:
> +	while (port--)
> +		dst_release(&data->meta[port]->dst);
> +	kfree(data);
> +
> +	return -ENOMEM;
> +}
> +
> +static void mtk_oob_disconnect(struct dsa_switch *ds)
> +{
> +	struct mtk_oob_tagger_data *data = ds->tagger_data;
> +	int port;
> +
> +	for (port = 0; port < data->num_ports; port++)
> +		dst_release(&data->meta[port]->dst);
> +
> +	kfree(data);
> +	ds->tagger_data = NULL;
> +}
> +
> +static const struct dsa_device_ops mtk_oob_ops = {
> +	.name		= MTK_OOB_NAME,
> +	.proto		= DSA_TAG_PROTO_MTK_OOB,
> +	.connect	= mtk_oob_connect,
> +	.disconnect	= mtk_oob_disconnect,
> +	.xmit		= mtk_oob_xmit,
> +	.rcv		= mtk_oob_rcv,
> +};
> +
> +MODULE_DESCRIPTION("MediaTek DMA descriptor metadata DSA tag driver");
> +MODULE_LICENSE("GPL");
> +MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_MTK_OOB, MTK_OOB_NAME);
> +
> +module_dsa_tag_driver(mtk_oob_ops);
>
> --
> 2.53.0

